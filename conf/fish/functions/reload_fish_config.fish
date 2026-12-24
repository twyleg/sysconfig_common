function __reload_config
    echo Reloading $argv[1]
    source $argv[1]
end

function reload_fish_config
    for file in $__fish_config_dir/conf.d/*.fish
        __reload_config "$file"
    end

    for file in $__fish_config_dir/functions/*.fish
        __reload_config "$file"
    end

    __reload_config $__fish_config_dir/config.fish
      echo done!
end