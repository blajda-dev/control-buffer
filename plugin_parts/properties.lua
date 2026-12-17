function GetProperties()
  local props = {}

  table.insert(props, {
    Name = "Signal Count",
    Type = "integer",
    Min = 1,
    Max = 64,
    Value = 8,
  })

  return props
end