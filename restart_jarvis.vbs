On Error Resume Next
Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
baseDir = fso.GetParentFolderName(WScript.ScriptFullName)

WScript.Sleep 600

' Chi tat dung PID server (KHONG dung /T de tranh tu tat chinh restart_jarvis.vbs)
If WScript.Arguments.Count > 0 Then
    pid = WScript.Arguments(0)
    WshShell.Run "cmd /c taskkill /F /PID " & pid, 0, True
End If

WshShell.Run "cmd /c for /f ""tokens=5"" %a in ('netstat -ano ^| findstr "":8000 "" ^| findstr ""LISTENING""') do taskkill /F /PID %a", 0, True

WScript.Sleep 800
WshShell.CurrentDirectory = baseDir
WshShell.Run """" & baseDir & "\.venv\Scripts\uvicorn.exe"" app:app --host 127.0.0.1 --port 8000", 0, False
