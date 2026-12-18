' MovieTool GUI launcher WITHOUT any console window.
'
' Double-click this file. It starts movietool.jar through javaw.exe with a
' completely hidden launcher process - no console flash at any point, unlike
' the .bat (which always flashes briefly because it IS a console script).
' The rendering-reliability flags match the ones in movietool.bat.
Option Explicit
Dim fso, shell, dir, jar, javaw, javaHome
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
jar = dir & "\movietool.jar"

If Not fso.FileExists(jar) Then
    ' The jar is missing: the console launcher knows how to build it.
    shell.Run """" & dir & "\movietool.bat""", 1, True
    If Not fso.FileExists(jar) Then
        MsgBox "movietool.jar is missing and could not be built." & vbCrLf & _
               "Run movietool.bat from a console once to see the error.", _
               vbExclamation, "MovieTool"
        WScript.Quit 1
    End If
End If

javaw = "javaw"
javaHome = shell.ExpandEnvironmentStrings("%JAVA_HOME%")
If javaHome <> "" And fso.FileExists(javaHome & "\bin\javaw.exe") Then
    javaw = javaHome & "\bin\javaw.exe"
End If

On Error Resume Next
shell.Run """" & javaw & """ -Dsun.java2d.d3d=false -Dsun.java2d.noddraw=true -Dfile.encoding=UTF-8 -jar """ & jar & """", 0, False
If Err.Number <> 0 Then
    Err.Clear
    MsgBox "Could not start javaw.exe." & vbCrLf & _
           "Install Java (https://adoptium.net) or set JAVA_HOME, or use movietool.bat.", _
           vbExclamation, "MovieTool"
End If
On Error GoTo 0
