on open fileItems
	set openCmd to quoted form of POSIX path of (path to resource "open-files")
	repeat with f in fileItems
		set openCmd to openCmd & " " & quoted form of POSIX path of f
	end repeat
	do shell script openCmd
end open
