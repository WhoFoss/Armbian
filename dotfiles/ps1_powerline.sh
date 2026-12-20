ps1_powerline() {
  NOME="WHOFOSS"; GIT_SUJO=0; PROMPT_DIRTRIM=3
  ICONE=$'\uf17c'; SEP=$'\ue0b1'; GIT_ICONE=$'\ue0a0'

  _c() { printf '\001%s\002' "$(tput "$@")"; }
  C_RST=$(_c sgr0);        C_BLD=$(_c bold);        C_FUNDO=$(_c setab 235)
  C_CINZA=$(_c setaf 240); C_BRANCO=$(_c setaf 15)
  C_VERDE=$(_c setaf 2);   C_VERMELHO=$(_c setaf 1)
  C_MAGENTA=$(_c setaf 5); C_AMARELO=$(_c setaf 3)

  # Adapta para root
  COR_NOME="$C_BRANCO"; COR_OK="$C_VERDE"; SUFIXO=""
  if (( EUID == 0 )); then
    ICONE="#"                 # fallback simples; se quiser Nerd Font: $'\uf292'
    COR_NOME="$C_VERMELHO"
    COR_OK="$C_VERMELHO"
    SUFIXO=""
  fi

  _ps1_git() {
    _PS1_RAMO=""
    local saida ramo
    saida=$(git status --porcelain=v2 --branch --untracked-files=no 2>/dev/null) || return
    ramo=$(sed -n 's/^# branch.head //p' <<<"$saida")
    [[ $ramo == "(detached)" ]] && ramo=$(git rev-parse --short HEAD 2>/dev/null)
    ramo=${ramo//[\$\`\\]/}
    if ((GIT_SUJO)) && grep -qv '^#' <<<"$saida"; then
      _PS1_RAMO="${C_AMARELO}${ramo}*"
    else
      _PS1_RAMO="${C_MAGENTA}${ramo}"
    fi
  }

  _ps1_montar() {
    local rc=$?
    local cor=$COR_OK
    ((rc)) && cor=$C_VERMELHO

    local esq="${C_FUNDO}${cor}${ICONE} ${C_CINZA}${SEP} ${C_BLD}${COR_NOME}${NOME}${SUFIXO} ${C_CINZA}${SEP} ${C_AMARELO}\w "

    _ps1_git
    [[ -n $_PS1_RAMO ]] && esq+="${C_CINZA}${SEP} ${C_MAGENTA}${GIT_ICONE} ${_PS1_RAMO} "

    PS1="${esq}${C_RST} "
  }

  PROMPT_COMMAND=_ps1_montar
}

ps1_powerline
