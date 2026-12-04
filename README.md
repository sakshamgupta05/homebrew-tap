# Homebrew Tap

A personal Homebrew tap repository for custom formulae.

## Installation

Add this tap:

```bash
brew tap sakshamgupta05/tap
```

## Usage

Install a formula from this tap:

```bash
brew install sakshamgupta05/tap/<formula-name>
```

## Available Formulae

- cmdvault

## Available Casks

- chalkmd

Install ChalkMD (macOS Apple Silicon, public beta):

```bash
brew install --cask --no-quarantine sakshamgupta05/tap/chalkmd
```


## How to publish

```bash
curl -L https://github.com/sakshamgupta05/cmdvault/releases/download/va.b.c/cmdvault-darwin-arm64.tar.gz -o cmdvault-darwin-arm64.tar.gz
shasum -a 256 cmdvault-darwin-arm64.tar.gz

curl -L https://github.com/sakshamgupta05/cmdvault/releases/download/va.b.c/cmdvault-darwin-amd64.tar.gz -o cmdvault-darwin-amd64.tar.gz
shasum -a 256 cmdvault-darwin-amd64.tar.gz

# Replace both values in cmdvault.rb file
```

## Contributing

Feel free to submit issues or pull requests to improve the formulae.

## License

MIT
