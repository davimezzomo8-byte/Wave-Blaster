
var move_x = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var move_y = keyboard_check(ord("S")) - keyboard_check(ord("W"));
if (move_x != 0 || move_y != 0)
{
    var dir = point_direction(0, 0, move_x, move_y);
    x += lengthdir_x(vel, dir);
    y += lengthdir_y(vel, dir);
}


image_angle = point_direction(x, y, mouse_x, mouse_y);

// Sistema de tiro
if (cooldown > 0) cooldown -= 1;

if (mouse_check_button(mb_left) && cooldown <= 0)
{
    var dir = point_direction(x, y, mouse_x, mouse_y);
    var b = instance_create_layer(x, y, "Instances", obj_bullet);
    b.direction = dir;
    b.speed = 12;
    b.image_angle = dir;
    cooldown = 15;
	audio_play_sound(tiro, 1, false)
}


if (keyboard_check_pressed(ord("E")) && wave_cooldown <= 0) {
    var w = instance_create_layer(x, y, "Instances", obj_wavepulse);
    wave_cooldown = room_speed * 8;
}




if (wave_cooldown > 0) wave_cooldown -= 1;


if (hp <= 0)
{
    room_goto(morte)
	audio_play_sound(dead_sound, 1, false)
}

if (x < 0) x = 0;
if (x > room_width) x = room_width;

if (y < 0) y = 0;
if (y > room_height) y = room_height;
