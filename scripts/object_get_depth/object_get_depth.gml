function object_get_depth(_obj)
{
    var objID = _obj;
    var ret = 0;
    
    if (objID >= obj_hardmode && objID < array_length_1d(global.__objectID2Depth))
        ret = global.__objectID2Depth[objID];
    
    return ret;
}
