ButtonHeight = 75
ButtonWidth = 100

IndicatorHeight = 25
IndicatorWidth = 25

TextEntryHeight = 25
TextEntryWidth = 100

ItemMargin = 5

StartPosition = 5

--- func desc
---@param margin number
---@param start number
---@param width number
function GetColumnStartPosition(margin, start, width)
  return margin + start + width
end

--- gets the horizontal starting position
---@param margin number
---@param start number
---@param height number
function GetRowStartPosition(margin, start, height)
  return margin + start + height
end

function GeneratePageMainControlLayout(props)
  local layout = {}
  local graphics = {}

  local CurrentColumnPosition = StartPosition
  local CurrentRowPosition = StartPosition

  --enable control label and button
  table.insert(graphics, { Type = "Label", Text = "Enable", Size = { ButtonWidth, TextEntryHeight }, Position = { CurrentColumnPosition, CurrentRowPosition }, HTextAlign = "Center" })
  CurrentRowPosition = GetRowStartPosition(ItemMargin, CurrentRowPosition, TextEntryHeight)
  layout['enable'] = { Style = "Button", ButtonStyle = "Toggle", FontSize = 22, Legend = "Enabled", Size = { ButtonWidth, ButtonHeight }, Position = { CurrentColumnPosition, CurrentRowPosition } }

  local InputColumnPosition = GetColumnStartPosition(ItemMargin, CurrentColumnPosition, ButtonWidth)
  local OutputColumnPosition = GetColumnStartPosition(ItemMargin, InputColumnPosition, ButtonWidth)

  CurrentRowPosition = StartPosition
  table.insert(graphics, { Type = "Label", Text = "Inputs", Size = { ButtonWidth, TextEntryHeight }, Position = { InputColumnPosition, CurrentRowPosition }, HTextAlign = "Center" })
  table.insert(graphics, { Type = "Label", Text = "Outputs", Size = { IndicatorWidth, TextEntryHeight }, Position = { OutputColumnPosition, CurrentRowPosition }, HTextAlign = "Center" })
  CurrentRowPosition = GetRowStartPosition(ItemMargin, CurrentRowPosition, TextEntryHeight)

  local count = props["Signal Count"].Value

  for i = 1, count do
    local RowPosition = CurrentRowPosition + ((i - 1) * (ButtonHeight + ItemMargin))
    layout['input '..i] = { Style = "Button", ButtonStyle = "Toggle", FontSize = 18, Legend = "Input "..i, Size = { ButtonWidth, ButtonHeight }, Position = { InputColumnPosition, RowPosition } }
    layout['output '..i] = { Style = "Indicator", IndicatorType = "LED", Color = { 0, 255, 0 }, Size = { IndicatorWidth, IndicatorHeight }, Position = { OutputColumnPosition, RowPosition } }
  end

  return layout, graphics
end

function GetControlLayout(props)
  local layout = {}
  local graphics = {}

  local CurrentPage = PageNames[props["page_index"].Value]

  if CurrentPage == "Main" then
    layout, graphics = GeneratePageMainControlLayout(props)
  end

  return layout, graphics
end
