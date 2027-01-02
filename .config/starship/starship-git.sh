#!/usr/bin/env bash
# Color definitions
BLACK="0;0;0m"
GREEN="17;209;22m"  # #11d116
ORANGE="246;116;0m" # #f67400
BLUE="29;153;243m"  # #1d99f3

# ANSI color codes
FG_COLOR="\033[38;2;"
BG_COLOR="\033[48;2;"
RESET='\033[0m'     # Reset formatting
BG_RESET='\033[49m' # Reset only background color

# Git symbols
UNTRACKED_SYMBOL="?"
ADDED_SYMBOL="+"
MODIFIED_SYMBOL="!"
RENAMED_SYMBOL="»"
DELETED_SYMBOL="✘"
STASHED_SYMBOL="*"
UNMERGED_SYMBOL="="
AHEAD_SYMBOL="⇡"
BEHIND_SYMBOL="⇣"

# No git segment outside a repo, nor for the dotfiles repo (work tree ~) in folders it doesn't track (~/work, ~/Downloads...), except ~ itself.
# The folder segment then ends here, with its own end cap.
top=$(git rev-parse --show-toplevel 2>/dev/null)
if [[ -z $top || ($top == "$HOME" && $PWD != "$HOME" && -z $(git ls-files -- . | head -n 1)) ]]; then
    echo -e "${FG_COLOR}${BLUE}${RESET}"
    exit 0
fi

# Everything comes from one git command, which prints one line per piece of information.
#   # branch.head main      the branch ("(detached)" when HEAD isn't on a branch)
#   # branch.oid 1a2b3c…    the current commit
#   # branch.ab +1 -2       commits ahead of and behind the upstream (only when there is one)
#   # stash 3               the number of stashes
#   1 .M … file             a changed file: its state in the index, then in the work tree ("." = unchanged, M = modified, A = added, D = deleted)
#   2 R. … new old          a renamed file
#   u UU … file             a file with a merge conflict
#   ? file                  an untracked file
ahead_count=0 behind_count=0 stash_count=0 untracked_count=0 staged_count=0 modified_count=0 renamed_count=0 deleted_count=0 unmerged_count=0
while read -r kind field2 field3 field4 _; do
    case $kind in
    "#")
        case $field2 in
        branch.head) branch_name=$field3 ;;
        branch.oid) commit=$field3 ;;
        branch.ab)
            ahead_count=${field3#+}  # "+1" -> "1"
            behind_count=${field4#-} # "-2" -> "2"
            ;;
        stash) stash_count=$field3 ;;
        esac
        ;;
    "?") untracked_count=$((untracked_count + 1)) ;;
    u) unmerged_count=$((unmerged_count + 1)) ;;
    1 | 2)
        index=${field2:0:1} work_tree=${field2:1:1}
        if [[ $index == [AMD] ]]; then staged_count=$((staged_count + 1)); fi
        if [[ $index == R ]]; then renamed_count=$((renamed_count + 1)); fi
        if [[ $work_tree == M ]]; then modified_count=$((modified_count + 1)); fi
        if [[ $index == D || $work_tree == D ]]; then deleted_count=$((deleted_count + 1)); fi
        ;;
    esac
done < <(git status --porcelain=v2 --branch --show-stash 2>/dev/null)

# " ⇡1 ?2 !1"…: each count with its symbol, when it isn't 0.
status=""
add_to_status() {
    if [[ $2 -ge 1 ]]; then status="${status} $1$2"; fi
}
add_to_status "$AHEAD_SYMBOL" "$ahead_count"
add_to_status "$BEHIND_SYMBOL" "$behind_count"
add_to_status "$STASHED_SYMBOL" "$stash_count"
add_to_status "$UNTRACKED_SYMBOL" "$untracked_count"
add_to_status "$ADDED_SYMBOL" "$staged_count"
add_to_status "$MODIFIED_SYMBOL" "$modified_count"
add_to_status "$RENAMED_SYMBOL" "$renamed_count"
add_to_status "$DELETED_SYMBOL" "$deleted_count"
add_to_status "$UNMERGED_SYMBOL" "$unmerged_count"

# A detached HEAD: its tag if it's exactly on one, otherwise the short commit hash.
if [[ $branch_name == "(detached)" ]]; then
    branch_name=$(git describe --tags --exact-match 2>/dev/null || echo "${commit:0:7}")
fi

if [[ $modified_count -ge 1 || $deleted_count -ge 1 ]]; then
    output="${BG_COLOR}${ORANGE}${FG_COLOR}${BLUE}${FG_COLOR}${BLACK}   ${branch_name}${status}${FG_COLOR}${ORANGE}${BG_RESET}${RESET}"
else
    output="${BG_COLOR}${GREEN}${FG_COLOR}${BLUE}${FG_COLOR}${BLACK}   ${branch_name}${status}${FG_COLOR}${GREEN}${BG_RESET}${RESET}"
fi

echo -e "$output"
