  
switch global.current_subturn 
{
	case 0:		//	Player choosing buttons
		
		if keyboard_check_pressed(global.keybinds.right)  {global.selected_button += 1}
		if keyboard_check_pressed(global.keybinds.left) {global.selected_button -= 1}
		//	Left and right to select buttons
		if keyboard_check_pressed(global.keybinds.select) {global.current_subturn += 1}
		//	Select to lock the button selected
		
		break
	
	case 1:		//	Player choosing which option
		
		switch global.selected_button
		{
			case 0:		//	If Fight?
				if array_length(global.player_options.fight) == 0 {break}
				break
			case 1:		//	If Act?
				if array_length(global.player_options.act) == 0 {break}	
				break	
			case 2:		//	If Guard?
				if array_length(global.player_options.guard) == 0 {break}			
				break	
			case 3:		//	If Evade?
				if array_length(global.player_options.evade) == 0 {break}
				break
		}
		//	If no options, skip step
		
		
		if keyboard_check_pressed(global.keybinds.right) {global.selected_option += 1; show_message(global.selected_option)}
		if keyboard_check_pressed(global.keybinds.left) {global.selected_option -= 1; show_message(global.selected_option)}
		//	Left and right to select options
				
		if keyboard_check_pressed(global.keybinds.select) 
		{
			global.current_subturn += 1
		}
		//	Select to lock the button selected
			
		switch global.selected_button
		{
			case 0:
				global.selected_option = (global.selected_option mod array_length(global.player_options.fight) + array_length(global.player_options.fight)) mod array_length(global.player_options.fight)
				break
			case 1:
				global.selected_option = (global.selected_option mod array_length(global.player_options.act) + array_length(global.player_options.act)) mod array_length(global.player_options.act)
				break
			case 2:
				global.selected_option = (global.selected_option mod array_length(global.player_options.guard) + array_length(global.player_options.guard)) mod array_length(global.player_options.guard)
				break
			case 3:
				global.selected_option = (global.selected_option mod array_length(global.player_options.evade) + array_length(global.player_options.evade)) mod array_length(global.player_options.evade)
				break
		}
		//	Wraps the variable to however long the list is
				
		break
				
	case 2:		//	Player acting
		
			switch global.selected_button
			{
				case 0:		//	Fight?
					switch global.selected_option
					{
						case 0:		//	Stab?
							damage = 200 * (1 + random(0.2))
							show_message("Dealt damage!") 
							global.enemy_stats.hp -= damage
							global.current_subturn += 1
							break
					}
					break
				case 1:		//	Act?
					switch global.selected_option
					{
						case 0:		//	Pray?
							show_message("You held out for dear hope.")
							show_message("...")
							show_message("...but there is none left.")
							global.current_subturn += 1
							break
					}
					break
				case 2:		//	Guard?
					switch global.selected_option
					{
						case 0:	//	Reg. Guard?
							show_message("You guarded!")
							global.current_subturn += 1
							break
						case 1:	//	Counter?
							show_message("You prepared to counter!")
							global.current_subturn += 1
							break
					}
					break
				case 3:		//	Evade?
					switch global.selected_option
					{
						case 0:		//	Evade?
							show_message("You prepared to evade!")
							global.current_subturn += 1
							break
					}
					break
			}
		break
	case 3:		//	Dialogue from enemy
		show_message("meow")
		global.current_subturn += 1
		break
	case 4:		//	Enemy acting
		show_message("Took damage!")
		global.current_subturn += 1
		global.current_turn += 1
		break
		
		
}

global.selected_button = (global.selected_button mod 4 + 4) mod 4
global.current_subturn = (global.current_subturn mod 5 + 5) mod 5

// Keeps both variables within range of 0 - 3 or 0 - 5