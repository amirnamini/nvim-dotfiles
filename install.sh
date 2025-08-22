#!/bin/bash

# اسکریپت نصب خودکار کانفیگ Neovim برای سیستم‌های مبتنی بر Arch Linux

# اگر دستوری با خطا مواجه شد، اسکریپت را متوقف کن
set -e

# آدرس مخزن گیت‌هاب شما
REPO_URL="https://github.com/amirnamini/nvim-dotfiles.git"
# مسیری که کانفیگ باید در آن قرار گیرد
NVIM_CONFIG_DIR="$HOME/.config/nvim"

# تابع برای چاپ پیام‌های رنگی
print_info() {
    # Blue color
    echo -e "\e[34mINFO: $1\e[0m"
}

print_success() {
    # Green color
    echo -e "\e[32mSUCCESS: $1\e[0m"
}

print_warning() {
    # Yellow color
    echo -e "\e[33mWARNING: $1\e[0m"
}

# تابع برای نصب پیش‌نیازها
install_dependencies() {
    print_info "Updating package lists and installing dependencies..."
    # --noconfirm: سوالی نپرس
    # --needed: اگر پکیج نصب است، دوباره نصب نکن
    sudo pacman -Syu --noconfirm --needed \
        neovim \
        git \
        base-devel \
        ripgrep \
        fd \
        npm \
        go \
        python \
        python-pip
    print_success "All dependencies are installed."
}

# تابع برای کلون کردن کانفیگ و تهیه بک‌آپ
clone_config() {
    print_info "Cloning your Neovim configuration from GitHub..."
    
    # اگر پوشه کانفیگ از قبل وجود دارد، از آن بک‌آپ بگیر
    if [ -d "$NVIM_CONFIG_DIR" ]; then
        print_warning "Existing Neovim config found. Backing it up..."
        mv "$NVIM_CONFIG_DIR" "$NVIM_CONFIG_DIR.bak.$(date +%F_%T)"
        print_success "Backup created at $NVIM_CONFIG_DIR.bak"
    fi

    # کلون کردن مخزن در مسیر صحیح
    git clone "$REPO_URL" "$NVIM_CONFIG_DIR"
    print_success "Configuration cloned successfully to $NVIM_CONFIG_DIR"
}

# تابع اصلی
main() {
    print_info "Starting Neovim IDE setup..."
    install_dependencies
    clone_config
    echo ""
    print_success "Setup complete!"
    print_info "Next steps:"
    echo "1. Open Neovim with the command: nvim"
    echo "2. Plugins will be installed automatically on the first run."
    echo "3. If plugins don't install automatically, run the command ':Lazy sync' inside Neovim."
}

# اجرای تابع اصلی
main

