on open fileItems
	set editorCmd to do shell script "${SHELL:-/bin/zsh} -lc 'printf %s \"${EDITOR:-nvim}\"'"
	set rexCmd to do shell script "printf %s \"${REX_BIN_DIR:-$HOME/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS}/rex\""
	set rexClient to do shell script (quoted form of rexCmd & " client ls | awk 'NR>1 && $1 != \"-\"{print $1; exit}'")
	repeat with f in fileItems
		set filePath to POSIX path of f
		set cmd to editorCmd & " " & quoted form of filePath

		-- Rex (default)
		set launchCmd to "sid=$(" & quoted form of rexCmd & " new -- " & cmd & ") && " & quoted form of rexCmd & " -C " & quoted form of rexClient & " do session.select session_id=$sid"

		-- Ghostty: comment the Rex line above, uncomment this one
		-- set launchCmd to "open -na Ghostty --args -e " & quoted form of cmd

		do shell script launchCmd
	end repeat
end open
