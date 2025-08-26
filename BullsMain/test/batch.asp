<%
Dim objShell
Set objShell = Server.CreateObject("WScript.Shell")

' 배치 파일 경로 설정
'batchFilePath = "C:\Users\Administrator\Desktop\dbbackup.bat"
batchFilePath = "C:\Users\Administrator\Desktop\7z.bat"

' 배치 파일 실행
objShell.Run batchFilePath, 0, True

' 잠시 대기
'objShell.Sleep 1000

Set objShell = Nothing
%>