function sysconfig_pull --description 'Pull latest sysconfig changes'
    git -C ~/dev/sysconfig/sysconfig_common pull $argv
    
    if test -e ~/dev/sysconfig/sysconfig_desktop/.git
        git -C ~/dev/sysconfig/sysconfig_desktop pull $argv
    end
end