#!/bin/sh
# Installs the Notion Operator team into your agent's skills folder.
# Usage: sh install/install.sh <skills folder>
# Example: sh install/install.sh ~/.claude/skills
#
# What it installs:
#   <skills folder>/notion-operator/   the team: SKILL.md, team-home.md, facts.json,
#                                      members/, knowledge/, briefs/, README.md, LICENSE
#   <skills folder>/notion-*/          each of the 13 skill folders listed in SKILLS
#                                      below, as its own top-level skill
# It copies exactly the files in MANIFEST below, one by one, and nothing else:
# not tests/ or install/, hidden files (such as .DS_Store) or __pycache__.
#
# Before it makes anything, it checks that every file in MANIFEST is in the
# repo, is a plain readable file and is not a link, and that the repo holds no
# link and no file the list does not name. It refuses to start if any check or
# the scan behind it fails, or if any of the 14 folders already exists (a
# folder, a file, or a link, even a broken one). It never deletes anything. If
# a copy fails or it stops partway, it prints which folders it made, so you
# can remove those by hand.
# Do not run two installs into the same folder at the same time.

# A CDPATH from your shell would make cd print paths and break the lines below.
unset CDPATH

# The 13 skill folders, by name. tests/selfcheck.py checks this list against skills/.
SKILLS="notion-ai-brief notion-audit notion-browser notion-buttons notion-check notion-database notion-executions notion-layout notion-mass-change notion-page notion-read notion-templates notion-views"
NAMES="notion-operator $SKILLS"
# Every file this installer copies, one per line, as a path in the repo. A path
# under skills/<name>/ goes to <skills folder>/<name>/; every other path goes
# to <skills folder>/notion-operator/. tests/selfcheck.py checks this list
# against the files in the repo, so a new file must be added here too.
MANIFEST="
SKILL.md
team-home.md
facts.json
README.md
LICENSE
briefs/custom-block-brief-template.md
briefs/example-team-board-brief.md
knowledge/browser-worked-example.md
knowledge/buttons.md
knowledge/connector-syntax-examples.md
knowledge/connector-vs-browser.md
knowledge/credits.md
knowledge/custom-blocks-views-pages.md
knowledge/database-templates.md
knowledge/executions-database.md
knowledge/formulas.md
knowledge/house-style-example.md
knowledge/open-questions.md
knowledge/page-layout.md
knowledge/properties-and-renames.md
knowledge/safe-deletes.md
knowledge/shared-editing.md
knowledge/talking-to-notion-ai.md
knowledge/token-costs.md
knowledge/views-dsl-gotchas.md
members/browser-hand.md
members/bulk-editor.md
members/database-builder.md
members/final-checker.md
members/page-designer.md
members/request-sorter.md
members/workspace-scout.md
skills/notion-ai-brief/SKILL.md
skills/notion-audit/SKILL.md
skills/notion-browser/SKILL.md
skills/notion-buttons/SKILL.md
skills/notion-check/SKILL.md
skills/notion-database/SKILL.md
skills/notion-executions/SKILL.md
skills/notion-layout/SKILL.md
skills/notion-mass-change/SKILL.md
skills/notion-page/SKILL.md
skills/notion-read/SKILL.md
skills/notion-templates/SKILL.md
skills/notion-views/SKILL.md
"

# 1. The skills folder must be given and must exist.
if [ -z "$1" ]; then
  echo "Usage: sh install/install.sh <skills folder>"
  exit 1
fi
if [ ! -d "$1" ]; then
  echo "Skills folder not found: $1"
  echo "Nothing copied. Make that folder first (mkdir -p), then run this again."
  exit 1
fi
DEST_PARENT="$(cd -P -- "$1" >/dev/null 2>&1 && pwd -P)"
if [ -z "$DEST_PARENT" ]; then
  echo "Could not open the skills folder: $1"
  exit 1
fi

# 2. Find this repo's folder (one level up from install/).
SRC="$(cd -P -- "$(dirname -- "$0")/.." >/dev/null 2>&1 && pwd -P)"
if [ -z "$SRC" ]; then
  echo "Could not find the repo folder from: $0"
  exit 1
