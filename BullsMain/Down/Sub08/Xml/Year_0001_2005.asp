<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%


	'/**** 중도연말정산에서 넘어오는 사번 ****/
	Emp_No = Request("Emp_No")
	
	'/**** 연말정산에서 넘어오는 사번 ****/
	Emp_No1 = Request("Emp_No1")
	Emp_No2 = Request("Emp_No2")
	
	
	Base_Year = Request("Base_Year")
	Fac_Code_To = Request("Fac_Code_To")
	Fac_Code_From = Request("Fac_Code_From")
	Target_All = Request("Target_All")
	Mid_Calcu_YN = Request("Mid_Calcu_YN")
	User_Gubun = Request("User_Gubun")
	User_ID = Request("User_ID")
	
	'/**** 중도연말정산 출력시 Emp_No1 = Emp_No2 = Emp_No ****/
	If Emp_No = "" Then
		If Target_All = "On" Then
			Emp_No1 = "0000000000"
			Emp_No2 = "zzzzzzzzzz"
		End If
		Base_Ymd = Request("Base_Ymd")
		Year_Len = "N"
	Else
		Emp_No1 = Emp_No
		Emp_No2 = Emp_No
		Base_Ymd = Request("Print_Date")
		Year_Len = "Y"
	End IF
	
	Up_Dir_Gif = "D:\My_App\asp1\image\Com_Sign\"&Com_Code&".gif"
	Up_Dir_Jpg = "D:\My_App\asp1\image\Com_Sign\"&Com_Code&".jpg"

	Set Fso = CreateObject("Scripting.FileSystemObject")

	If (Fso.FileExists(Up_Dir_Gif)) Then
		Jik_In = "" & HelloURLasp & "/image/Com_Sign/" & Com_Code & ".gif"
	ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
		Jik_In = "" & HelloURLasp & "/image/Com_Sign/" & Com_Code & ".jpg"
	Else
		Jik_In = "" & HelloURLasp & "/image/blank.gif"
	End If
	   	
	Set Fso = Nothing
'	RESPONSE.WRITE Jik_In
'	RESPONSE.END 
	'/**** 서식구분 ****/
	If Request("Rcpt_Gubun") = "A001" Then
		Rcpt_Gubun = "( 발행자 보고용 )" 
	ElseIf Request("Rcpt_Gubun") = "A002" Then
		Rcpt_Gubun = "( 소득자 보관용 )"
	ElseIf Request("Rcpt_Gubun") = "A003" Then
		Rcpt_Gubun = "( 발행자 보관용 )"
	End IF 
	
	'*****************************************************************메인쿼리 시작 ***************************************************************
	sDEF = ""
	sDEF = sDEF & " EXEC P_YEAR_0001_2005 "
	sDEF = sDEF & "						 '" & COM_CODE		&"'"
	sDEF = sDEF & "						,'" & EMP_NO1		&"'"
	sDEF = sDEF & "						,'" & EMP_NO2		&"'"
	sDEF = sDEF & "						,'" & FAC_CODE_FROM	&"'"
	sDEF = sDEF & "						,'" & FAC_CODE_TO	&"'"
	sDEF = sDEF & "						,'" & BASE_YEAR		&"'"
	sDEF = sDEF & "						,'" & YEAR_LEN		&"'"
	sDEF = sDEF & "						,'" & JIK_IN		&"'"
	sDEF = sDEF & "						,'" & BASE_YMD		&"'"
	sDEF = sDEF & "						,'" & Request("Rcpt_Gubun") &"'"	

%>
	
	


<!--#include file="../../../Mnu09/XML.asp"-->
<!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
