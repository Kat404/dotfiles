# env.nu
#
# Installed by:
# version = "0.118.0"
#
# ~/.config/nushell/env.nu

# ❯ Variables Esenciales & Editor {
$env.EDITOR = "helix"
$env.VISUAL = "helix"
$env.OPENCODE_DISABLE_LSP_DOWNLOAD = "true"
# }

# ❯ Integración de Herramientas Externas (FZF & Caparace) {
# Inicialización de Carapace
$env.CARAPACE_BRIDGES = 'zsh,fish,inshellisense'
mkdir $"($nu.cache-dir)"
carapace _carapace nushell | save --force $"($nu.cache-dir)/carapace.nu"

# Configuración Visual Global de FZF (Catppuccin Mocha)
$env.FZF_DEFAULT_OPTS = "--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc --color=marker:#a6e3a1,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 --border=rounded --border-label=' ◆ fzf ◆ ' --border-label-pos=3:-3:top --layout=reverse --height=45% --padding=1,3 --margin=1,2 --info=inline-right --pointer='❯ ' --marker='◆ ' --separator='─' --multi"

# Búsqueda optimizada con 'fd'
$env.FZF_DEFAULT_COMMAND = "fd --type f --color=never --hidden --exclude .git --exclude node_modules --exclude .cache"

# Zoxide + FZF (Visualización con Eza)
$env._ZO_FZF_OPTS = "--preview 'eza --tree --color=always --icons=always --group-directories-first --level=3 {2..}' --preview-window='right:50%:rounded' --header='📁 Zoxide Navegación'"
# }

# ❯ Zoxide! o_*
zoxide init nushell | save -f ~/.zoxide.nu

# ❯ Variables de Runtime & Lenguajes {
$env.PNPM_HOME = $"($env.HOME)/.local/share/pnpm"
$env.CARGO_HOME = $"($env.HOME)/.cargo"
# }

# ❯ Gestión 'Awesome' del PATH >_< {
use std/util "path add"

path add ($env.PNPM_HOME | path join "bin") ($env.CARGO_HOME | path join "bin") ($env.HOME | path join ".local" "bin")

# Vite+ (https://viteplus.dev) 
source ~/.config/vite-plus/env.nu

# Normaliza rutas con ~ literal (Vite+) y evita duplicados en shells anidadas
$env.PATH = ($env.PATH | path expand --no-symlink | uniq)

# }
