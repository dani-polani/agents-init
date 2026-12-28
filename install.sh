#!/bin/sh
set -eu

repository_url="https://raw.githubusercontent.com/dani-polani/agents-init/main"
temporary_directory=$(mktemp -d)

cleanup() {
  rm -rf "$temporary_directory"
}

trap cleanup EXIT HUP INT TERM

download() {
  source_path=$1
  destination="$temporary_directory/$(basename "$source_path")"

  if command -v curl >/dev/null 2>&1; then
    curl --fail --location --silent --show-error "$repository_url/$source_path" --output "$destination"
  elif command -v wget >/dev/null 2>&1; then
    wget --quiet --output-document="$destination" "$repository_url/$source_path"
  else
    echo "Error: curl or wget is required." >&2
    exit 1
  fi
}

is_shared_copy() {
  case "$1" in
    AGENTS.md) grep -q 'project-agnostic instructions for AI agents' AGENTS.md ;;
    CLAUDE.md) [ "$(cat CLAUDE.md)" = "@AGENTS.md" ] ;;
    COPYRIGHT.md) [ "$(head -n 1 COPYRIGHT.md)" = "# Rules for writing client-facing texts" ] ;;
  esac
}

project_owned_files=""
for shared_file in AGENTS.md CLAUDE.md COPYRIGHT.md; do
  if [ -f "$shared_file" ] && ! is_shared_copy "$shared_file"; then
    project_owned_files="$project_owned_files $shared_file"
  fi
done

if [ -n "$project_owned_files" ] && [ "${AGENTS_INIT_FORCE:-}" != 1 ]; then
  echo "Error: these files are the project's own, not copies from agents-init:$project_owned_files" >&2
  echo "Move their rules into PROJECT.md and run this again, or set AGENTS_INIT_FORCE=1 to replace them." >&2
  exit 1
fi

linear_workflow_file=".agents/tools/linear-tasks.md"
obsidian_workflow_file=".agents/tools/obsidian-tasks.md"

project_name=""
project_id=""
project_label=""
team_key=""
workspace_id=""

read_project_field() {
  awk '/^## Tasks$/ { in_section = 1; next } in_section && /^## / { exit } in_section { print }' PROJECT.md \
    | sed -n "s/^\*\*$1:\*\* \`\(.*\)\`\$/\1/p" | head -n 1
}

require_project_field() {
  value=$(read_project_field "$1")

  if [ -z "$value" ]; then
    echo "Error: PROJECT.md has a '## Tasks' section but no '**$1:**' line. Run the $2 skill." >&2
    exit 1
  fi

  printf '%s' "$value"
}

render_tasks_section() {
  awk -v name="$project_name" -v identifier="$project_id" -v label="$project_label" -v team="$team_key" -v workspace="$workspace_id" '
    function replace(line, from, to,   out, position) {
      out = ""
      while ((position = index(line, from)) > 0) {
        out = out substr(line, 1, position - 1) to
        line = substr(line, position + length(from))
      }
      return out line
    }
    function render(line) {
      line = replace(line, "<PROJECT_ID>", identifier)
      line = replace(line, "<PROJECT_LABEL>", label)
      line = replace(line, "<WORKSPACE>", workspace)
      line = replace(line, "<TEAM>", team)
      line = replace(line, "<PROJECT>", name)
      return line
    }
    /^## Tasks$/ { in_section = 1 }
    in_section && /^## / && !/^## Tasks$/ { exit }
    in_section { print render($0) }
  ' "$1" > "$temporary_directory/tasks-section"

  : > "$temporary_directory/before-tasks"
  : > "$temporary_directory/after-tasks"

  awk -v before="$temporary_directory/before-tasks" -v after="$temporary_directory/after-tasks" '
    /^## Tasks$/ && !seen { seen = 1; in_section = 1; next }
    in_section && /^## / { in_section = 0 }
    !seen { print > before }
    seen && !in_section { print > after }
  ' PROJECT.md

  {
    cat "$temporary_directory/before-tasks"
    cat "$temporary_directory/tasks-section"
    if [ -s "$temporary_directory/after-tasks" ]; then
      printf '\n'
      cat "$temporary_directory/after-tasks"
    fi
  } > "$temporary_directory/rendered-project"

  mv "$temporary_directory/rendered-project" ./PROJECT.md
}

has_tasks_section() {
  [ -f PROJECT.md ] && grep -q '^## Tasks$' PROJECT.md
}

# Everything is downloaded and checked before the first file in the project changes.
download AGENTS.md
download CLAUDE.md
download COPYRIGHT.md

workflow_file=""
workflow_template=""
tasks_template=""
tasks_summary=""

if [ -f "$linear_workflow_file" ]; then
  if [ -f "$obsidian_workflow_file" ]; then
    echo "Warning: both linear-tasks.md and obsidian-tasks.md are present; refreshing the Linear workflow only." >&2
  fi

  workflow_file=$linear_workflow_file
  download skills/init-linear-tasks/assets/linear-tasks.md
  workflow_template="$temporary_directory/linear-tasks.md"

  if has_tasks_section; then
    project_name=$(require_project_field "Linear project" init-linear-tasks)
    project_id=$(require_project_field "Project id" init-linear-tasks)
    project_label=$(require_project_field "Project label" init-linear-tasks)
    team_key=$(require_project_field "Default team" init-linear-tasks)
    workspace_id=$(require_project_field "Workspace id" init-linear-tasks)

    download skills/init-linear-tasks/assets/PROJECT.md
    tasks_template="$temporary_directory/PROJECT.md"
    tasks_summary="Linear project: $project_name"
  fi
elif [ -f "$obsidian_workflow_file" ]; then
  workflow_file=$obsidian_workflow_file
  download skills/init-obsidian-tasks/assets/obsidian-tasks.md
  workflow_template="$temporary_directory/obsidian-tasks.md"

  if has_tasks_section; then
    project_name=$(require_project_field "Project name" init-obsidian-tasks)

    download skills/init-obsidian-tasks/assets/PROJECT.md
    tasks_template="$temporary_directory/PROJECT.md"
    tasks_summary="project name: $project_name"
  fi
fi

mv "$temporary_directory/AGENTS.md" ./AGENTS.md
mv "$temporary_directory/CLAUDE.md" ./CLAUDE.md
mv "$temporary_directory/COPYRIGHT.md" ./COPYRIGHT.md
echo "Updated AGENTS.md, CLAUDE.md and COPYRIGHT.md in $(pwd)."

if [ -n "$workflow_file" ]; then
  mv "$workflow_template" "$workflow_file"
  echo "Updated $workflow_file."
fi

if [ -n "$tasks_template" ]; then
  render_tasks_section "$tasks_template"
  echo "Updated the '## Tasks' section of PROJECT.md ($tasks_summary)."
fi

update_command="curl -fsSL $repository_url/install.sh | sh"

if [ -f Makefile ] && grep -q '^agentsmd:' Makefile; then
  echo "Makefile already has an agentsmd target."
else
  {
    printf '\n.PHONY: agentsmd\n'
    printf 'agentsmd:\n'
    printf '\t%s\n' "$update_command"
  } >> Makefile
  echo "Added agentsmd target to Makefile."
fi
