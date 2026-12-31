Option Explicit
' Double-click to render all, or run from the command line:
' cscript //nologo scripts\render_mermaid_files.vbs -All
' cscript //nologo scripts\render_mermaid_files.vbs -Files workflow_flow_chart.md "another chart.md"

Dim shell, fso, args, command, first, i, files, result, renderAll
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
Set args = WScript.Arguments
shell.CurrentDirectory = fso.GetParentFolderName(WScript.ScriptFullName)

command = "powershell.exe -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned "
renderAll = (args.Count = 0)
If args.Count = 1 Then renderAll = (LCase(args(0)) = "-all")
If renderAll Then
    command = command & "-File .\render_mermaid_files.ps1 -All"
Else
    first = 0
    If LCase(args(0)) = "-files" Then first = 1
    If first = args.Count Then
        WScript.Echo "Provide at least one filename after -Files."
        WScript.Quit 2
    End If

    ' Windows PowerShell -File cannot bind an array. Keep filenames out of the command.
    files = ""
    For i = first To args.Count - 1
        If i > first Then files = files & "|"
        files = files & args(i)
    Next
    shell.Environment("Process")("MERMAID_FILES") = files
    command = command & "-Command ""& .\render_mermaid_files.ps1 -Files ($env:MERMAID_FILES.Split('|'))"""
End If

result = shell.Run(command, 1, True)
If result <> 0 Then WScript.Echo "Rendering failed (exit code " & result & ")."
WScript.Quit result
