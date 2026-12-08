# Barraponto Packages

## How do I install packages?

`brew install barraponto/packages/<package>`

You can also run `brew tap barraponto/packages` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "barraponto/packages"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
