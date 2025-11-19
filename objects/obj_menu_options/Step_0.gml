
if (keyboard_check_pressed(vk_up))    option--;
if (keyboard_check_pressed(vk_down))  option++;

if (option < 0) option = 1;
if (option > 1) option = 0;


if (keyboard_check_pressed(vk_enter)) {
    switch (option) {
        case 0:
            room_goto(menu);
        break;


    }
}
