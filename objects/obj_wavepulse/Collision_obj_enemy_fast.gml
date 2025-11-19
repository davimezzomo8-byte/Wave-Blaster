with (other)
{
    hp -= 5000;
    if (hp <= 0)
    {
        instance_destroy();
        global.kills += 1;
    }
}

