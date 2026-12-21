function GetControls(props)
  local ctrls = {}

  local count = props["Signal Count"].Value
  local type  = props["Signal Type"].Value

  local controlDetails = { String = { control = "Indicator", indicator = "Text"}, Value = { control = "Indicator", indicator = "Meter"}, Boolean = { control = "Indicator", indicator = "Led"}}

  table.insert(ctrls, {
    Name = "Enable",
    ControlType = "Indicator",
    IndicatorType = "LED",
    Count = 1,
    UserPin = false,
    PinStyle = "Input",
  })

  table.insert(ctrls, {
    Name = "Input",
    ControlType = controlDetails[type].control,
    IndicatorType = controlDetails[type].indicator,
    Count = count,
    UserPin = true,
    PinStyle = "Input",
  })

  table.insert(ctrls, {
    Name = "Output",
    ControlType = controlDetails[type].control,
    IndicatorType = controlDetails[type].indicator,
    Count = count,
    UserPin = true,
    PinStyle = "Output",
  })

  return ctrls
end