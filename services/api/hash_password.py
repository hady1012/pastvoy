"""Create a PBKDF2-SHA256 hash for the PastVoy sign-in server or demo mode.

Usage (from the repository root):
    python services/api/hash_password.py            # server hash (310,000 iterations)
    python services/api/hash_password.py --demo     # lighter hash for the non-secure demo mode

The password is read without echo and is never printed, logged or written to disk.
Only the hash is printed. Keep it out of Git: put it in an environment variable
or in a file outside the repository.
"""

import argparse
import getpass
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from services.api.app.auth import hash_password  # noqa: E402


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument(
        "--demo",
        action="store_true",
        help="use 60,000 iterations so the on-device demo check stays responsive",
    )
    args = parser.parse_args()
    first = getpass.getpass("New PastVoy password: ")
    second = getpass.getpass("Repeat password: ")
    if not first or first != second:
        print("Passwords were empty or did not match. Nothing was created.", file=sys.stderr)
        return 1
    if len(first) < 10:
        print("Use at least 10 characters.", file=sys.stderr)
        return 1
    print(hash_password(first, iterations=60_000 if args.demo else 310_000))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
