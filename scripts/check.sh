#!/usr/bin/env bash
# The checks to run before a push. CI runs this same script.
# Exits non-zero on the first failure.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "== issue forms parse and have the five sections"
python3 - <<'PY'
import glob, sys, yaml

required = ["Why", "Scope", "Acceptance criteria", "Dependencies", "Links"]
failed = False
forms = sorted(glob.glob(".github/ISSUE_TEMPLATE/*.yml"))
if not forms:
    sys.exit("no issue forms found")
for path in forms:
    with open(path, encoding="utf-8") as handle:
        data = yaml.safe_load(handle)
    if path.endswith("config.yml"):
        if data.get("blank_issues_enabled") is not False:
            print(f"FAIL {path}: blank issues must be disabled")
            failed = True
        else:
            print(f"ok   {path}")
        continue
    labels = [b["attributes"]["label"] for b in data.get("body", []) if "attributes" in b]
    missing = [name for name in required if name not in labels]
    order = [name for name in labels if name in required]
    type_labels = [l for l in data.get("labels", []) if l.startswith("type: ")]
    if missing:
        print(f"FAIL {path}: missing sections {missing}")
        failed = True
    elif order != required:
        print(f"FAIL {path}: sections out of order {order}")
        failed = True
    elif len(type_labels) != 1:
        print(f"FAIL {path}: needs exactly one 'type:' label, has {type_labels}")
        failed = True
    else:
        print(f"ok   {path}")
sys.exit(1 if failed else 0)
PY

echo "== the studio is named where it must be"
for f in profile/README.md README.md SECURITY.md CONTRIBUTING.md LICENSE; do
  grep -q "Kogut Studios" "$f" || {
    echo "FAIL $f does not name Kogut Studios"
    exit 1
  }
  echo "ok   $f"
done

echo "== no contact data in a public repository"
if grep -rInE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' \
  --exclude-dir=.git --exclude=check.sh --exclude=CODEOWNERS . |
  grep -v 'git@github.com'; then
  echo "FAIL an e-mail address is committed"
  exit 1
fi
echo "ok"

echo "== relative links resolve"
python3 - <<'PY'
import os, re, sys

failed = False
for root, dirs, files in os.walk("."):
    dirs[:] = [d for d in dirs if d != ".git"]
    for name in files:
        if not name.endswith(".md"):
            continue
        path = os.path.join(root, name)
        text = open(path, encoding="utf-8").read()
        for target in re.findall(r"\]\(([^)#\s]+)(?:#[^)]*)?\)", text):
            if re.match(r"^[a-z]+:", target):
                continue
            resolved = os.path.normpath(os.path.join(root, target))
            if not os.path.exists(resolved):
                print(f"FAIL {path}: {target}")
                failed = True
print("ok" if not failed else "")
sys.exit(1 if failed else 0)
PY

echo "== workflows"
if command -v actionlint >/dev/null 2>&1; then
  actionlint
  echo "ok"
else
  echo "skipped: actionlint is not installed"
fi

echo "== shell scripts"
if command -v shellcheck >/dev/null 2>&1; then
  shellcheck scripts/*.sh
  echo "ok"
else
  echo "skipped: shellcheck is not installed"
fi

echo
echo "All checks passed."
