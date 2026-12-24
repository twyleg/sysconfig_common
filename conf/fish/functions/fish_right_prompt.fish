function __prompt_duration
    set -l ms $CMD_DURATION

    if test "$ms" -lt 1000
        return
    end

    set -l s (math --scale=0 "$ms / 1000")
    set -l m (math --scale=0 "$s / 60")
    set -l h (math --scale=0 "$m / 60")

    set_color yellow

    if test "$h" -gt 0
        printf "%dh %dm %ds" $h (math "$m % 60") (math "$s % 60")
    else if test "$m" -gt 0
        printf "%dm %ds" $m (math "$s % 60")
    else
        printf "%.2fs" (math "$ms / 1000")
    end

    set_color normal
end

function fish_right_prompt
    __prompt_duration
end