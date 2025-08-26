<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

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
sDEF = sDEF & " EXEC P_YEAR_0001 "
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

Set Rs = Dbcon.Execute(sDEF)

Rs.Save Doc, 1 'adPersistXML
'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf

%>
<root>
<Rcpt_Gubun><%=Rcpt_Gubun%></Rcpt_Gubun>
<%
If Not (Rs.EOF and Rs.BOF ) Then
	While Not Rs.EOF
	%>
		<%=Rs(0)%>
<%		Rs.MoveNext
	wEnd
End If	

Set Rs = Nothing
%>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
