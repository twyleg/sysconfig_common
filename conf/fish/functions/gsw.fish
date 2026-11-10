
function gsw --description "Interactively switch Git branches"
    # Fetch latest branches from GitHub
    git fetch origin --prune; or return 1

    # Select a remote branch
    set -l branch (
        git for-each-ref \
            --format='%(refname:lstrip=3)' \
            refs/remotes/origin |
        string match -v HEAD |
        fzf \
            --height=40% \
            --layout=reverse \
            --border \
            --prompt="Switch to branch: " \
            --preview='git log --oneline --color=always -5 origin/{}'
    )

    # Exit if no branch was selected
    test -n "$branch"; or return 0

    # Switch to existing local branch or create tracking branch
    if git show-ref --verify --quiet "refs/heads/$branch"
        git switch "$branch"
    else
        git switch --track "origin/$branch"
    end
end

