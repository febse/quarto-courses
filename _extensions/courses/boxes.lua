-- Turns `::: {.rigor title="..."}` and `::: {.history title="..."}` into collapsed callouts.
-- rigor: the more rigorous tier (the icon marks the tier, so the title is only the topic).
-- history: optional historical notes.
-- Icons and colours are set in courses.css.
local box_classes = { "rigor", "history" }

function Div(el)
  local matched = false
  for _, class in ipairs(box_classes) do
    if el.classes:includes(class) then matched = true end
  end
  if not matched then return nil end
  el.classes:insert("callout-note")
  if el.attributes["collapse"] == nil then el.attributes["collapse"] = "true" end
  local title = el.attributes["title"]
  if title then el.attributes["title"] = title:sub(1, 1):upper() .. title:sub(2) end
  return el
end

-- Attaches the stylesheet for the boxes (rigor, history, video) to HTML output.
function Meta(meta)
  if quarto.doc.is_format("html") then
    quarto.doc.add_html_dependency({
      name = "courses",
      version = "1.2.0",
      stylesheets = { "courses.css" },
    })
  end
  return nil
end
