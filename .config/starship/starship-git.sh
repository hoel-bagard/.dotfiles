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

# Everything comes from one git command: the branch, how far it is ahead/behind its upstream, the stash count, and the changed files (one line each).
# See "Porcelain Format Version 2" in `man git-status`.
ahead_count=0 behind_count=0 stash_count=0 untracked_count=0 staged_count=0 modified_count=0 renamed_count=0 deleted_count=0 unmerged_count=0
branch_name="" oid=""
while IFS= read -r line; do
    case $line in
    "# branch.oid "*) oid=${line#\# branch.oid } ;;
    "# branch.head "*) branch_name=${line#\# branch.head } ;;
    "# branch.ab "*)
        read -r ahead behind <<<"${line#\# branch.ab }"
        ahead_count=${ahead#+} behind_count=${behind#-}
        ;;
    "# stash "*) stash_count=${line#\# stash } ;;
    "? "*) ((untracked_count++)) ;;
    [12u]" "*)
        # XY: the status in the index (X) and in the work tree (Y), "." for unchanged. Same codes as `git status --short`, with "." instead of " ".
        xy=${line:2:2}
        xy=${xy//./ }
        [[ $xy =~ ^[AMDU][\ MD]$ ]] && ((staged_count++))
        [[ $xy =~ ^[\ MARC]M$ ]] && ((modified_count++))
        [[ $xy =~ ^R[\ MD]$ ]] && ((renamed_count++))
        [[ $xy =~ ^[MARCDU\ ]D$|^D[\ UM]$ ]] && ((deleted_count++))
        [[ $xy =~ ^(U[UDA]|AA|DD|[DA]U)$ ]] && ((unmerged_count++))
        ;;
    esac
done < <(git status --porcelain=v2 --branch --show-stash 2>/dev/null)

status=""
[[ $ahead_count -ge 1 ]] && status="${status} ${AHEAD_SYMBOL}${ahead_count}"
[[ $behind_count -ge 1 ]] && status="${status} ${BEHIND_SYMBOL}${behind_count}"
[[ $stash_count -ge 1 ]] && status="${status} ${STASHED_SYMBOL}${stash_count}"
[[ $untracked_count -ge 1 ]] && status="${status} ${UNTRACKED_SYMBOL}${untracked_count}"
[[ $staged_count -ge 1 ]] && status="${status} ${ADDED_SYMBOL}${staged_count}"
[[ $modified_count -ge 1 ]] && status="${status} ${MODIFIED_SYMBOL}${modified_count}"
[[ $renamed_count -ge 1 ]] && status="${status} ${RENAMED_SYMBOL}${renamed_count}"
[[ $deleted_count -ge 1 ]] && status="${status} ${DELETED_SYMBOL}${deleted_count}"
[[ $unmerged_count -ge 1 ]] && status="${status} ${UNMERGED_SYMBOL}${unmerged_count}"

# A detached HEAD: its tag if it's exactly on one, otherwise the short commit hash.
if [[ $branch_name == "(detached)" ]]; then
    branch_name=$(git describe --tags --exact-match 2>/dev/null || echo "${oid:0:7}")
fi

if [[ $modified_count -ge 1 || $deleted_count -ge 1 ]]; then
    output="${BG_COLOR}${ORANGE}${FG_COLOR}${BLUE}${FG_COLOR}${BLACK}   ${branch_name}${status}${FG_COLOR}${ORANGE}${BG_RESET}${RESET}"
else
    output="${BG_COLOR}${GREEN}${FG_COLOR}${BLUE}${FG_COLOR}${BLACK}   ${branch_name}${status}${FG_COLOR}${GREEN}${BG_RESET}${RESET}"
fi

echo -e "$output"
