#!/usr/bin/env python3
"""Render Git diffs like the code-change block on blood-lang.org.

Used as Git's pager.diff. Reads Git's output, gives added and removed lines
full-width backgrounds, colors the +/- markers separately, and passes the
result to less (or prints it if less is unavailable).
"""
import os
import re
import shutil
import subprocess
import sys
import unicodedata

ANSI = re.compile(r"\x1b\[[0-?]*[ -/]*[@-~]")
RESET = "\x1b[0m"
ADD_BG, DEL_BG = "#1a2016", "#240d10"
TOKENS = {
    "text": "#e3e1dd",
    "keyword": "#dc1f3a",
    "type": "#a8a195",
    "func": "#ffffff",
    "literal": "#d1bc8c",
    "punct": "#686868",
}
KEYWORDS = set("""fn pub let mut const static struct enum impl trait type use mod
if else match for while loop in return break continue as where async await
def class import from export function var local end then elseif do
public private protected void new this self Self true false null nil None
package interface extends switch case default try catch finally throw
with yield lambda pass""".split())
TYPES = set("""u8 u16 u32 u64 u128 usize i8 i16 i32 i64 i128 isize f32 f64
str bool char String int float double""".split())
TOKEN = re.compile(
    r"""(?P<comment>//.*)|(?P<string>"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')|"""
    r"""(?P<number>\d+(?:\.\d+)?\w*)|(?P<word>[A-Za-z_]\w*)|"""
    r"""(?P<space>\s+)|(?P<punct>.)""",
    re.UNICODE,
)


def rgb(h):
    return tuple(int(h[i:i + 2], 16) for i in (1, 3, 5))


def dim(fg, bg):
    return "#" + "".join(
        f"{int(a * .62 + b * .38 + .5):02x}" for a, b in zip(rgb(fg), rgb(bg))
    )


def style(fg, bg=None):
    out = "\x1b[38;2;%d;%d;%dm" % rgb(fg)
    if bg:
        out += "\x1b[48;2;%d;%d;%dm" % rgb(bg)
    return out


def width(text):
    total = 0
    for c in text:
        if unicodedata.combining(c):
            continue
        total += 2 if unicodedata.east_asian_width(c) in ("W", "F") else 1
    return total


def render_line(line, added, columns):
    bg = ADD_BG if added else DEL_BG
    marker = "#9ccb7e" if added else "#ff4258"
    out = [style(marker, bg), line[0]]
    code = line[1:].expandtabs(8)
    # expandtabs on the substring is fine for display; keep columns relative
    # to the single marker character only approximately for tabs.
    pos = 0
    for m in TOKEN.finditer(code):
        text = m.group(0)
        kind = m.lastgroup
        if kind == "comment":
            token = "punct"
        elif kind in ("string", "number"):
            token = "literal"
        elif kind == "word":
            if text in KEYWORDS:
                token = "keyword"
            elif text in TYPES or (text[:1].isupper() and any(c.islower() for c in text)):
                token = "type"
            elif re.match(r"\s*\(", code[m.end():]):
                token = "func"
            else:
                token = "text"
        elif kind == "space":
            token = "text"
        else:
            token = "punct"
        color = TOKENS[token]
        if not added:
            color = dim(color, bg)
        out.extend((style(color, bg), text))
        pos = m.end()
    used = 1 + width(code)
    if columns > used:
        out.extend((style(TOKENS["text"], bg), " " * (columns - used)))
    out.append(RESET)
    return "".join(out)


def transform(lines, columns):
    output = []
    in_hunk = False
    for raw in lines:
        line = raw.rstrip("\n")
        plain = ANSI.sub("", line)
        if plain.endswith("\r"):
            plain = plain[:-1]
        if plain.startswith("diff --git ") or plain.startswith("diff --cc ") or plain.startswith("diff --combined "):
            in_hunk = False
        elif plain.startswith("@@") or plain.startswith("@@@"):
            in_hunk = True
            output.append(raw if raw.endswith("\n") else raw + "\n")
            continue
        if in_hunk and plain.startswith("+"):
            output.append(render_line(plain, True, columns) + "\n")
        elif in_hunk and plain.startswith("-"):
            output.append(render_line(plain, False, columns) + "\n")
        else:
            if in_hunk and plain and not plain.startswith((" ", "\\")):
                in_hunk = False
            output.append(raw)
    return "".join(output)


def terminal_size():
    for stream in (sys.stdout,):
        try:
            return os.get_terminal_size(stream.fileno())
        except OSError:
            pass
    try:
        fd = os.open("/dev/tty", os.O_RDONLY)
        try:
            return os.get_terminal_size(fd)
        finally:
            os.close(fd)
    except OSError:
        return os.terminal_size((80, 24))


def main():
    size = terminal_size()
    data = sys.stdin.buffer.read().decode("utf-8", errors="replace")
    text = transform(data.splitlines(keepends=True), size.columns)
    less = shutil.which("less")
    if less and os.isatty(sys.stdout.fileno()):
        try:
            env = os.environ.copy()
            env["LESS"] = "FRX" + (env.get("LESS", ""))
            p = subprocess.Popen([less, "-FRX"], stdin=subprocess.PIPE, env=env)
            p.communicate(text.encode("utf-8", errors="replace"))
            return
        except BrokenPipeError:
            return
    try:
        sys.stdout.buffer.write(text.encode("utf-8", errors="replace"))
        sys.stdout.buffer.flush()
    except BrokenPipeError:
        pass


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        sys.exit(130)
