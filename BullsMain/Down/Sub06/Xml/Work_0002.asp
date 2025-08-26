<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Base_Yymm = MyRequest(Request("Base_Yymm"),"x")
Dept_S2 = MyRequest(Request("Dept_S2"),"x")
Dept_E2 = MyRequest(Request("Dept_E2"),"x")
'Com_Code = "A101"

sDef = ""
sDef = sDef & " Select"
sDef = sDef & " 		A.Base_Yymm,"
sDef = sDef & " 		A.Emp_No,"
sDef = sDef & " 		B.K_Name,"
sDef = sDef & " 		B.Dept_Code,"
sDef = sDef & " 		C.Dept_Name,"
sDef = sDef & " 		A.Normal_Work,"
sDef = sDef & " 		A.Rest_Day,"
sDef = sDef & " 		A.Week_Time,"
sDef = sDef & " 		A.Absence,"
sDef = sDef & " 		A.Late,"
sDef = sDef & " 		A.Leave_Early,"
sDef = sDef & " 		A.Exten_Time,"
sDef = sDef & " 		A.Midngt_Time,"
sDef = sDef & " 		A.Holi_Time,"
sDef = sDef & " 		A.Holi_Exten,"
sDef = sDef & " 		A.Month_Holi,"
sDef = sDef & " 		A.Year_Holi,"
sDef = sDef & " 		A.Mense,"
sDef = sDef & " 		A.Jiguk_Year_Holi,"
sDef = sDef & " 		A.Jiguk_Month_Holi,"
sDef = sDef & " 		A.Etc,"
sDef = sDef & " 		A.Paid_Holiday,"
sDef = sDef & " 		A.Paid_Layoff,"
sDef = sDef & " 		A.UnPaid_Holiday,"
sDef = sDef & " 		A.UnPaid_Layoff"
sDef = sDef & "	From"
sDef = sDef & "			TB4010 A"
sDef = sDef & "			Left Outer Join TB1001 B"
sDef = sDef & "		On	A.Com_Code = B.Com_Code"
sDef = sDef & "		and	A.Emp_No = B.Emp_No"
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7003 C"
sDef = sDef & "		On	B.Com_Code = C.Com_Code"
sDef = sDef & "		and	B.Dept_Code = C.Dept_Code"
sDef = sDef & " Where"
sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "		and	A.Base_Yymm = '" & Base_Yymm & "'"
If Dept_S2 <> "" and Dept_E2 <> "" Then
	sDef = sDef & "	and	B.Dept_Code Between '" & Dept_S2 & "' and '" & Dept_E2 & "'"
End If
sDef = sDef & "	Order By"
sDef = sDef & "			B.Dept_Code"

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

%>
<root>
	<Base_Yymm><%=Base_Yymm%></Base_Yymm>
<%
	If Not(Rs.EOF or Rs.BOF) Then
		While Not Rs.EOF
%>
	<Work_Data>
		<Emp_No><%=Rs("Emp_No")%></Emp_No>
		<K_Name><%=Rs("K_Name")%></K_Name>
		<Dept_Code><%=Rs("Dept_Code")%></Dept_Code>
		<Dept_Name><%="<![CDATA[" & Rs("Dept_Name")& "]]>"%></Dept_Name>
		<Normal_Work><%=Rs("Normal_Work")%></Normal_Work>
		<Rest_Day><%=Rs("Rest_Day")%></Rest_Day>
		<Week_Time><%=Rs("Week_Time")%></Week_Time>
		<Absence><%=Rs("Absence")%></Absence>
		<Late><%=Rs("Late")%></Late>
		<Leave_Early><%=Rs("Leave_Early")%></Leave_Early>
		<Exten_Time><%=Rs("Exten_Time")%></Exten_Time>
		<Midngt_Time><%=Rs("Midngt_Time")%></Midngt_Time>
		<Holi_Time><%=Rs("Holi_Time")%></Holi_Time>
		<Holi_Exten><%=Rs("Holi_Exten")%></Holi_Exten>
		<Month_Holi><%=Rs("Month_Holi")%></Month_Holi>
		<Year_Holi><%=Rs("Year_Holi")%></Year_Holi>
		<Mense><%=Rs("Mense")%></Mense>
		<Jiguk_Year_Holi><%=Rs("Jiguk_Year_Holi")%></Jiguk_Year_Holi>
		<Jiguk_Month_Holi><%=Rs("Jiguk_Month_Holi")%></Jiguk_Month_Holi>
		<Etc><%=Rs("Etc")%></Etc>
		<Paid_Holiday><%=Rs("Paid_Holiday")%></Paid_Holiday>
		<Paid_Layoff><%=Rs("Paid_Layoff")%></Paid_Layoff>
		<UnPaid_Holiday><%=Rs("UnPaid_Holiday")%></UnPaid_Holiday>
		<UnPaid_Layoff><%=Rs("UnPaid_Layoff")%></UnPaid_Layoff>
	</Work_Data>
<%
		Rs.MoveNext
		Wend
	Else
%>
	<Work_Data>
		<Emp_No> </Emp_No>
		<K_Name> </K_Name>
		<Dept_Code> </Dept_Code>
		<Dept_Name> </Dept_Name>
		<Normal_Work>0</Normal_Work>
		<Rest_Day>0</Rest_Day>
		<Week_Time>0</Week_Time>
		<Absence>0</Absence>
		<Late>0</Late>
		<Leave_Early>0</Leave_Early>
		<Exten_Time>0</Exten_Time>
		<Midngt_Time>0</Midngt_Time>
		<Holi_Time>0</Holi_Time>
		<Holi_Exten>0</Holi_Exten>
		<Month_Holi>0</Month_Holi>
		<Year_Holi>0</Year_Holi>
		<Mense>0</Mense>
		<Jiguk_Year_Holi>0</Jiguk_Year_Holi>
		<Jiguk_Month_Holi>0</Jiguk_Month_Holi>
		<Etc>0</Etc>
		<Paid_Holiday>0</Paid_Holiday>
		<Paid_Layoff>0</Paid_Layoff>
		<UnPaid_Holiday>0</UnPaid_Holiday>
		<UnPaid_Layoff>0</UnPaid_Layoff>
	</Work_Data>
<%
	End If
%></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
