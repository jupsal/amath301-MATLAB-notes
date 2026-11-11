--[[
stepper.lua — click-through demonstrations for the course notes

Shows a sequence of stages one at a time, with Previous / Next buttons,
a stage counter and a slider. Each stage is a picture, the text that
goes with it (a panel next to the picture), and a caption under both.
The MATLAB demonstrations write all of this for you (mode = "frames"):
a folder with stage_01.png, stage_02.png, ... and _stages.md. Then, in
the .qmd:

    ::: {.stepper src="figures/fe_system"}
    :::

src is the folder, relative to the .qmd file or to the project folder
(both work, e.g. "../figures/demo" or "figures/demo" from a chapter in a
subfolder). The filter reads src/_stages.md and finds the pictures in the
same folder. If it can't find it, the render prints a warning and the
stepper is left out.

You can also write the stages by hand, inside the div:

    ::: {.stepper}

    ::: {.stepper-stage}
    ![](figures/step1.png){fig-alt="..."}

    ::: {.stepper-panel}
    Text next to the picture (math, lists and code all work).
    :::

    ::: {.stepper-caption}
    One line under the picture.
    :::
    :::

    ::: {.stepper-stage}
    ...
    :::

    :::

Panel and caption are both optional. In the text, these classes colour
a span: [...]{.stepper-x} (blue), [...]{.stepper-y} (dark orange),
[...]{.stepper-red}, [...]{.stepper-orange}, [...]{.stepper-green},
[...]{.stepper-pink}, [...]{.stepper-purple}, [...]{.stepper-brown},
[...]{.stepper-muted}
(grey); [...]{.stepper-indent} indents it. All have 4.5:1 contrast,
with lighter versions in the dark theme.

It is as wide as the text, with the picture on the left and the text
(panel, then caption) on the right. It resizes with the page; on phones
the text goes under the picture. To put it in a (collapsible) callout,
with a note above it, write the callout around it as usual:

    ::: {.callout-note collapse="true"}
    ## Step through the demonstration

    A note about the demonstration.

    ::: {.stepper src="figures/fe_system"}
    :::
    :::

Optional attributes on the stepper div:
  title="..."     its name for screen readers (default "Step through the
                  demonstration").
  width="page"    wider than the text (Quarto's column-page; not inside
                  a callout).
  callout="note"  put it in its own callout box with title as the title
                  (also collapse="true", appearance="simple", icon="false").

How students use it: Previous / Next buttons, the slider, or the left /
right arrow keys (and Home / End) after clicking into it. It never moves
on its own. Screen readers hear "Stage 3 of 22" when the stage changes;
the text of each stage is real text, so it can be read and searched.

Without JavaScript (and in PDF or Word output) all stages are shown one
after another.

Usage: put this file next to your .qmd (or in the project) and add

    filters:
      - stepper.lua
]]

local css_js_added = false
local count = 0

local CSS = [[
<style>
.stepper{margin:.25rem 0 0}
.stepper:focus-visible{outline:3px solid #2b5797;outline-offset:4px;border-radius:4px}
.stepper-controls{display:flex;flex-wrap:wrap;align-items:center;gap:.4rem .75rem;margin-bottom:.6rem;font-size:.95rem}
.stepper-controls[hidden]{display:none}
.stepper-controls button{font:inherit;padding:.2rem .7rem;border:1px solid #2b5797;border-radius:4px;
  background:#2b5797;color:#fff;cursor:pointer;white-space:nowrap}
.stepper-controls button[aria-disabled="true"]{background:transparent;color:var(--bs-secondary-color,#6c757d);
  border-color:#adb5bd;cursor:default}
.stepper-controls button:focus-visible,.stepper-controls input:focus-visible{outline:3px solid #f2b705;outline-offset:2px}
.stepper-count{min-width:7.5em;text-align:center;font-weight:600;white-space:nowrap}
.stepper-controls input[type=range]{flex:1 1 6rem;min-width:5rem;accent-color:#2b5797}
/* one stage: the picture on the left; the panel and the caption on the right */
.stepper-stage{display:grid;grid-template-columns:minmax(0,1.2fr) minmax(0,1fr);grid-template-rows:auto 1fr;
  column-gap:1rem;align-items:start;min-width:0}
.stepper-stage + .stepper-stage{margin-top:1.5rem}
.stepper-figure{grid-column:1;grid-row:1 / span 2;min-width:0}
.stepper-figure img{display:block;width:100%;height:auto;margin:0}
.stepper-figure p,.stepper-figure figure,.stepper-figure .quarto-figure{margin:0}
.stepper-panel{grid-column:2;grid-row:1;min-width:0;overflow-x:auto;font-size:.9rem}
.stepper-panel p{margin:0 0 .35rem}
.stepper-panel pre,.stepper-panel div.sourceCode{margin:.2rem 0 .5rem;font-size:.78rem}
.stepper-caption{grid-column:2;grid-row:2;min-width:0;border-top:1px solid var(--bs-border-color,#e3e6ea);
  margin-top:.4rem;padding-top:.4rem;font-size:.9rem;align-self:start}
.stepper-caption p{margin:0}
.stepper-stage:not(:has(.stepper-panel)) .stepper-caption{grid-row:1}
/* with JavaScript: all stages in the same place, one visible */
.stepper-js .stepper-stages{display:grid;grid-template-columns:minmax(0,1fr)}
.stepper-js .stepper-stage{grid-area:1/1;margin-top:0;visibility:hidden}
.stepper-js .stepper-stage.stepper-current{visibility:visible}
/* narrower: more room for the text; very narrow (phones): the text goes
   under the picture. Sized by the stepper's own width (container queries),
   with a screen-width fallback for old browsers. */
.stepper{container-type:inline-size;container-name:stepper}
@container stepper (max-width: 620px){
  .stepper-stage{grid-template-columns:minmax(0,1fr) minmax(0,1fr)}
  .stepper-panel,.stepper-caption{font-size:.84rem}
}
@container stepper (max-width: 440px){
  .stepper-stage{grid-template-columns:minmax(0,1fr)}
  .stepper-figure,.stepper-panel,.stepper-caption{grid-column:1;grid-row:auto}
}
@supports not (container-type:inline-size){
  @media (max-width: 575.98px){
    .stepper-stage{grid-template-columns:minmax(0,1fr)}
    .stepper-figure,.stepper-panel,.stepper-caption{grid-column:1;grid-row:auto}
  }
}
.stepper-x{color:#0072BD}
.stepper-y{color:#B5441A}
.stepper-red{color:#C00000}
.stepper-muted{color:#555}
.stepper-orange{color:#B35900}
.stepper-green{color:#1E7B1E}
.stepper-pink{color:#B0347F}
.stepper-purple{color:#7E3FB0}
.stepper-brown{color:#8C564B}
.stepper-indent{display:inline-block;margin-left:1.2em}
/* dark theme: lighter versions of the same colours */
body.quarto-dark .stepper-x{color:#5AA9E6}
body.quarto-dark .stepper-y{color:#F08A5D}
body.quarto-dark .stepper-red{color:#FF6B6B}
body.quarto-dark .stepper-muted{color:#ADB5BD}
body.quarto-dark .stepper-orange{color:#FFA94D}
body.quarto-dark .stepper-green{color:#69DB7C}
body.quarto-dark .stepper-pink{color:#F783AC}
body.quarto-dark .stepper-purple{color:#C9A0FF}
body.quarto-dark .stepper-brown{color:#D7A88F}
.stepper-sr{position:absolute;width:1px;height:1px;padding:0;margin:-1px;overflow:hidden;
  clip:rect(0,0,0,0);white-space:nowrap;border:0}
</style>
]]

local JS = [[
<script>
(function () {
  function init(root) {
    var stages = Array.prototype.slice.call(
      root.querySelectorAll('.stepper-stages > .stepper-stage'));
    var n = stages.length;
    if (n === 0) return;
    var controls = root.querySelector('.stepper-controls');
    var prev = root.querySelector('.stepper-prev');
    var next = root.querySelector('.stepper-next');
    var range = root.querySelector('.stepper-range');
    var num = root.querySelector('.stepper-num');
    var live = root.querySelector('.stepper-live');
    var i = 0;
    root.classList.add('stepper-js');
    controls.hidden = false;
    range.max = String(n);

    function show(k, announce) {
      i = Math.max(0, Math.min(n - 1, k));
      stages.forEach(function (s, m) {
        var on = m === i;
        s.classList.toggle('stepper-current', on);
        s.setAttribute('aria-hidden', on ? 'false' : 'true');
        if ('inert' in s) s.inert = !on;
      });
      num.textContent = String(i + 1);
      range.value = String(i + 1);
      range.setAttribute('aria-valuetext', 'Stage ' + (i + 1) + ' of ' + n);
      prev.setAttribute('aria-disabled', i === 0 ? 'true' : 'false');
      next.setAttribute('aria-disabled', i === n - 1 ? 'true' : 'false');
      if (announce) live.textContent = 'Stage ' + (i + 1) + ' of ' + n;
    }

    prev.addEventListener('click', function () { show(i - 1, true); });
    next.addEventListener('click', function () { show(i + 1, true); });
    range.addEventListener('input', function () { show(Number(range.value) - 1, true); });
    root.addEventListener('keydown', function (e) {
      if (e.target === range) return;          // the slider handles its own keys
      var k = null;
      if (e.key === 'ArrowRight') k = i + 1;
      else if (e.key === 'ArrowLeft') k = i - 1;
      else if (e.key === 'Home') k = 0;
      else if (e.key === 'End') k = n - 1;
      if (k !== null) { e.preventDefault(); show(k, true); }
    });
    show(0, false);
  }
  function start() {
    document.querySelectorAll('.stepper').forEach(init);
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start);
  else start();
})();
</script>
]]

local function warn(msg)
  if quarto.log and quarto.log.warning then
    quarto.log.warning(msg)
  else
    io.stderr:write("WARNING: " .. msg .. "\n")
  end
end

-- Find src/_stages.md: relative to the .qmd first, then relative to the
-- project folder (so src="figures/demo" works from any chapter). The
-- pictures are pointed at the same folder, relative to the page.
local function read_stages(src)
  local page_dir = pandoc.path.directory(quarto.doc.input_file)
  local candidates = {pandoc.path.join({page_dir, src})}
  local proj = quarto.project and quarto.project.directory
  if proj and not pandoc.path.is_absolute(src) then
    table.insert(candidates, pandoc.path.join({proj, src}))
  end
  local folder, text
  for _, dir in ipairs(candidates) do
    local f = io.open(pandoc.path.join({dir, "_stages.md"}), "r")
    if f then
      folder, text = dir, f:read("a")
      f:close()
      break
    end
  end
  if not folder then
    warn("stepper: could not find " .. pandoc.path.join({src, "_stages.md"})
      .. " (looked relative to the .qmd file and to the project folder).")
    return nil
  end
  -- the folder as seen from the page, e.g. ../figures/demo
  local rel = pandoc.path.make_relative(folder, page_dir, true)
  rel = rel:gsub("\\", "/"):gsub("/+$", "")
  local doc = pandoc.read(text, "markdown")
  return doc.blocks:walk({
    Image = function(img)
      if not img.src:match("^%a[%w+.-]*:") and not img.src:match("^/") then
        img.src = (rel == "" or rel == ".") and img.src or (rel .. "/" .. img.src)
      end
      return img
    end
  })
end

-- A stage, laid out as: figure (everything that is not the panel or the
-- caption), panel, caption.
local function layout_stage(stage)
  local fig, panel, caption = pandoc.List(), nil, nil
  for _, b in ipairs(stage.content) do
    if b.t == "Div" and b.classes:includes("stepper-panel") then
      panel = b
    elseif b.t == "Div" and b.classes:includes("stepper-caption") then
      caption = b
    else
      fig:insert(b)
    end
  end
  local out = pandoc.List()
  if #fig > 0 then out:insert(pandoc.Div(fig, pandoc.Attr("", {"stepper-figure"}))) end
  if panel then out:insert(panel) end
  if caption then out:insert(caption) end
  stage.content = out
  return stage
end

function Div(el)
  if not el.classes:includes("stepper") then return nil end

  local blocks = el.content
  local src = el.attributes["src"]
  if src then
    local read = read_stages(src)
    if not read then return nil end
    blocks = read
  end

  local stages = pandoc.List()
  for _, b in ipairs(blocks) do
    if b.t == "Div" and b.classes:includes("stepper-stage") then
      stages:insert(layout_stage(b))
    end
  end
  if #stages == 0 then
    warn("stepper: no stages found (each stage is a ::: {.stepper-stage} div).")
    return blocks
  end

  if not quarto.doc.is_format("html") then
    return stages              -- PDF, Word, ...: all stages in order
  end

  if not css_js_added then
    css_js_added = true
    quarto.doc.include_text("in-header", CSS)
    quarto.doc.include_text("after-body", JS)
  end
  count = count + 1
  local id = el.identifier ~= "" and el.identifier or ("stepper-" .. count)
  local label = el.attributes["title"] or "Step through the demonstration"
  local n = #stages

  local controls = pandoc.RawBlock("html",
    '<div class="stepper-controls" hidden>'
    .. '<button type="button" class="stepper-prev">&#9664; Previous</button>'
    .. '<span class="stepper-count">Stage <span class="stepper-num">1</span> of ' .. n .. '</span>'
    .. '<button type="button" class="stepper-next">Next &#9654;</button>'
    .. '<input type="range" class="stepper-range" min="1" max="' .. n .. '" value="1" step="1"'
    .. ' aria-label="Stage">'
    .. '</div>'
    .. '<div class="stepper-live stepper-sr" aria-live="polite"></div>')

  local label_html = label:gsub("&", "&amp;"):gsub('"', "&quot;"):gsub("<", "&lt;")
  local stepper = pandoc.Div({
    pandoc.RawBlock("html", '<div class="stepper" id="' .. id .. '" role="group" tabindex="0"'
      .. ' aria-label="' .. label_html .. '">'),
    controls,
    pandoc.Div(stages, pandoc.Attr("", {"stepper-stages"})),
    pandoc.RawBlock("html", "</div>"),
  })

  local result = stepper

  -- Optional: its own callout box (callout="note", "tip", ...). Usually
  -- you put the stepper inside your own callout instead. Callouts written
  -- as ::: {.callout-note} are made before filters run, so this one is
  -- made with Quarto's own function.
  local kind = el.attributes["callout"]
  if kind then
    kind = kind:gsub("^callout%-", "")
    local function flag(v)
      if v == nil then return nil end
      return v == "true" or v == "yes"
    end
    if quarto.Callout then
      result = quarto.Callout({
        type = kind,
        title = pandoc.Inlines({pandoc.Str(label)}),
        content = pandoc.Blocks({stepper}),
        collapse = flag(el.attributes["collapse"]),
        appearance = el.attributes["appearance"],
        icon = flag(el.attributes["icon"]),
      })
    else
      result = pandoc.Div({stepper}, pandoc.Attr("", {"callout-" .. kind}, {title = label}))
    end
  end
  if el.attributes["width"] == "page" then
    return pandoc.Div({result}, pandoc.Attr("", {"column-page"}))
  end
  return result
end
