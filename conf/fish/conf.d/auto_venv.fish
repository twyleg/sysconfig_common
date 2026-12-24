function _auto_venv --on-variable PWD
    status is-interactive; or return
    isatty stdin; or return

    set -l venv_dir "$PWD/venv"
    set -l activate "$venv_dir/bin/activate.fish"

    test -f "$activate"; or return
    test "$VIRTUAL_ENV" = "$venv_dir"; and return

    # Check denylist
    if contains -- "$venv_dir" $__auto_venv_denylist
        return
    end

    # Check allowlist
    if contains -- "$venv_dir" $__auto_venv_allowlist
        source "$activate"
        return
    end

    # Ask the user
    read -l -P "Activate venv? [y]es/[N]o/[a]lways/[d]eny: " answer
    or return

    switch "$answer"
        case y Y
            source "$activate"

        case a A
            set -Ua __auto_venv_allowlist "$venv_dir"
            source "$activate"

        case d D
            set -Ua __auto_venv_denylist "$venv_dir"
    end
end

function reset_auto_venv
    set -l venv_dir "$PWD/venv"

    for list in __auto_venv_allowlist __auto_venv_denylist
        while set -l index (contains -i -- "$venv_dir" $$list)
            set -Ue "$list""[$index]"
            or return 1
        end
    end

    echo "Auto-venv preferences reset for $PWD"
end
