# --- NAVEGAÇÃO ---
alias ..="cd .."
alias ...="cd ../.."
alias c="clear"
alias cx="code . && exit"

# --- SISTEMA (Manutenção rápida) ---
alias update="sudo apt update && sudo apt upgrade -y"
alias cleanup="sudo apt autoremove -y && sudo apt autoclean"
alias myswap="swapon --show" # Para você monitorar o que acabamos de fazer

# --- DESENVOLVIMENTO (React/Next/Vite) ---
alias pni="pnpm install"
alias pnr="pnpm run"
alias pnd="pnpm run dev"
alias pnb="pnpm run build"
alias nrd="rm -rf node_modules && npm install" # O famoso "reset" de projeto

# --- GIT (Agilidade no dia a dia) ---
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
alias gl="git log --oneline --graph --decorate"
alias gcheckout="git checkout"

# --- DOCKER ---
alias dcu="docker-compose up -d"
alias dcd="docker-compose down"
alias dps="docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'"

# --- PROJETOS (Substitua pelos seus caminhos) ---
alias feels="cd ~/Documents/Projetos/Feels && code ."
alias cursos="cd ~/Área\ de\ Trabalho/Cursos"
