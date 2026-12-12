-- neu.lua: Spans/Divs mit der Klasse .neu blau färben (PDF/LaTeX-Ausgabe).
-- In HTML kommt die Farbe aus style.css (.neu).
function Span(el)
  if el.classes:includes("neu") and FORMAT:match("latex") then
    local out = { pandoc.RawInline("latex", "\\textcolor{blue}{") }
    for _, inline in ipairs(el.content) do table.insert(out, inline) end
    table.insert(out, pandoc.RawInline("latex", "}"))
    return out
  end
end

function Div(el)
  if el.classes:includes("neu") and FORMAT:match("latex") then
    table.insert(el.content, 1, pandoc.RawBlock("latex", "\\color{blue}"))
    table.insert(el.content, pandoc.RawBlock("latex", "\\color{black}"))
    return el
  end
end
