function GetProperties()
  local props = {}

  table.insert(props, 
    { Name = "Signal Count", Type = "integer", Min = 2, Max = 64, Value = 2 }
  )

  table.insert(props, 
    { Name = "Signal Type", Type = "enum", Choices = { "string", "value", "boolean" }, Value = "boolean" }
  )

  return props
end