print(string.format("Plugin: %s | Initializing...", GetPrettyName()))

local enabled = false

function HandleBufferEnable(obj)
  enabled = obj.Boolean
  for index, object in ipairs(Controls['input']) do
    HandleBufferInput(object, index)
  end
  return enabled
end

function HandleBufferInput(obj, index)
  if enabled then
    print('buffer enabled -- '..tostring(index)..' now '..tostring(obj.Boolean))
    Controls['output'][index].Boolean = obj.Boolean
  else 
    Controls['output'][index].Boolean = false
  end
end

function Initialize()
  --setup event handlers and initial states for enable
  Controls['enable'].EventHandler = HandleBufferEnable
  enabled = HandleBufferEnable(Controls['enable'])
  
  --setup input event handlers
  for index, object in ipairs(Controls['input']) do
    object.EventHandler = function(obj)
      HandleBufferInput(obj, index)
    end
    HandleBufferInput(object, index)
  end
end

Initialize()