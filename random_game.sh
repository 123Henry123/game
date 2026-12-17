#!/bin/bash
source ./combat_functions.sh


player_level=1
player_hp=$((100+$player_level*10))
player_atk=$((10+$player_level*2))

stamina=10
read -p "do you want to fight a monster(yes/no): " stamina_choice
if [[ $stamina_choice="yes" ]] && [[ $stamina -gt 0 ]]; then
	fight_monster
	stamina=$(($stamina-1))
fi

