--- @sync entry
-- Enter goes into the hovered folder and opens files. Yazi's own Enter opens
-- a folder with $EDITOR, and inside Neovim it closes Yazi instead.
-- With files selected, Enter opens the selection, as before.
return {
	entry = function()
		local hovered = cx.active.current.hovered
		if hovered and hovered.cha.is_dir and #cx.active.selected == 0 then
			ya.emit("enter", {})
		else
			ya.emit("open", {})
		end
	end,
}
