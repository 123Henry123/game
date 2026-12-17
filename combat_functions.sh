#!/bin/bash



easy_monster_hp=20
easy_monster_atk=5
medium_monster_hp=40
medium_monster_atk=10
hard_monster_hp=80
hard_monster_atk=25
extreme_monster_hp=250
extreme_monster_atk=50



fight_monster() {
	echo "
1. easy
2. medium
3. hard
4. extreme"
	read -p "choose a monster to fight (1-4): " monster_difficulty
	case $monster_difficulty in
		1)
			monster_hp=$easy_monster_hp
			monster_atk=$easy_monster_atk
			echo "easy monster difficulty has been chosen"
			;;
		2)
			monster_hp=$medium_monster_hp
			monster_atk=$medium_monster_atk
			echo "medium monster difficulty has been chosen"
			;;
		3)
			monster_hp=$hard_monster_hp
			monster_atk=$hard_monster_atk
			echo "hard monster difficulty has been chosen"
			;;
		4)
			monster_hp=$extreme_monster_hp
			monster_atk=$extreme_monster_atk
			echo "extreme monster difficulty has been chosen"
			;;
		*)
			read -p "please select a valid option(1-4): "
			;;
	esac
}

combat_system() {
	
}