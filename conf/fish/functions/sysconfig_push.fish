function sysconfig_push --description 'Push latest sysconfig changes'
    git -C ~/dev/sysconfig/sysconfig_common push $argv

    if test -e ~/dev/sysconfig/sysconfig_desktop/.git
        git -C ~/dev/sysconfig/sysconfig_desktop push $argv
    end
end