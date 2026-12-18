#!/usr/bin/env bash
# install.sh — set up a bug bounty toolkit on Debian/Ubuntu/Kali/WSL2.
# Safe to re-run (idempotent-ish). Review before running. Needs: bash, curl, sudo.
set -euo pipefail

BOLD=$'\e[1m'; GRN=$'\e[32m'; YLW=$'\e[33m'; RST=$'\e[0m'
log()  { printf '%s[*]%s %s\n' "$GRN" "$RST" "$*"; }
warn() { printf '%s[!]%s %s\n' "$YLW" "$RST" "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

GO_VERSION="1.23.4"
TOOLS_DIR="${HOME}/tools"
WORDLISTS_DIR="${HOME}/wordlists"
mkdir -p "$TOOLS_DIR" "$WORDLISTS_DIR"

# ----------------------------------------------------------------------
log "Updating apt and installing base packages..."
sudo apt-get update -y
sudo apt-get install -y \
  git curl wget jq ripgrep build-essential python3 python3-pip python3-venv \
  pipx unzip zip nmap dnsutils whois libpcap-dev chromium || \
  warn "Some apt packages failed; continuing."
pipx ensurepath >/dev/null 2>&1 || true

# ----------------------------------------------------------------------
# Go (needed for most recon tools)
install_go() {
  if have go; then log "Go already installed: $(go version)"; return; fi
  log "Installing Go ${GO_VERSION}..."
  local arch; arch="$(dpkg --print-architecture 2>/dev/null || echo amd64)"
  curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-${arch}.tar.gz" -o /tmp/go.tgz
  sudo rm -rf /usr/local/go && sudo tar -C /usr/local -xzf /tmp/go.tgz && rm /tmp/go.tgz
}
install_go
export PATH="$PATH:/usr/local/go/bin:${HOME}/go/bin"
for rc in "${HOME}/.bashrc" "${HOME}/.zshrc"; do
  [ -f "$rc" ] || continue
  grep -q '/usr/local/go/bin' "$rc" 2>/dev/null || {
    printf '\n# bug-bounty-arsenal\nexport PATH="$PATH:/usr/local/go/bin:$HOME/go/bin"\n' >> "$rc"
  }
done

# ----------------------------------------------------------------------
# ProjectDiscovery tool manager installs the whole PD suite at once
log "Installing ProjectDiscovery suite via pdtm..."
go install -v github.com/projectdiscovery/pdtm/cmd/pdtm@latest || warn "pdtm install failed"
if have pdtm; then pdtm -ia -silent || warn "pdtm -ia had issues"; fi

# ----------------------------------------------------------------------
log "Installing Go-based recon tools..."
go_tools=(
  "github.com/tomnomnom/assetfinder@latest"
  "github.com/tomnomnom/gf@latest"
  "github.com/tomnomnom/waybackurls@latest"
  "github.com/tomnomnom/anew@latest"
  "github.com/lc/gau/v2/cmd/gau@latest"
  "github.com/lc/subjs@latest"
  "github.com/hahwul/dalfox/v2@latest"
  "github.com/d3mondev/puredns/v2@latest"
  "github.com/gwen001/github-subdomains@latest"
  "github.com/sensepost/gowitness@latest"
  "github.com/ffuf/ffuf/v2@latest"
  "github.com/PentestPad/subzy@latest"
  "github.com/BishopFox/jsluice/cmd/jsluice@latest"
)
for t in "${go_tools[@]}"; do
  name="$(basename "${t%@*}")"
  if have "$name"; then log "  $name present"; else log "  go install $name"; go install -v "$t" || warn "  $name failed"; fi
done

# ----------------------------------------------------------------------
log "Installing Python tools via pipx..."
py_tools=(arjun uro waymore dnsgen)
for t in "${py_tools[@]}"; do
  pipx install "$t" >/dev/null 2>&1 && log "  $t installed" || warn "  $t (pipx) failed/exists"
done

# ----------------------------------------------------------------------
# feroxbuster (prebuilt), gf patterns, seclists, resolvers
log "Installing feroxbuster..."
if ! have feroxbuster; then
  curl -fsSL https://raw.githubusercontent.com/epi052/feroxbuster/main/install-nix.sh | bash -s -- "$HOME/.local/bin" || warn "feroxbuster failed"
fi

log "Setting up gf patterns..."
mkdir -p "${HOME}/.gf"
[ -d "${TOOLS_DIR}/Gf-Patterns" ] || git clone -q https://github.com/1ndianl33t/Gf-Patterns "${TOOLS_DIR}/Gf-Patterns" || true
cp -n "${TOOLS_DIR}/Gf-Patterns/"*.json "${HOME}/.gf/" 2>/dev/null || true
if [ -d "${HOME}/go/pkg/mod/github.com/tomnomnom/gf"* ] 2>/dev/null; then :; fi

log "Downloading wordlists (SecLists + resolvers)..."
[ -d "${WORDLISTS_DIR}/SecLists" ] || git clone -q --depth 1 https://github.com/danielmiessler/SecLists "${WORDLISTS_DIR}/SecLists" || warn "SecLists clone failed"
curl -fsSL https://raw.githubusercontent.com/trickest/resolvers/main/resolvers.txt -o "${WORDLISTS_DIR}/resolvers.txt" 2>/dev/null || warn "resolvers download failed"

# ----------------------------------------------------------------------
log "Updating nuclei templates (if nuclei is installed)..."
have nuclei && (nuclei -update-templates -silent || warn "nuclei template update failed") || warn "nuclei not found yet (open a new shell, PATH updated)"

# ----------------------------------------------------------------------
cat <<EOF

${BOLD}Done.${RST}
Next steps:
  1. Open a NEW shell (or: source ~/.bashrc) so PATH picks up Go tools.
  2. Add API keys: ~/.config/subfinder/provider-config.yaml  and  ~/.pdcp/
  3. Wordlists: ${WORDLISTS_DIR}   Tools dir: ${TOOLS_DIR}
  4. Not installed by this script (install manually): Burp Suite, Caido,
     sqlmap (apt install sqlmap), amass, mobile stack (jadx/apktool/MobSF),
     Foundry (web3), trufflehog/gitleaks. See 05-tools/README.md.
  5. Verify: subfinder -version ; httpx -version ; nuclei -version ; ffuf -V
EOF
