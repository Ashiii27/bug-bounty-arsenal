#!/usr/bin/env python3
"""scope-filter.py — keep only in-scope hosts; drop out-of-scope ones.

Scope files contain one pattern per line. Supported patterns:
  example.com         -> matches example.com and any subdomain (*.example.com)
  *.example.com       -> matches any subdomain (and the apex)
  app.example.com     -> exact host
  https://app.ex.com/ -> URL; host is extracted
Lines starting with '#' are comments.

Out-of-scope patterns win over in-scope (a host matching both is dropped).

Usage:
  scope-filter.py -s scope.txt [-x out-of-scope.txt] -i hosts.txt -o in_scope.txt
  cat hosts.txt | scope-filter.py -s scope.txt          # stdin -> stdout

Run with: python3 -I scope-filter.py ...   (isolated mode; this file has no imports
from the current directory, but -I is good hygiene when handling untrusted dirs.)
"""
import argparse
import sys
from urllib.parse import urlparse


def extract_host(line: str) -> str:
    line = line.strip()
    if not line or line.startswith("#"):
        return ""
    if "://" in line:
        line = urlparse(line).netloc or line
    # strip port and any path/userinfo leftovers
    line = line.split("/")[0].split("@")[-1]
    if line.startswith("[") and "]" in line:          # IPv6 literal
        return line[1:line.index("]")].lower()
    return line.split(":")[0].lower().rstrip(".")


def load_patterns(path: str):
    pats = []
    try:
        with open(path, "r", encoding="utf-8", errors="replace") as fh:
            for raw in fh:
                raw = raw.strip()
                if not raw or raw.startswith("#"):
                    continue
                p = raw[2:] if raw.startswith("*.") else raw
                p = extract_host(p) if ("://" in p or "/" in p or ":" in p) else p.lower().rstrip(".")
                if p:
                    pats.append(p)
    except OSError as e:
        print(f"[!] cannot read {path}: {e}", file=sys.stderr)
        sys.exit(2)
    return pats


def matches(host: str, pattern: str) -> bool:
    """A domain pattern matches the host itself and any subdomain of it."""
    host = host.lower().rstrip(".")
    return host == pattern or host.endswith("." + pattern)


def main() -> int:
    ap = argparse.ArgumentParser(description="Filter hosts by scope.")
    ap.add_argument("-s", "--scope", help="in-scope patterns file")
    ap.add_argument("-x", "--exclude", help="out-of-scope patterns file")
    ap.add_argument("-i", "--input", help="input hosts (default: stdin)")
    ap.add_argument("-o", "--output", help="output file (default: stdout)")
    args = ap.parse_args()

    include = load_patterns(args.scope) if args.scope else []
    exclude = load_patterns(args.exclude) if args.exclude else []

    infh = open(args.input, "r", encoding="utf-8", errors="replace") if args.input else sys.stdin
    outfh = open(args.output, "w", encoding="utf-8") if args.output else sys.stdout

    seen, kept = set(), 0
    with infh:
        for raw in infh:
            host = extract_host(raw)
            if not host or host in seen:
                continue
            seen.add(host)
            if include and not any(matches(host, p) for p in include):
                continue
            if exclude and any(matches(host, p) for p in exclude):
                continue
            outfh.write(host + "\n")
            kept += 1
    if outfh is not sys.stdout:
        outfh.close()
    print(f"[*] kept {kept} in-scope host(s)", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
