#!/bin/bash



easy_monster_hp=50
easy_monster_atk=5
medium_monster_hp=100
medium_monster_atk=15
hard_monster_hp=250
hard_monster_atk=80
extreme_monster_hp=1000
extreme_monster_atk=300



combat_system() {
	player_move=1
	while [[ $player_move -eq 1 ]]; do
		read -p "press 1 to attack: " player_move
		if [[ $player_move -eq 1 ]]; then
			sleep 1
			echo "you have attacked"
			monster_hp=$(($monster_hp-$player_atk))
		fi
		echo "$monster_hp/$monster_max_hp"
		echo "monster used scratch"
		player_hp=$(($player_hp-$monster_atk))
		echo $player_hp

}


fight_monster() {
	echo "
1. easy
2. medium
3. hard
4. extreme"
	read -p "choose a monster to fight (1-4): " monster_difficulty
	case $monster_difficulty in
		1)
			monster_max_hp=$easy_monster_hp
			monster_hp=$easy_monster_hp
			monster_atk=$easy_monster_atk
			echo "easy monster difficulty has been chosen"
			combat_system
			;;
		2)
			monster_max_hp=$medium_monster_hp
			monster_hp=$medium_monster_hp
			monster_atk=$medium_monster_atk
			echo "medium monster difficulty has been chosen"
			combat_system
			;;
		3)
			monster_max_hp=$hard_monster_hp
			monster_hp=$hard_monster_hp
			monster_atk=$hard_monster_atk
			echo "hard monster difficulty has been chosen"
			combat_system
			;;
		4)
			monster_max_hp=$extreme_monster_hp
			monster_hp=$extreme_monster_hp
			monster_atk=$extreme_monster_atk
			echo "extreme monster difficulty has been chosen"
			combat_system
			;;
		*)
			echo "
select a valid option"
			fight_monster
			;;
	esac
}

