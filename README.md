[![Code Quality](https://github.com/TynK-M/dukh/actions/workflows/code-qual.yml/badge.svg)](https://github.com/TynK-M/dukh/actions/workflows/code-qual.yml) [![Neovim Integration](https://github.com/TynK-M/dukh/actions/workflows/neovim.yml/badge.svg)](https://github.com/TynK-M/dukh/actions/workflows/neovim.yml)

# Dukh (дух)

*дух - spirit, breath, essence.*

In Slavic folklore, spirits are woven into everyday life and the places around us. Forests, rivers, homes and fields each have their own guardians, creatures and mysteries.

**Dukh** takes inspiration from these spirits and the folklore surrounding them, translating their different characters into colorschemes for Neovim.

## Colorschemes

Dukh is a collection of colorschemes, each inspired by a different spirit from Slavic folklore.

Every flavor has its own palette, mood and visual identity, developed around carefully selected colors and balanced contrast.

## Installation

### Using lazy.nvim

```lua
return {
    "TynK-M/dukh",
    lazy = false,
    priority = 1000,

    opts = {
        style = "nochnitsa",
    },

    config = function(_, opts)
        require("dukh").setup(opts)
        vim.cmd.colorscheme("dukh")
    end,
}
```

### Using packer

```lua
use {
    "TynK-M/dukh",

    config = function()
        require("dukh").setup({
            style = "nochnitsa",
        })
        vim.cmd.colorscheme("dukh")
    end,
}
```

### Using vim.pack (Neovim 0.12+)

```lua
vim.pack.add({
    "https://github.com/TynK-M/dukh",
})

require("dukh").setup({
    style = "nochnitsa",
})

vim.cmd.colorscheme("dukh")
```

### Using vim-plug

```vim
Plug 'TynK-M/dukh'
```

Then add to your Neovim configuration:

```lua
require("dukh").setup({
    style = "nochnitsa",
})

vim.cmd.colorscheme("dukh")
```

## Configuration

Dukh uses `nochnitsa` as its default style, so specifying it is optional.

To select a style explicitly:

```lua
require("dukh").setup({
    style = "nochnitsa",
})

vim.cmd.colorscheme("dukh")
```

## Contributing

Contributions are welcome. If you'd like to contribute, open an issue to discuss your idea before getting started.

## License

See the [MIT License](LICENSE) for details.
