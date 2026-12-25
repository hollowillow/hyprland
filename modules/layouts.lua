local ws = hl.get_active_workspace()  

if ws then
    if ws.tiled_layout == "master" then  
        require('modules.layouts.master')
    elseif ws.tiled_layout == "scrolling" then  
        require('modules.layouts.scrolling')
    end
end
