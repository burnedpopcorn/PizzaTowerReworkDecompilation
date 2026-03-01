function scr_room_updated(_room)
{
    with (obj_player)
    {
        hallway = savedhallway;
        hallwaydirection = savedhallwaydirection;
        vhallwaydirection = savedvhallwaydirection;
        verticalhallway = savedverticalhallway;
    }
    
    room_goto_live(_room);
}
