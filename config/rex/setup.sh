#!/bin/sh

set -e

[ "$(uname -s)" = Darwin ] || exit 0

# Rex stores interface preferences in macOS defaults rather than init.lua.
defaults write com.superlogical.rex Workspace.paneDensity -string compact
defaults write com.superlogical.rex Workspace.appearance -string dark
defaults write com.superlogical.rex Workspace.darkThemeID -string roasted-umber
defaults write com.superlogical.rex Workspace.tabStyle -string vertical
defaults write com.superlogical.rex Workspace.sidebarPosition -string right
