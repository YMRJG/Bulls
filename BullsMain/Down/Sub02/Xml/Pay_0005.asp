<%
''Option Explicit
%>
<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim Jiguk_YYmm		,Seq_No				,Fac_Code_From			,Fac_Code_To			,Jiguk_Date_Type
Dim Bank_Gubun		,Com_Name			,i						,ReportName				,Path				
Dim iLen			,FormulaName		,DataBase				,Tables					,Table1
Dim Rs				,sDef				,Com_Code				,User_ID				,User_Gubun

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Jiguk_Yymm = Request("Jiguk_Yymm")
Seq_No = Request("Seq_No")
Fac_Code_From = Request("Fac_Code_From")
Fac_Code_To = Request("Fac_Code_To")
Jiguk_Date_Type = Request("Jiguk_Date_Type")

'If Com_Code = "A047" Then
'Response.Write Jiguk_Yymm
'Response.Write Seq_No
'Response.Write Fac_Code_From
'Response.Write Fac_Code_To
'Response.Write Jiguk_Date_Type
'Response.End
'End If

'com_code="a101"
'jiguk_yymm="2004-10"
'seq_no="a001"
'jiguk_date_type=""
'fac_code_from="0"
'fac_code_to="z"

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			Com_Name "
sDef = sDef & " From "
sDef = sDef & " 			ASP_Common.dbo.TB7001 "
sDef = sDef & " Where "
sDef = sDef & "				Com_Code = '" & Com_Code & "' "

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF or Rs.BOF) Then
	Com_Name = Rs("Com_Name")
End If

Set Rs = Nothing

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & " 		 Case When G.Jiguk_Name is Null Then H.Small_Name + '이체명세서' Else G.Jiguk_Name + '이체명세서' End as Title "
	sDef = sDef & "			,A.Jiguk_Yymm		as Jiguk_Yymm "
	sDef = sDef & "			,A.Emp_No			as Emp_No "
	sDef = sDef & "			,C.K_Name			as K_Name "
	sDef = sDef & "			,A.Dept_Code		as Dept_Code "
	sDef = sDef & "			,D.Dept_Name		as Dept_Name "
	sDef = sDef & "			,A.Remain_Amt	as Actual_Amt"
	sDef = sDef & "			,F.Small_Name	as Bank_Name "
	sDef = sDef & "			,E.Bank_No1		as Bank_No1 "
	sDef = sDef & "			,A.Fac_Code		as Fac_Code "
	sDef = sDef & "			,A.Fac_Name		as Fac_Name " 

	sDef = sDef & " From "
	sDef = sDef & "			TB2101 A "

'	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7012 B "
'	sDef = sDef & "		On 	A.Com_Code = B.Com_Code "
'	sDef = sDef & "		And A.Seq_No = B.Seq_No "
'	sDef = sDef & "		And A.Jiguk_Yymm = B.Jiguk_Yymm "
'	sDef = sDef & " 	And	B.Bank_Check2 = 'Y'"	

	sDef = sDef & "			Left Outer Join TB1001 C "
	sDef = sDef & "		On 	A.Com_Code = C.Com_Code "
	sDef = sDef & "		And	A.Emp_No = C.Emp_No "

	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7003 D "
	sDef = sDef & "		On 	A.Com_Code = D.Com_Code "
	sDef = sDef & "		And A.Dept_Code = D.Dept_Code "

	sDef = sDef & "			Left Outer Join TB2001 E "
	sDef = sDef & "		On 	A.Com_Code = E.Com_Code "
	sDef = sDef & "		And A.Emp_No = E.Emp_No "

	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7030 F "
	sDef = sDef & " 	On 	E.Bank_Code1 = F.Small_Code "
	sDef = sDef & "		And F.Large_Code = 'Bank_Code' "
	sDef = sDef & "		And F.Com_Code = 'Pubc'"
		
	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7034 G "
	sDef = sDef & "		On	A.Com_Code = G.Com_Code "
	sDef = sDef & "		And A.Seq_No = G.Seq_No "
	sDef = sDef & "		And A.Jiguk_Yymm = G.Jiguk_Yymm "

	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7030 H "
	sDef = sDef & "		On	A.Seq_No = H.Small_Code "
	sDef = sDef & "		And	H.Large_Code = 'Seq_No'"		
	sDef = sDef & "		And H.Com_Code = 'Pubc'"
		
	sDef = sDef & "	Where "
	sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
	sDef = sDef & "		And A.Jiguk_Yymm = '" & Jiguk_Yymm & "' "
	sDef = sDef & "		And A.Seq_No = '" & Seq_No & "'"

	If Not (Fac_Code_From = "" and Fac_Code_To = "") Then
		sDef = sDef & " And A.Fac_Code Between '"& Fac_Code_From &"' and '"& Fac_Code_To &"'"
	End If

	If Jiguk_Date_Type <> "" Then
		sDef = sDef & " 	And A.Jiguk_Date_Type = '" & Jiguk_Date_Type & "'"
	End If	

	sDef = sDef & " Group By "
	sDef = sDef & "			G.Jiguk_Name,	 H.Small_Name,	 A.Jiguk_Yymm,	 A.Fac_Code, 	A.Fac_Name, 	E.Bank_Code1,	A.Emp_No, 	C.K_Name,"
	
	sDef = sDef & "		D.Dept_Name, 	G.Jiguk_Name, 	H.Small_Name, 	A.Dept_Code, 	F.Small_Name, 	E.Bank_No1, 	A.Remain_Amt "


	'If Com_code = "A104" Then
	'Response.write sDef
	'Response.End
	'End If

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

If Not (Rs.Eof or Rs.Bof) Then
	Title = Rs("Title")
	Jiguk_Ym = Rs("Jiguk_Yymm")
End If

%>

<root>
	<PayBank>
		<Jiguk_Yymm><%=Jiguk_Ym%></Jiguk_Yymm>
		<Title><%=Title%></Title>
		<Com_Name><%=Com_Name%></Com_Name>
		<% If Not (Rs.Eof or Rs.Bof) Then
			While Not (Rs.Bof or Rs.Eof) 
		%>
		<employee>
			<Emp_No><%=Rs("Emp_No")%></Emp_No>
			<K_Name><%=Rs("K_Name")%></K_Name>
			<Dept_Name><%="<![CDATA[" & Rs("Dept_Name") & "]]>"%></Dept_Name>
			<Bank_Name><%=Rs("Bank_Name")%></Bank_Name>
			<Bank_No1><%=Rs("Bank_No1")%></Bank_No1>
			<Actual_Amt><%=Rs("Actual_Amt")%></Actual_Amt>
			<Fac_Name><%=Rs("Fac_Name")%></Fac_Name>
		</employee>
		<% 
			  Rs.MoveNext
			  Wend 
			Else
		%>
		<employee>
			<Emp_No></Emp_No>
			<K_Name></K_Name>
			<Dept_Name></Dept_Name>
			<Bank_Name></Bank_Name>
			<Bank_No1></Bank_No1>
			<Actual_Amt></Actual_Amt>
			<Fac_Name></Fac_Name>
		</employee>
		<% End If %>
	</PayBank>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
