function ansible-unlock
    read -s -l -P "Vault password: " vault_pw
    or return 1

    read -s -l -P "Become password: " become_pw
    or return 1

    set -gu _ansible_vault_pw "$vault_pw"
    set -gu _ansible_become_pw "$become_pw"
end

function ansible-lock
    set -eg _ansible_vault_pw
    set -eg _ansible_become_pw
end

function _ansible_with_session
    # Vault password
    if set -q _ansible_vault_pw
        set -fx ANSIBLE_SESSION_VAULT_PASSWORD "$_ansible_vault_pw"
        set -fx ANSIBLE_VAULT_PASSWORD_FILE \
            "$HOME/.config/ansible/vault-password.sh"
    end

    # Become password (not required by ansible-vault)
    if test "$argv[1]" != ansible-vault
        if set -q _ansible_become_pw
            set -fx ANSIBLE_SESSION_BECOME_PASSWORD "$_ansible_become_pw"
            set -fx ANSIBLE_BECOME_PASSWORD_FILE \
                "$HOME/.config/ansible/become-password.sh"
        end
    end

    command $argv
end

function ansible-playbook
    _ansible_with_session ansible-playbook $argv
end

function ansible
    _ansible_with_session ansible $argv
end

function ansible-vault
    _ansible_with_session ansible-vault $argv
end