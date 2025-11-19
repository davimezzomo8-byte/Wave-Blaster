
if (keyboard_check_pressed(vk_up))    option--;
if (keyboard_check_pressed(vk_down))  option++;

if (option < 0) option = 2;
if (option > 2) option = 0;

// confirmar opção
if (keyboard_check_pressed(vk_enter)) {
    switch (option) {
        case 0:
            room_goto(menu);
        break;

        case 1:
            room_goto(game);
        break;

        case 2:
            game_end();
        break;
        
		case 3:
            save_game();

        break;
    }
}
