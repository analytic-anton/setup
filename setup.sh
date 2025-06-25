#!/usr/bin/env bash
echo "Okay, lets go!"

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

    # frameworks
    uv
    poetry
    docker-compose
    sqlite
    postgresql@14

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
    bitwarden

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
    # logi-options+ todo: try manually, as the last version seem ot be broken
)
brew install --cask ${CASKS[@]}

echo "All done, you are good to go!"