"""Compare published guidance with a project revision, checkout and installed skills."""

import argparse
import json
import os
import subprocess
from pathlib import Path


SHARED = ("AGENTS.md", "CLAUDE.md", "COPYRIGHT.md")
WORKFLOWS = {
    f".agents/tools/{name}-tasks.md": f"skills/init-{name}-tasks/assets/{name}-tasks.md"
    for name in ("linear", "obsidian")
}


def git(repo, *args):
    return subprocess.check_output(
        ["git", "--no-optional-locks", "-C", repo, *args],
        env={**os.environ, "GIT_NO_LAZY_FETCH": "1", "GIT_NO_REPLACE_OBJECTS": "1"},
    )


def commit(repo, ref):
    return git(repo, "rev-parse", "--verify", "--end-of-options", ref + "^{commit}").decode().strip()


def files(repo, sha, paths):
    entries = git(repo, "ls-tree", "-rz", "--full-tree", sha, "--", *paths)
    result = {}
    for entry in entries.split(b"\0"):
        if not entry:
            continue
        info, name = entry.split(b"\t", 1)
        mode, _, oid = info.split()
        if mode not in (b"100644", b"100755"):
            raise ValueError(f"Expected a regular file at {sha}:{os.fsdecode(name)}")
        result[os.fsdecode(name)] = git(repo, "cat-file", "blob", oid.decode())
    return result


def disk(root, name):
    path = root / name
    if not path.resolve().is_relative_to(root.resolve()):
        raise ValueError(f"Path leaves the selected directory: {path}")
    try:
        return path.read_bytes()
    except FileNotFoundError:
        return None


def compare(expected, actual):
    if actual is None:
        return "missing"
    return "match" if expected == actual else "different"


def inspect(args):
    source = commit(args.source, args.source_ref)
    target = commit(args.project, args.project_ref)
    source_paths = ["skills"] if args.skills else list(WORKFLOWS.values())
    published = files(args.source, source, [*SHARED, *source_paths])
    project = files(args.project, target, [*SHARED, *WORKFLOWS])
    result = {
        "source": source,
        "project": target,
        "checkout_head": commit(args.project, "HEAD"),
        "guidance": {},
    }
    for path in (*SHARED, *WORKFLOWS):
        checkout = disk(args.project, path)
        if path in WORKFLOWS and path not in project and checkout is None:
            continue
        expected = published[WORKFLOWS.get(path, path)]
        result["guidance"][path] = {
            "revision": compare(expected, project.get(path)),
            "checkout": compare(expected, checkout),
            "checkout_matches_revision": checkout == project.get(path),
        }
    if args.skills:
        if not args.skills.is_dir():
            raise NotADirectoryError(args.skills)
        skills = {}
        for path, content in published.items():
            if not path.startswith("skills/") or path.count("/") < 2:
                continue
            _, name, relative = path.split("/", 2)
            if f"skills/{name}/SKILL.md" not in published:
                continue
            root = (args.skills / name).resolve()
            status = compare(content, disk(root, relative))
            changes = skills.setdefault(name, {})
            if status != "match":
                changes[relative] = status
        result["installed_skills"] = {name: changes or "match" for name, changes in skills.items()}
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", required=True, type=Path)
    parser.add_argument("--source-ref", required=True)
    parser.add_argument("--project", required=True, type=Path)
    parser.add_argument("--project-ref", required=True)
    parser.add_argument("--skills", type=Path)
    print(json.dumps(inspect(parser.parse_args()), indent=2))
