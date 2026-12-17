function GetControls(props)
  local ctrls = {}

  local count = props["Signal Count"].Value

  table.insert(ctrls, {
    Name = "enable",
    ControlType = "Button",
    ButtonType = "Toggle",
    Count = 1,
    UserPin = true,
    PinStyle = "Both",
  })

  table.insert(ctrls, {
    Name = "input",
    ControlType = "Button",
    ButtonType = "Toggle",
    Count = count,
    UserPin = true,
    PinStyle = "Both",
  })

  table.insert(ctrls, {
    Name = "output",
    ControlType = "Indicator",
    IndicatorType = "Led",
    Count = count,
    UserPin = true,
    PinStyle = "Output",
  })

  return ctrls
end