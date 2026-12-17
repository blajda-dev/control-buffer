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
  table.insert(graphics, { Type = "Label", Text = "Enable", Size = { TextEntryWidth, TextEntryHeight }, Position = { CurrentColumnPosition, CurrentRowPosition }, HTextAlign = "Center" })
  CurrentRowPosition = GetRowStartPosition(ItemMargin, CurrentRowPosition, TextEntryHeight)
  layout['Enable'] = { Style = "LED", FontSize = 22, Legend = "Enabled", Size = { IndicatorWidth, IndicatorHeight }, Position = { (CurrentColumnPosition + (TextEntryWidth / 2)) - (IndicatorWidth / 2), CurrentRowPosition } }

  local InputColumnPosition = GetColumnStartPosition(ItemMargin, CurrentColumnPosition, TextEntryWidth)
  local OutputColumnPosition = GetColumnStartPosition(ItemMargin, InputColumnPosition, TextEntryWidth)

  CurrentRowPosition = StartPosition
  table.insert(graphics, { Type = "Label", Text = "Inputs", Size = { TextEntryWidth, TextEntryHeight }, Position = { InputColumnPosition, CurrentRowPosition }, HTextAlign = "Center" })
  table.insert(graphics, { Type = "Label", Text = "Outputs", Size = { TextEntryWidth, TextEntryHeight }, Position = { OutputColumnPosition, CurrentRowPosition }, HTextAlign = "Center" })
  CurrentRowPosition = GetRowStartPosition(ItemMargin, CurrentRowPosition, TextEntryHeight)

  local count = props["Signal Count"].Value

  for i = 1, count do
    local RowPosition = CurrentRowPosition + ((i - 1) * (TextEntryHeight + ItemMargin))
    layout['Input '..i] = { Style = "Text", FontSize = 18, Legend = "Input "..i, Size = { TextEntryWidth, TextEntryHeight }, Position = { InputColumnPosition, RowPosition }, Color = { 0, 0, 0, 0 }, Margin = 0, TextColor = {255, 255, 255} }
    layout['Output '..i] = { Style = "Text", FontSize = 18, Legend = "Input "..i, Size = { TextEntryWidth, TextEntryHeight }, Position = { OutputColumnPosition, RowPosition }, Color = { 0, 0, 0, 0}, Margin = 0, TextColor = {255, 255, 255} }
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
