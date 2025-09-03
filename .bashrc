#
# ~/.bashrc
#

# If not running interactively, don't do anything
echo "Bienvenue sur le terminal $USER! :)"
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ls='ls -a'
alias ll='ls -a -l'
alias c='clear'
alias grepc='grep --color=auto'

mkvim(){

	if [ -z "$1" ]; then
		echo "Erreur: Vous devez fournir un chemin de fichier!"
		echo "Utilisation: mkvim <chemin/du/fichier>"
		return 1
	fi
	
	cheminFichier="$1"
	cheminDossier=$(dirname "$cheminFichier")
	
	if [ ! -d "$cheminDossier" ]; then
		mkdir -p "$cheminDossier"
	fi
	
	touch "$cheminFichier"
	vim "cheminFichier"
}

grepi(){
	if [ -z "$1" ]; then
		echo "Utilisation: grepi <recherche> <fichier>"
		return 1
	fi
	
	grep -i "$@"
	
}

if [ "$USER" = "etudiant" ]; then
	PS1='\w \$'
else
	PS1='[\u@\h \W]\$ '
fi

if [ -d "$HOME/bin" ]; then
	export PATH="$HOME/bin:$PATH"
fi

