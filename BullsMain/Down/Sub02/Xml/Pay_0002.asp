<%
'Option Explicit
%>
<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim ReportName,			Path,				iLen,				FormulaName,		DataBase
Dim Tables,			Table1,				Com_Name,			Seq_No,			Jiguk_Yymm
Dim Addr,			j,				i

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Jiguk_Yymm = Request("Jiguk_Yymm")
Seq_No = Request("Seq_No")

If Seq_No = "" Then
	Seq_No = "A001"
End If

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				Com_Name							as Com_Name"
sDef = sDef & " From "
sDef = sDef & "				ASP_Common.dbo.TB7001"
sDef = sDef & " Where "
sDef = sDef & "				Com_Code = '" & Com_Code & "'"

Set Rs = Dbcon.Execute(sDef)
	Com_Name = Rs("Com_Name")
Set Rs = Nothing

sDef = ""
sDef = sDef & " Select"
sDef = sDef & "			B.Emp_No,"
sDef = sDef & "			B.K_Name,"
sDef = sDef & "			B.Jumin_No1 + '-' + B.Jumin_No2		as Jumin_No,"
sDef = sDef & "			B.Address,"
sDef = sDef & "			C.Normal_Work,"
sDef = sDef & "			A.Jiguk_Total / C.Normal_Work 		as Base_Amt,"
sDef = sDef & "			A.Jiguk_Total,"
sDef = sDef & "			A.Dedu_Amt1,"
sDef = sDef & "			A.Dedu_Amt2,"
sDef = sDef & "			A.Remain_Amt"
sDef = sDef & " From"
sDef = sDef & "			TB2101 A"
sDef = sDef & "			Left Outer Join TB1001 B"
sDef = sDef & "		On	A.Com_Code = B.Com_Code"
sDef = sDef & "		and	A.Emp_No = B.Emp_No"
sDef = sDef & "			Left Outer Join TB4010 C"
sDef = sDef & "		On	A.Com_Code = C.Com_Code"
sDef = sDef & "		and	A.Emp_No = C.Emp_No"
sDef = sDef & "		and	A.Jiguk_Yymm = C.Base_Yymm"
sDef = sDef & "			Left Outer Join TB2001 D"
sDef = sDef & "		On	A.Com_Code = D.Com_Code"
sDef = sDef & "		and	A.Emp_No = D.Emp_No"
sDef = sDef & "	Where"
sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "		and	A.Jiguk_Yymm = '" & Jiguk_Yymm & "'"
sDef = sDef & "		and	A.Seq_No = '" & Seq_No & "'"
sDef = sDef & "		and	A.Jik_We = 'A999'"
sDef = sDef & "		and	D.Pay_Code = 'A022'"
sDef = sDef & "		and	Normal_Work > 0"

Set Rs = Dbcon.Execute(sDef)

Rs.Save Doc, 1 'adPersistXML
'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf

'===================================================
' 응답을 위한 DOMDoc으로부터 XML 전송
'===================================================
'Response.Write Doc.xml	
i=1
%>

<root>
	<일용노무비지급명세서>
		<상호><%=Com_Name%></상호>
		<날짜><%=Left(Now,10)%></날짜>
		<% If Not (Rs.Eof or Rs.Bof) Then
			While Not (Rs.Bof or Rs.Eof) 
		%>
		<사원>
			<번호><%=i%></번호>
			<사번><%=Rs("Emp_No")%></사번>
			<성명><%=Rs("K_Name")%></성명>
			<주민등록번호><%=Rs("Jumin_No")%></주민등록번호>
			<주소><%=Rs("Address")%></주소>
			<근무일수><%=Rs("Normal_Work")%></근무일수>
			<노무비단가><%=Rs("Base_Amt")%></노무비단가>
			<노무비총액><%=Rs("Jiguk_Total")%></노무비총액>
			<소득세><%=Rs("Dedu_Amt1")%></소득세>
			<지방소득세><%=Rs("Dedu_Amt2")%></지방소득세>
			<차감지급액><%=Rs("Remain_Amt")%></차감지급액>
		</사원>
		<% 
			  Rs.MoveNext
			  i=i+1
			 Wend 
			Else
		%>
		<사원>
			<번호></번호>
			<사번></사번>
			<성명></성명>
			<주민등록번호></주민등록번호>
			<주소></주소>
			<근무일수></근무일수>
			<노무비단가></노무비단가>
			<노무비총액></노무비총액>
			<소득세></소득세>
			<지방소득세></지방소득세>
			<차감지급액></차감지급액>
		</사원>
		<% End If %>
	</일용노무비지급명세서>
</root>

<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
