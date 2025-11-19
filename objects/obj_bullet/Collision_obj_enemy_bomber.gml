with (other)
{
    hp -= 25;
    if (hp <= 0)
    {
        instance_destroy();
        global.kills += 1;
    }
}
instance_destroy(); 
