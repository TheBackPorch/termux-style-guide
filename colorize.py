import re
import sys

data = sys.stdin.read()
url_re = re.compile(r"https?://[^\s\)\]>]+")
file_re = re.compile(r"\b[\w./-]+\.(?:py|sh|ttf|apk|md|json|txt|properties|xml|arsc)\b")

def repl(m):
    s = m.group(0)
    if s.startswith(("http://", "https://")):
        return f"\033[36m{s}\033[0m"
    if s.endswith((".py", ".sh")):
        return f"\033[32m{s}\033[0m"
    if s.endswith((".ttf", ".properties")):
        return f"\033[33m{s}\033[0m"
    return f"\033[35m{s}\033[0m"

pattern = re.compile(f"({url_re.pattern})|({file_re.pattern})")
sys.stdout.write(pattern.sub(repl, data))
