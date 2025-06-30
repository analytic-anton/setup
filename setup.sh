#!/usr/bin/env bash
echo "Okay, lets go! Please stay with me to enter your password when prompted."

# check if brew is installed
echo "I'm just looking for brew..."
if test ! $(which brew); then
    echo "Whoops, I did not find it. Let me install it for you!"
    ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
fi

# update brew
echo "Perfect! Let me just update brew!"
brew update

# formulae
echo "Alright, we are all set! Starting to install formulae..."
FORMULAE=(
    # coding
    python
    ruff
    r
    typescript
    node

    # python package managers
    uv
    poetry
    
    # databases
    sqlite
    postgresql

    # utils
    fish
    wget
    autojump
    git
    git-lfs
    stats
)
brew install ${FORMULAE[@]}

# casks
echo "Formulae are installed, proceeding with casks..."
CASKS=(
    # development
    warp
    docker
    insomnia
    miniconda
    visual-studio-code

    # advanced IDEs - subscription needed
    jetbrains-toolbox
    cursor

    # security
    secretive
    proton-pass

    # general applications
    vlc
    raycast
    firefox
    spotify
    todoist
    obsidian

    # window management
    rectangle
    cheatsheet
    alt-tab

    # communication
    microsoft-teams
    zoom

    # drivers
    logitune
    # logi-options+ todo: try manually, as the last version seems to be corrupted
)
brew install --cask ${CASKS[@]}

# set fish as default shell
echo "Setting fish as default shell..."
echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/fish

echo "All done, you are good to go! Please restart your device to apply all changes."