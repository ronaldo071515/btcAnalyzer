#!/bin/bash

# Author: Ronaldo torres(ronaldo071515)

# Colours
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"

trap ctrl_c INT # Llamar la función

function ctrl_c(){
	echo -e "\n${redColour}[!] Saliendo...\n${endColour}"
	# devolver el cursor normal con tput
	tput cnorm; exit 1
}

function helpPanel(){
# -e hace que atienda a carácteres especiales y siempre cuando indiquemos un color debemos colocar endColour
	echo -e "\n${redColour}[!] Uso: ./btcAnalyzer${endColour}"
# añadir una linea delimitadora horizontal atravez de un buble con un secuenciador
	for i in $(seq 1 80); do echo -ne "${redColour}-"; done; echo -ne "${endColour}"
	echo -e "\n\n\t${grayColour}[-e]${endColour}${yellowColour} Modo Exploración${endColour}"
	echo -e "\t\t${purpleColour}unconfirmed_transactions${endColour}${yellowColour}:\t Listar transacciones no confirmadas${endColour}"
	echo -e "\t\t${purpleColour}inspect${endColour}${yellowColour}:\t\t\t Inspeccionar un hash de transacción${endColour}"
	echo -e "\t\t${purpleColour}address${endColour}${yellowColour}:\t\t\t Inspeccionar una transacción de dirección${endColour}"
	echo -e "\n\t${grayColour}[-h]${endColour}${yellowColour} Mostrar este panel de ayuda${endColour}\n"

	tput cnorm; exit 1
}


# Variables globales
unconfirmed_transactions="https://www.blockchain.com/es/explorer/mempool/btc"
inspect_transaction_url="https://www.blockchain.com/es/explorer/transactions/btc/"
inspect_address_url="https://www.blockchain.com/es/explorer/addresses/btc/"

parameter_counter=0; while getopts "e:h:" arg; do
	case $arg in
		e) exploration_mode=$OPTARG; let parameter_counter+=1;; #va a guardar el valor que le pase al paremetro -e
		h) helpPanel;;
	esac
done

tput civis # para ocultar el cursor

if [ $parameter_counter -eq 0  ]; then
	helpPanel
else
	echo "Hola Mundo"
fi
