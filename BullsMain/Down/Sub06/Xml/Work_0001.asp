<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Base_Date = MyRequest(Request("Base_Date"),"Date")
Dept_S1 = MyRequest(Request("Dept_S1"),"x")
Dept_E1 = MyRequest(Request("Dept_E1"),"x")
'Com_Code = "A101"

sDef = ""
sDef = sDef & " Select"
sDef = sDef & " 		A.Base_Date,"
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
sDef = sDef & " 		A.Etc"
sDef = sDef & "	From"
sDef = sDef & "			TB4001 A"
sDef = sDef & "			Left Outer Join TB1001 B"
sDef = sDef & "		On	A.Com_Code = B.Com_Code"
sDef = sDef & "		and	A.Emp_No = B.Emp_No"
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7003 C"
sDef = sDef & "		On	B.Com_Code = C.Com_Code"
sDef = sDef & "		and	B.Dept_Code = C.Dept_Code"
sDef = sDef & " Where"
sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "		and	A.Base_Date = '" & Base_Date & "'"
If Dept_S1 <> "" and Dept_E1 <> "" Then
	sDef = sDef & "	and	B.Dept_Code Between '" & Dept_S1 & "' and '" & Dept_E1 & "'"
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
	<Base_Date><%=Base_Date%></Base_Date>
<%
	If Not(Rs.EOF or Rs.BOF) Then
		While Not Rs.EOF
%>
	<Work_Data>
		<Emp_No><%=Rs("Emp_No")%></Emp_No>
		<K_Name><%=Rs("K_Name")%></K_Name>
		<Dept_Code><%=Rs("Dept_Code")%></Dept_Code>
		<Dept_Name><%=Rs("Dept_Name")%></Dept_Name>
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
		<Etc><%=Rs("Etc")%></Etc>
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
		<Etc>0</Etc>
	</Work_Data>
<%
	End If
%></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
