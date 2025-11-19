
if (instance_exists(obj_player))
{
    direction = point_direction(x, y, obj_player.x, obj_player.y);
    x += lengthdir_x(vel, direction);
    y += lengthdir_y(vel, direction);
}


if (place_meeting(x, y, obj_player))
{
    with (obj_player)
    {
        hp -= other.damage;
    }
    instance_destroy();
}
var dir = point_direction(x, y, obj_player.x, obj_player.y);
image_angle = dir;
