// Feather disable all

/// "Consumes" all user input.
/// 
/// @param [layerOrName=current]
/// @param [environmentOrName=current]

function BentoInputConsume(_layerOrName = undefined, _environmentOrName = undefined)
{
    static _hotkeyArray = [];
    
    with(__BentoLayerSeek(_layerOrName,_environmentOrName))
    {
        __primaryConsumed = true;
        
        var _map = __environment.__envHotkeySeenMap;
        var _key = ds_map_find_first(_map);
        repeat(ds_map_size(_map))
        {
            __hotkeyConsumedMap[? _key] = true; //TODO - Consider moving consume to environment
            _key = ds_map_find_next(_map, _key);
        }
    }
}