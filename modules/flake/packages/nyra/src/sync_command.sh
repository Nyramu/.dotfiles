config=${args[config]}

if [[ "$config" == "portable" ]]; then
  nixos-generate-config --show-hardware-config > ~/.dotfiles/modules/hosts/portable/_hardware-configuration.nix
fi

nh os switch ~/.dotfiles -H "${config}"

nh home switch ~/.dotfiles -c "${config}"
