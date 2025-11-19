if (instance_number(obj_enemy) + instance_number(obj_enemy_fast) +
    instance_number(obj_enemy_tank) + instance_number(obj_enemy_bomber) == 0)
{
    show_debug_message("Nova onda: " + string(global.wave));

    for (var i = 0; i < enemy_count; i++)
    {
        var ex = irandom_range(0, room_width);
        var ey = irandom_range(0, room_height);

        
        if (point_distance(ex, ey, obj_player.x, obj_player.y) > 100)
        {
            
            var tipo = choose(obj_enemy, obj_enemy_fast, obj_enemy_tank, obj_enemy_bomber);
            instance_create_layer(ex, ey, "Instances", tipo);
        }
    }

    
    global.wave += 1;
    enemy_count += 2;
}
