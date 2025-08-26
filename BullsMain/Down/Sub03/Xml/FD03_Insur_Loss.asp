<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

Com_Code = Request("Com_Code")
Group_No = Request("Group_No")
Emp_No = Request("Emp_No")

%>

<%

Group_No = Request("Group_No")

'일단 첫번째 사번 가져오기

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Top 1 Emp_No "
sDef = sDef & " From "
sDef = sDef & " 		TB3110"
sDef = sDef & " Where "
sDef = sDef & "		Com_Code = '" & Com_Code & "'"
sDef = sDef & "		and Group_No = '"& Group_No &"'"
sDef = sDef & " Order By "
sDef = sDef & "				Emp_No "

Set Rs = Dbcon.Execute(sDef)

If Not(Rs.EOF or Rs.BOF) Then

	CheckEmpNo = Rs(0)

Else

	CheckEmpNo = ""

End If

Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Top 1 Emp_No "
sDef = sDef & " From "
sDef = sDef & " 		TB3111"
sDef = sDef & " Where "
sDef = sDef & "		Com_Code = '" & Com_Code & "'"
sDef = sDef & "		and Group_No = '"& Group_No &"'"
sDef = sDef & " Order By "
sDef = sDef & "				Emp_No "

Set Rs = Dbcon.Execute(sDef)

If Not(Rs.EOF or Rs.BOF) Then

	CheckEmpNo_1 = Rs(0)

Else

	CheckEmpNo_1 = ""

End If

Set Rs = Nothing

if CheckEmpNo = "" Then

	CheckEmpNo = CheckEmpNo_1

End If

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

'직인 출력여부
If Jik_In_Yn = "" Then
	Jik_In_Yn = "Y"
End If

'-- Server 이미지경로 (로컬서 출력 할때는 주석처리한다)
'Up_Dir_Gif_R = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Right\"&Com_Code&".gif"
'Up_Dir_Gif_L = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Left\"&Com_Code&".gif"
'Up_Dir_Jpg_R = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Right\"&Com_Code&".jpg"
'Up_Dir_Jpg_L = "D:\Report_File\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Left\"&Com_Code&".jpg"

'-- Server 이미지경로 (서버반영시 출력 할때는 주석처리한다)
Up_Dir_Gif_R = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Right\"&Com_Code&".gif"
Up_Dir_Gif_L = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Left\"&Com_Code&".gif"
Up_Dir_Jpg_R = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Right\"&Com_Code&".jpg"
Up_Dir_Jpg_L = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD03\Images\"&Com_Code&"\A004\Left\"&Com_Code&".jpg"

Set Fso = CreateObject("Scripting.FileSystemObject")

If (Fso.FileExists(Up_Dir_Gif_R)) Then
	Jik_In_R = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A004/Right/"&Com_Code&".gif"
ElseIf (Fso.FileExists(Up_Dir_Gif_L)) Then
	Jik_In_L = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A004/Left/"&Com_Code&".gif"
ElseIf (Fso.FileExists(Up_Dir_Jpg_R)) Then
	Jik_In_R = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A004/Right/"&Com_Code&".jpg"
ElseIf (Fso.FileExists(Up_Dir_Jpg_L)) Then
	Jik_In_L = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD03/Images/"&Com_Code&"/A004/Left/"&Com_Code&".jpg"
Else
	Jik_In_R = ""
	Jik_In_L = ""
End If

Set Fso = Nothing

	sDef = ""
	sDef = sDef & " EXEC P_INSUR_LOSS_PRINT_2010		 '"& COM_CODE &"'"
	sDef = sDef & " 				 						,'"& EMP_NO   &"'"
	sDef = sDef & " 				 						,'"& GROUP_NO &"'"
	sDef = sDef & " 				 						,'"& JIK_IN_R &"'"
	sDef = sDef & " 				 						,'"& JIK_IN_L &"'"

	'response.write sdef
	'response.end

	Set Rs = dbcon.execute(sDef)

%><!--#include virtual="/PRINT/RsToXml_2011.asp"-->	
