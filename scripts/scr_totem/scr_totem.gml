function totem_empty(arg0)
{
    with (arg0)
    {
        for (var i = 0; i < array_length(cheeseID); i++)
        {
            if (cheeseID[i] == -4)
                return 1;
        }
        
        return 0;
    }
}

function totem_add(arg0, arg1)
{
    with (arg0)
    {
        for (var i = 0; i < array_length(cheeseID); i++)
        {
            if (cheeseID[i] == -4)
            {
                cheeseID[i] = arg1;
                return 1;
            }
        }
        
        return 0;
    }
}

function totem_clear(arg0)
{
    with (arg0)
    {
        for (var i = 0; i < array_length(cheeseID); i++)
        {
            if (cheeseID[i] != -4 && (!instance_exists(cheeseID[i]) || cheeseID[i].state != UnknownEnum.Value_188))
            {
                if (instance_exists(cheeseID[i]))
                    cheeseID[i].totemID = -4;
                
                cheeseID[i] = -4;
            }
        }
    }
}

function totem_count(arg0)
{
    var c = 0;
    
    with (arg0)
    {
        for (var i = 0; i < array_length(cheeseID); i++)
        {
            if (cheeseID[i] != -4)
                c++;
        }
        
        return c;
    }
}
