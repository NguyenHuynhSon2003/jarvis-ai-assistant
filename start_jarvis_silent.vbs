Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
baseDir = fso.GetParentFolderName(WScript.ScriptFullName)
WshShell.CurrentDirectory = baseDir
WshShell.Run """" & baseDir & "\.venv\Scripts\uvicorn.exe"" app:app --host 127.0.0.1 --port 8000", 0, False
