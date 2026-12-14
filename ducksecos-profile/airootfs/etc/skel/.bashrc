# DuckSecOS shell
if [ -z "$DUCKSEC_BANNER" ]; then
  export DUCKSEC_BANNER=1
  printf '\033[1;36m'
  cat <<'DUCK'
        __
     __/  \__      DuckSecOS - made by DuckSec
    /  o     \     Daily Linux + cybersecurity lab
    \___/\___/     Type: duckhelp
DUCK
  printf '\033[0m'
fi
PS1='[duck@ducksecos \W]\$ '
alias ll='ls -lah'
