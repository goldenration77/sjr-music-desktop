# Builds the desktop app with Pake (https://github.com/tw93/Pake).
# Needs Node 22.12+ and Rust (the Pake CLI offers to install Rust if it is missing).
Set-Location -Path $PSScriptRoot
npm install -g pake-cli
pake --config pake.json --json
