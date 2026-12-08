function op-signin --description 'Sign in to 1Password CLI'
    set -l signin_output "$(command op signin)"; or return
    eval "$signin_output"
end
