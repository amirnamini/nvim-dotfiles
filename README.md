My Personal Neovim IDE Configuration
This repository contains my personal Neovim configuration, turning it into a powerful, modern IDE for Go, Python, and web development. It is built to be fast, lightweight, and highly functional, using lazy.nvim for plugin management.

The setup is automated with an installation script for Arch Linux and Arch-based systems.

Suggestion: Take a screenshot of your final setup and replace the URL above to showcase your beautiful IDE!

✨ Features
Fast & Modern: Uses lazy.nvim for lightning-fast startup and on-demand plugin loading.

Beautiful UI: Styled with the popular Catppuccin theme, a custom status line from Lualine, and indent guides.

Full LSP Support: Intelligent code completion, diagnostics, and code actions powered by nvim-lspconfig and mason.nvim.

Smart Auto-Completion: Context-aware completion menu with icons provided by nvim-cmp.

Built-in Debugger: A complete debugging experience for Go and Python using nvim-dap and a clean UI.

Auto-Formatting & Linting: Code is automatically formatted on save and linted in real-time using none-ls.nvim with tools like Black, Flake8, and Gofmt.

Powerful Tools:

File Explorer: nvim-tree.lua for easy project navigation.

Fuzzy Finder: Telescope.nvim for finding files, text, and more.

Git Integration: gitsigns.nvim to see changes right in the editor.

Integrated Terminal: toggleterm.nvim for quick access to a terminal without leaving Neovim.

🚀 Installation
This setup is optimized for Arch Linux and Arch-based distributions.

Prerequisites
Git

An Arch-based operating system

Automatic Installation
An installation script is provided to automate the entire setup process.

Clone the repository:

git clone https://github.com/amirnamini/nvim-dotfiles.git


Navigate into the directory:

cd nvim-dotfiles


Run the installation script:
The script will install all required dependencies and place the configuration in the correct directory.

chmod +x install.sh
./install.sh


Launch Neovim:
Open Neovim for the first time. lazy.nvim will automatically install all the plugins.

nvim


If plugins do not install automatically, run :Lazy sync inside Neovim.

⌨️ Keybindings
The leader key is set to Space.

General
|

| Keybinding | Action |
| <leader>e | Toggle File Explorer |
| <leader>ff | Find Files (Telescope) |
| <leader>fg | Live Grep / Find Text (Telescope) |

Integrated Terminal
| Keybinding | Action |
| <leader>t | Toggle floating terminal |
| <leader>h | Toggle horizontal terminal |
| <leader>v | Toggle vertical terminal |

LSP (Language Server Protocol)
These keybindings work when an LSP is active in a file.

| Keybinding | Action |
| gd | Go to Definition |
| gr | Find References |
| K | Hover for documentation |
| <leader>rn | Rename symbol |
| <leader>ca | Show Code Actions |
| <leader>d | Show line diagnostics |

Debugger (DAP)
| Keybinding | Action |
| <leader>b | Toggle Breakpoint |
| <leader>dc | Debug: Continue |
| <leader>do | Debug: Step Over |
| <leader>di | Debug: Step Into |
| <leader>du | Debug: Step Out |
| <leader>dr | Debug: Open REPL |

💡 Quick Start Guide
Formatting
Code is automatically formatted every time you save a file (:w).

Debugging a Go File
Open a .go file.

Navigate to the line where you want to stop and press <leader>b to set a breakpoint.

Run the command :GoDebugStart.

Use the debugger keybindings (<leader>do, <leader>di, etc.) to control execution.

Debugging a Python File
Open a .py file.

Navigate to the line where you want to stop and press <leader>b to set a breakpoint.

Press <leader>dc to start and continue the debugging session.

Use the debugger keybindings to control execution.
