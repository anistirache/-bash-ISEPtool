
if [ -z "$1" ]; then
  echo "Entre un mot de passe :"
  read -s password
else  password="$1"
fi

echo

valid=true
message=""

length=${#password}

if [ $length -lt 10 ]; then
  valid=false
  message+="- il faut au moins 10 caractères\n"
fi

if ! [[ "$password" =~ [0-9] ]]; then
  valid=false
  message+="- il faut au moins un chiffre\n"
fi


if ! [[ "$password" =~ [\!\@\#\$\%\^\&\*\(\)\-\_\+\=] ]]; then
  valid=false
  message+="- il faut au moins un caractère spécial\n"
fi

if [ "$valid" = true ]; then
  echo "Mot de passe fort"
else
  echo "Mot de passe faible"
  echo "problèmes :"
  echo -e "$message"
fi

echo "Veux-tu génerer un mot de passe fort ? (oui/non)"
read choix

if [ "$choix" = "oui" ]; then
  generated=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+=' </dev/urandom | head -c 15)
  echo "Mot de passe généré : $generated"
fi
