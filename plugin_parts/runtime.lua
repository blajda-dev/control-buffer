print(string.format("Plugin: %s | Initializing...", GetPrettyName()))

local enabled = false

function HandleBufferEnable(obj)
  enabled = obj.Boolean
  for index, object in ipairs(Controls.Input) do
    HandleBufferInput(object, index)
  end
  return enabled
end

function HandleBufferInput(obj, index)
  if enabled then
    print('buffer enabled -- '..tostring(index)..' now '..tostring(obj.String))
    Controls.Output[index].String = obj.String
    Controls.Output[index].Value = obj.Value
    Controls.Output[index].Boolean = obj.Boolean
  else 
    Controls.Output[index].String = ""
    Controls.Output[index].Boolean = false
    Controls.Output[index].Value = 0.0
  end
end

function Initialize()
  --setup event handlers and initial states for enable
  Controls.Enable.EventHandler = HandleBufferEnable
  enabled = HandleBufferEnable(Controls.Enable)
  
  --setup input event handlers
  for index, object in ipairs(Controls.Input) do
    object.EventHandler = function(obj)
      HandleBufferInput(obj, index)
    end
    HandleBufferInput(object, index)
  end
end

Initialize()