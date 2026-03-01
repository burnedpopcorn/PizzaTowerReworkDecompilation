function scr_room_updated(arg0)
{
    with (obj_player)
    {
        hallway = savedhallway;
        hallwaydirection = savedhallwaydirection;
        vhallwaydirection = savedvhallwaydirection;
        verticalhallway = savedverticalhallway;
    }
    
    room_goto_live(arg0);
}
