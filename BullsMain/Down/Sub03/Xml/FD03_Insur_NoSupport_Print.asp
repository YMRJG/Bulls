<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

COM_CODE = REQUEST("COM_CODE")
EMP_NO = REQUEST("EMP_NO")
SUBMIT_DATE = REQUEST("SUBMIT_DATE")

'===================================================
' XML 객체 생성
'===================================================
'Set Doc = Server.CreateObject("MSXML2.DomDocument")

'직인 출력여부
If Jik_In_Yn = "" Then
	Jik_In_Yn = "Y"
End If

'-- Server 이미지경로 (로컬서 출력 할때는 주석처리한다)
'Up_Dir_Gif = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A005\"&Com_Code&".gif"
'Up_Dir_Jpg = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A005\"&Com_Code&".jpg"

'-- Server 이미지경로 (서버반영시 출력 할때는 주석처리한다)
Up_Dir_Gif = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A005\"&Com_Code&".gif"
Up_Dir_Jpg = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A005\"&Com_Code&".jpg"

Set Fso = CreateObject("Scripting.FileSystemObject")

If (Fso.FileExists(Up_Dir_Gif)) Then
	Jik_In = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A005/"&Com_Code&".gif"
ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
	Jik_In = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A005/"&Com_Code&".jpg"
Else
	Jik_In = ""
End If

Set Fso = Nothing

'***************************************************메인쿼리*****************************************************************
	SDEF = ""
	SDEF = SDEF & " EXEC 	P_FD03_INSUR_NOSUPPORT_PRINT				"
	SDEF = SDEF & " 			 @COM_CODE = '"& COM_CODE &"'				"
	SDEF = SDEF & " 			,@EMP_NO = '"& EMP_NO &"'						"
	SDEF = SDEF & " 			,@SUBMIT_DATE = '"& SUBMIT_DATE &"'						"
	SDEF = SDEF & " 			,@JIK_IN = '"& JIK_IN &"'						"

	'RESPONSE.WRITE SDEF
	'RESPONSE.END

	Set Rs = dbcon.execute(sDef)

%><!--#include virtual="/PRINT/RsToXml_2011.asp"-->	
