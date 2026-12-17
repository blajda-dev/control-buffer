function GetControls(props)
  local ctrls = {}

  local count = props["Signal Count"].Value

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
    ControlType = "Indicator",
    IndicatorType = "Text",
    Count = count,
    UserPin = true,
    PinStyle = "Input",
  })

  table.insert(ctrls, {
    Name = "Output",
    ControlType = "Indicator",
    IndicatorType = "Text",
    Count = count,
    UserPin = true,
    PinStyle = "Output",
  })

  return ctrls
end