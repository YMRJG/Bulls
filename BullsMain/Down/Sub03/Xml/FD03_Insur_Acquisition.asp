<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Com_Code = Request("Com_Code")
Group_No = Request("Group_No")
Emp_No = Request("Emp_No")

'직인 출력여부
If Jik_In_Yn = "" Then 
	Jik_In_Yn = "Y"
End If 

'-- Server 이미지경로 (로컬서 출력 할때는 주석처리한다)
'Up_Dir_Gif = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A003\"&Com_Code&".gif"
'Up_Dir_Jpg = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A003\"&Com_Code&".jpg"

'-- Server 이미지경로 (서버반영시 출력 할때는 주석처리한다)
Up_Dir_Gif = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A003\"&Com_Code&".gif"
Up_Dir_Jpg = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A003\"&Com_Code&".jpg"

Set Fso = CreateObject("Scripting.FileSystemObject")

If (Fso.FileExists(Up_Dir_Gif)) Then
	Jik_In = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A003/"&Com_Code&".gif"
ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
	Jik_In = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A003/"&Com_Code&".jpg"
Else
	Jik_In = "" 
End If
   	
Set Fso = Nothing

	sDef = ""
	sDef = sDef & " EXEC P_FD03_INSUR_ACQUISITION_A001		 '"& COM_CODE &"'"
	sDef = sDef & " 				 						,'"& EMP_NO   &"'"
	sDef = sDef & " 				 						,'"& GROUP_NO &"'"
	sDef = sDef & " 				 						,'"& JIK_IN   &"'"

	'Response.Write "     sDef   >>>>>"  &      sDef    & "<br>"
	'Response.End

	Set Rs = dbcon.execute(sDef)

%><!--#include virtual="/PRINT/RsToXml_2011.asp"-->	
