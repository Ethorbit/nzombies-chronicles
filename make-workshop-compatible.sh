#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ "$PWD" != "$SCRIPT_DIR" ]]; then
    echo "Error: You must run this script from inside $SCRIPT_DIR"
    exit 1
fi

ITEMS_TO_REMOVE=(
    "readme"
    ".git"
    ".github"
    ".gitattributes"
    ".gitignore"
    ".pre-commit-config.yaml"
    "mutagen.yml"
    "README.md"
    "LICENSE.txt"
    "GPL-LICENSE.template"
    "gamemodes/nzombies_chronicles/officialconfigs"
    "gamemodes/nzombies_chronicles/gamemode/base.fgd"
    "gamemodes/nzombies_chronicles/gamemode/nzombies.fgd"   
)

for item in "${ITEMS_TO_REMOVE[@]}"; do
    if [[ "$item" == ".git" ]]; then
        echo "WARNING: This will permanently remove local Git history, branches, and configuration."
        read -r -p "Are you absolutely sure you want to delete .git? Type DELETE to confirm: " response

        if [[ "$response" == "DELETE" ]]; then
            rm -rf -- "$item"
            echo "Deleted: $item"
        else
            echo "Kept: $item"
        fi
    else
        if [[ -e "$item" || -L "$item" ]]; then
            read -r -p "Delete '$item'? [Y/n] " response

            if [[ -z "$response" || "$response" =~ ^[Yy]$ ]]; then
                rm -rf -- "$item"
                echo "Deleted: $item"
            else
                echo "Kept: $item"
            fi
        else
            echo "Skipped (not found): $item"
        fi
    fi
done

read -r -p "Delete this script you're running right now? [Y/n] " response

if [[ -z "$response" || "$response" =~ ^[Yy]$ ]]; then
    rm -f -- "${BASH_SOURCE[0]}"
fi