fi

# 3. Check the source before making anything. Every file in MANIFEST must be
# there, be a plain readable file and not a link, and so must every folder on
# its path. Then a scan of members/, knowledge/, briefs/ and skills/ looks for
# links and for files the list does not name. Any problem, or any error from
# the scan, stops the run here, before anything is made.
set -f   # the list holds plain names; never expand them as patterns
NL="
"
PROBLEMS=""
problem() {
  case "$PROBLEMS$NL" in
    *"$NL  $1$NL"*) return ;;   # already listed
  esac
  PROBLEMS="$PROBLEMS
  $1"
}
check_entry() {
  ce_rest="$1"
  ce_path="$SRC"
  while :; do
    case "$ce_rest" in
      */*) ;;
      *) break ;;
    esac
    ce_path="$ce_path/${ce_rest%%/*}"
    ce_rest="${ce_rest#*/}"
    if [ -L "$ce_path" ] || [ ! -d "$ce_path" ]; then
      problem "$ce_path (missing, or not a plain folder)"
      return
    fi
    if [ ! -r "$ce_path" ] || [ ! -x "$ce_path" ]; then
      problem "$ce_path (folder cannot be opened)"
      return
    fi
  done
  ce_path="$ce_path/$ce_rest"
  if [ -L "$ce_path" ]; then
    problem "$ce_path (a link, not a plain file)"
  elif [ ! -e "$ce_path" ]; then
    problem "$ce_path (missing)"
  elif [ ! -f "$ce_path" ]; then
    problem "$ce_path (not a regular file)"
  elif [ ! -r "$ce_path" ]; then
    problem "$ce_path (cannot be read)"
  fi
}
for f in $MANIFEST; do
  check_entry "$f"
  case "$f" in
    skills/*/*)
      fs="${f#skills/}"
      case " $SKILLS " in
        *" ${fs%%/*} "*) ;;
        *) problem "$f (in MANIFEST, but its folder is not in SKILLS)" ;;
      esac
      ;;
  esac
done
for s in $SKILLS; do
  case "$NL$MANIFEST$NL" in
    *"${NL}skills/$s/SKILL.md$NL"*) ;;
    *) problem "skills/$s/SKILL.md (its folder is in SKILLS, but the file is not in MANIFEST)" ;;
  esac
done
SCAN="$(cd -P -- "$SRC" && find members knowledge briefs skills \( -name '.*' -o -name __pycache__ \) -prune -o ! -type d -print)"
SCAN_STATUS=$?
if [ "$SCAN_STATUS" -ne 0 ]; then
  problem "the scan of the repo folders failed (exit $SCAN_STATUS); see the error above"
fi
# Split the scan on newlines only, so a file name with a space in it is
# seen whole and cannot pass for a listed name. set -f stops * expanding.
OLD_IFS=$IFS
set -f
IFS=$NL
for found in $SCAN; do
  IFS=$OLD_IFS
  case "$found" in
    *[[:space:]]*) problem "$SRC/$found (a file name with a space in it; not in the installer's MANIFEST list)"; continue ;;
  esac
  if [ -L "$SRC/$found" ]; then
    problem "$SRC/$found (a link, which this installer does not copy)"
    continue
  fi
  case "$NL$MANIFEST$NL" in
    *"$NL$found$NL"*) ;;
    *) problem "$SRC/$found (not in the installer's MANIFEST list)" ;;
  esac
done
IFS=$OLD_IFS
set +f
if [ -n "$PROBLEMS" ]; then
  echo "The repo does not match the installer's list of files:$PROBLEMS"
  echo "Nothing copied. Get a fresh copy of the repo, or fix the list above, and try again."
  exit 1
fi

# 4. Refuse to install inside the repo itself. Both paths are physical
# (pwd -P), so a link that points into the repo is caught too.
case "$DEST_PARENT/" in
  "$SRC"/*)
    echo "The skills folder is inside this repo: $DEST_PARENT"
    echo "Nothing copied. Pick a skills folder outside the repo."
    exit 1
    ;;
esac

# 5. Check every name first. Copy nothing if any one is taken.
# -L catches a broken link, which -e alone misses.
CLASHES=0
for name in $NAMES; do
  if [ -e "$DEST_PARENT/$name" ] || [ -L "$DEST_PARENT/$name" ]; then
    if [ "$CLASHES" -eq 0 ]; then
      echo "Already there:"
    fi
    echo "  $DEST_PARENT/$name"
    CLASHES=$((CLASHES + 1))
  fi
done
if [ "$CLASHES" -gt 0 ]; then
  echo "Nothing copied. Move or remove those yourself first."
  exit 1
fi

CREATED=""   # the folders this run made, one name per line
CURRENT=""   # the name being made right now

# Print the folders this run made, then exit 1. Nothing is deleted.
stop() {
  trap - HUP INT TERM
  echo "Install stopped: $1"
  if [ -n "$CREATED" ]; then
    echo "This run made these folders. Remove them by hand if you want:"
    printf '%s\n' "$CREATED" | while read -r made; do
      [ -n "$made" ] && echo "  $DEST_PARENT/$made"
    done
  else
    echo "This run made no folders."
  fi
  if [ -n "$CURRENT" ] && ! printf '%s\n' "$CREATED" | grep -qx "$CURRENT"; then
    echo "It may also have made this one just before it stopped; check it is empty before you remove it:"
    echo "  $DEST_PARENT/$CURRENT"
  fi
  exit 1
}
trap 'stop "interrupted"' HUP INT TERM

# mkdir failed: say why as well as the shell can tell.
mkdir_failed() {
  if [ -e "$1" ] || [ -L "$1" ]; then
    stop "$1 appeared while installing; it was left alone"
  fi
  stop "Could not create $1. See the error above."
}

# Where a MANIFEST entry goes, relative to the skills folder.
target_of() {
  case "$1" in
    skills/*) TARGET="${1#skills/}" ;;
    *) TARGET="notion-operator/$1" ;;
  esac
}

# Make the folders above $1 (relative to the skills folder) that are not
# there yet. The top folder was made by this run; mkdir fails if anything
# else is already in the way.
make_parents() {
  mp_rest="${1%/*}"
  mp_path="$DEST_PARENT"
  while [ -n "$mp_rest" ]; do
    case "$mp_rest" in
      */*) mp_part="${mp_rest%%/*}"; mp_rest="${mp_rest#*/}" ;;
      *) mp_part="$mp_rest"; mp_rest="" ;;
    esac
    mp_path="$mp_path/$mp_part"
    if [ -d "$mp_path" ] && [ ! -L "$mp_path" ]; then
      continue
    fi
    mkdir "$mp_path" || mkdir_failed "$mp_path"
  done
}

# 6. Make each folder, then copy its files from MANIFEST one by one. Each
# copy is checked; the first failure stops the run.
COPIED=0
for name in $NAMES; do
  dest="$DEST_PARENT/$name"
  CURRENT="$name"
  if ! mkdir "$dest"; then
    CURRENT=""
    mkdir_failed "$dest"
  fi
  CREATED="$CREATED
$name"
  CURRENT=""
  for f in $MANIFEST; do
    target_of "$f"
    case "$TARGET" in
      "$name"/*) ;;
      *) continue ;;
    esac
    make_parents "$TARGET"
    to="$DEST_PARENT/$TARGET"
    if [ -e "$to" ] || [ -L "$to" ]; then
      stop "$to appeared while installing; it was left alone"
    fi
    cp -- "$SRC/$f" "$to" || stop "could not copy $SRC/$f to $to"
    COPIED=$((COPIED + 1))
  done
done

trap - HUP INT TERM
for name in $NAMES; do
  echo "Installed: $DEST_PARENT/$name"
done
echo "Copied $COPIED files."
echo "Done. Restart your agent, then start with /notion-operator (in Codex, \$notion-operator), or tell your agent: read notion-operator/SKILL.md and follow it."
