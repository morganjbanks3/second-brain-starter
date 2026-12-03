' run-hidden.vbs: launch a command with no console window.
'
' Scheduled tasks that run powershell.exe flash a console every time they fire, which steals
' focus mid-typing. Task Scheduler's "Hidden" checkbox doesn't fix it (it hides the task from
' the list, not the window), and powershell -WindowStyle Hidden still flashes. wscript.exe has
' no console of its own, and Run(cmd, 0, True) starts the child hidden and waits, so the
' task's exit code is real.
'
' Usage from a task action:
'   Execute   : wscript.exe
'   Arguments : "<this file>" "powershell.exe" "-NoProfile" "-File" "<script>"

Option Explicit
Dim sh, i, arg, cmd
Set sh = CreateObject("WScript.Shell")

If WScript.Arguments.Count = 0 Then
  WScript.Quit 2
End If

cmd = ""
For i = 0 To WScript.Arguments.Count - 1
  arg = WScript.Arguments(i)
  If InStr(arg, " ") > 0 Or InStr(arg, "&") > 0 Then arg = """" & arg & """"
  If cmd = "" Then cmd = arg Else cmd = cmd & " " & arg
Next

WScript.Quit sh.Run(cmd, 0, True)
