# barebone-setup
My (opinionated) Barebone setup for any new Machine.

## Stack
- ZSH
- Starship Shell
- Tmux
- Neovim
- Rust
- Bun

# Quick one-command Setup Intructions

## Quick Setup All:
- Make the init.sh file executable, Command: `chmod +x ./init.sh`
- Run the init.sh file, Command: `./init.sh`
- Done

# Individual Setup Instructions

## Zsh
### Setup Instruction:
- Install ZSH: `sudo apt-get install zsh -y` or `brew install zsh`
- Install OMZ: `sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"`
- Copy the `zsh/.zshrc` file to `~/`.
- Done.

### Screenshot:
![ZSH Screenshot](images/zsh.png)

## Tmux
### Stack:
- Theme: Gruvbox
- Plugin Manager: tpm

### Setup Instruction:
- Install Tmux: `sudo apt-get install tmux -y` or `brew install tmux`
- Simply copy the contents of the tmux directory to `~/` directory.
- Done.

### Screenshot:
![Tmux Screenshot](images/tmux.png)

## Neovim

### Stack:
- Customization Plugin: Lazyvim
- Theme: Gruvbox

### Setup Instruction:
- Install Neovim: `sudo apt-get install neovim -y` or `brew install nvim`
- Simply copy the contents of the neovim directory to the `~/.config` directory.
- Done.

### Screenshot:
![Neovim Screenshot](images/neovim.png)
