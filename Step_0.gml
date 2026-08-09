  
switch global.current_subturn 
{
	#region		Player choosing buttons
	case 0:

		if keyboard_check_pressed(global.keybinds.left)		{global.selected_button -= 1}
		if keyboard_check_pressed(global.keybinds.right)	{global.selected_button += 1}

		if keyboard_check_pressed(global.keybinds.select)	{global.current_subturn += 1}
		
		global.selected_button = (global.selected_button % 4 + 4) % 4; break
		//	Keeps global.selected_button within range

	#endregion
	
	#region		Player choosing which option for button
	case 1:
		
		if array_length(global.player_options[global.selected_button]) == 0 {global.current_subturn += 1; break}
		//	If no options, skip step

		if keyboard_check_pressed(global.keybinds.left)		{global.selected_option -= 1}	
		if keyboard_check_pressed(global.keybinds.right)	{global.selected_option += 1}

		if keyboard_check_pressed(global.keybinds.select)	{global.current_subturn += 1}

		
		global.selected_option = (global.selected_option % array_length(global.player_options[global.selected_button]) + array_length(global.player_options[global.selected_button])) % array_length(global.player_options[global.selected_button]); break
		//	Keeps global.selected_option within range
			
	#region		Player doing what they've selected
	case 2:
		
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
	#endregion
		
	#region		Dialogue from enemy
	case 3:
		show_message("meow")
		global.current_subturn += 1
		break
	#endregion
	
	#region		Enemy doing something to you	
	case 4:
		show_message("Took damage!")
		global.current_subturn = 0
		global.current_turn += 1	
		global.selected_button = 0
	#endregion
}


