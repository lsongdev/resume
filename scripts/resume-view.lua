-- The role annotations are shared with the HTML view selector.
local valid = { all = true, frontend = true, backend = true, lead = true, platform = true, product = true }

local function annotation(inline)
  if inline.t == 'RawInline' and inline.format == 'html' then
    return inline.text:match('^<!%-%-%s*roles:%s*(.-)%s*%-%->$')
  end
end

local function visible(block, view)
  if view == 'all' or not block or
      (block.t ~= 'Header' and block.t ~= 'Para' and block.t ~= 'Plain') then
    return true
  end
  local tagged, matches = false, false
  for _, inline in ipairs(block.content) do
    local value = annotation(inline)
    if value then
      local roles, all_valid = {}, true
      for token in (value .. ','):gmatch('(.-),') do
        local role = token:match('^%s*(.-)%s*$')
        if not valid[role] then all_valid = false end
        roles[role] = true
      end
      if all_valid then
        tagged = true
        matches = matches or roles[view] == true
      end
    end
  end
  return not tagged or matches
end

local function select_blocks(blocks, view)
  local out = pandoc.List()
  local hidden_level
  for _, block in ipairs(blocks) do
    if block.t == 'Header' and hidden_level and block.level <= hidden_level then
      hidden_level = nil
    end
    if not hidden_level then
      if block.t == 'Header' and not visible(block, view) then
        hidden_level = block.level
      elseif block.t == 'OrderedList' or block.t == 'BulletList' then
        local items = pandoc.List()
        for _, item in ipairs(block.content) do
          if visible(item[1], view) then
            local selected = select_blocks(item, view)
            if #selected > 0 then items:insert(selected) end
          end
        end
        if #items > 0 then
          block.content = items
          out:insert(block)
        end
      elseif visible(block, view) then
        out:insert(block)
      end
    end
  end
  if view ~= 'all' then
    for i = #out, 1, -1 do
      local block, after = out[i], out[i + 1]
      if block.t == 'Header' and (not after or (after.t == 'Header' and after.level <= block.level)) then
        out:remove(i)
      end
    end
  end
  return out
end

function Pandoc(doc)
  local view = pandoc.utils.stringify(doc.meta['resume-view'] or 'all')
  if not valid[view] then error('Unknown resume view: ' .. view) end
  doc.meta['resume-view'] = nil
  doc.blocks = select_blocks(doc.blocks, view)
  return doc:walk({
    RawInline = function(inline)
      if annotation(inline) then return {} end
    end,
  })
end
