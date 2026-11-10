
function git --description "Git with interactive branch switching"
    if test (count $argv) -eq 1; and test "$argv[1]" = "switch"
        gsw
    else
        command git $argv
    end
end

