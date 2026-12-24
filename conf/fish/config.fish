if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Load OS-specific configuration
for file in $__fish_config_dir/os/(uname -s)/*.fish
    source "$file"
end

# Load host-specific configuration
for file in $__fish_config_dir/hosts/$hostname/*.fish
    source "$file"
end