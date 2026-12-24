function fish_right_prompt
    if test "$CMD_DURATION" -ge 1000
        set_color yellow
        printf "%.2fs" (math "$CMD_DURATION / 1000")
        set_color normal
    end
end