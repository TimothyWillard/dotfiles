function ghclone --description "Shorthand for cloning a repo from GitHub to the standardized place" --argument repo
	if not test -d "$HOME/github"
		echo "The '$HOME/github' directory does not exist."
		return 1
	end
	if not string match -q -- "*/*" $repo
		set repo "TimothyWillard/$repo"
	end
	mkdir -vp $HOME/github/$repo
	if contains -- --git $argv; or contains -- -g $argv
		git clone --verbose git@github.com:$repo.git ~/github/$repo
	else if contains -- --worktree $argv; or contains -- -w $argv
		# https://infrequently.org/2021/07/worktrees-step-by-step/
		git clone --verbose --bare git@github.com:$repo.git ~/github/$repo/.bare
		echo "gitdir: ./.bare" > ~/github/$repo/.git
		git -C ~/github/$repo config remote.origin.fetch "+refs/heads/*:refs/remotes/origin/*"
	else
		jj git clone --colocate git@github.com:$repo.git ~/github/$repo
	end
end
