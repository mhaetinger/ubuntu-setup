```bash
#!/bin/bash

# 1. SISTEMA E PERFORMANCE
echo "--- Otimizando Swap ---"
sudo swapoff /swap.img
sudo fallocate -l 8G /swap.img
sudo chmod 600 /swap.img
sudo mkswap /swap.img
sudo swapon /swap.img
echo 'vm.swappiness=10' | sudo tee -a /etc/sysctl.conf
sudo sysctl -p

# 2. INSTALAÇÃO DE PACOTES (APT E SNAP)
echo "--- Instalando Apps Core ---"
sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl wget terminator zsh docker.io docker-compose gnome-shell-extension-manager steam

sudo snap install code --classic
sudo snap install spotify
sudo snap install whatsapp-for-linux

# 3. NAVEGADOR BRAVE
sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg] https://brave-browser-apt-release.s3.brave.com/ stable main" | sudo tee /etc/apt/sources.list.d/brave-browser-release.list
sudo apt update && sudo apt install -y brave-browser

# 4. TERMINAL (OH MY ZSH + PLUGINS)
echo "--- Configurando Terminal ---"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

# Ativando plugins no .zshrc automaticamente
sed -i 's/plugins=(git)/plugins=(git zsh-autosuggestions zsh-syntax-highlighting)/' ~/.zshrc

# 5. VISUAL ESTILO MAC (TEMAS E ÍCONES)
echo "--- Baixando Visual Mac ---"
# Ícones WhiteSur (Estilo Big Sur)
git clone https://github.com/vinceliuice/WhiteSur-icon-theme.git
./WhiteSur-icon-theme/install.sh

echo "Finalizado! Reinicie o sistema para aplicar todas as alterações."
