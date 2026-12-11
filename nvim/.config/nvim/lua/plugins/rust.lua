return {
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            cargo = {
              -- Isolate rust-analyzer builds from terminal cargo commands to prevent file lock contention
              targetDir = "target/rust-analyzer",
            },
            check = {
              workspace = false, -- Only check the current package, not the whole workspace
            },
            -- No cargo check on save: compiler errors (e.g. borrow checker) only show up in the terminal
            checkOnSave = false,
          },
        },
      },
    },
  },
}
