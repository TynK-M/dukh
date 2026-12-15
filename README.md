# Dukh (дух)

*дух - spirit, breath, essence.*

In Slavic folklore, spirits are deeply connected to the places they inhabit. Forests, rivers, homes and fields each have their own guardians, creatures and mysteries.

**Dukh** takes inspiration from this connection between spirits and nature, particularly the quiet and mysterious atmosphere.

## Colorschemes

Dukh is a collection of Neovim colorschemes exploring different interpretations of this atmosphere.

Each flavor represents a different mood, built around carefully selected colors, balanced contrast and a consistent visual identity.

## Installation

## lazy.nvim

```lua
{
    "TynK-M/dukh",
    lazy = false,

    opts = {
        style = "nochnitsa",
    },

    config = function(_, opts)
        require("dukh").setup(opts)
        vim.cmd.colorscheme("dukh")
    end,
}

```

## Configuration

Dukh uses nochnitsa as its default style.

To select a style explicitly, set the style option:

```lua
require("dukh").setup({
    style = "nochnitsa",
})

vim.cmd.colorsheme("dukh")
```

## Contributing

Every contribution is welcome, open an issue and ask to be assigned.

## License

See the [MIT License](LICENSE) for details.
