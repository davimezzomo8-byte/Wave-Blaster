if (instance_exists(obj_player))
{
    direction = point_direction(x, y, obj_player.x, obj_player.y);
    x += lengthdir_x(vel, direction);
    y += lengthdir_y(vel, direction);
}


if (distance_to_object(obj_player) < explosion_range / 2)
{
    with (obj_player)
    {
        hp -= other.damage;
    }

    
    instance_create_layer(x, y, "Instances", obj_explosion);
    instance_destroy();
}
var dir = point_direction(x, y, obj_player.x, obj_player.y);
image_angle = dir;
