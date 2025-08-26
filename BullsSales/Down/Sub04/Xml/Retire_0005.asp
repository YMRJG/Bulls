<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim	iLen,				i,					formulaName,		DataBase,			Tables
Dim	Table1,				ReportName,			Path,				Emp_No,				Base_Year
Dim	CRSubreports,		DataBaseB,			Base_Yymm
Dim	Tableb,				Tablesb,			Target_All
Dim	Fac_Code_From,		Fac_Code_To,		Print_Date

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Target_All = Request("Target_All")

Emp_No = Request("Emp_No")
Base_Yymm = Request("Base_Yymm")
Base_Year = Left(Request("Base_Yymm"),4)
Print_Date = Request("Print_Date")

If Print_Date = "" Then
	Print_Date = Left(Now(),10)
End If

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			B.K_Name,"
sDef = sDef & "			B.Jumin_No1 + '-' +  B.Jumin_No2 as Jumin_No,"
sDef = sDef & "			C.Com_Name,"
sDef = sDef & "			C.Boss_Name,"
sDef = sDef & "			C.Regi_No,"
sDef = sDef & "		   '" & Print_Date & "' As Print_Date,"
sDef = sDef & "		   '" & Base_Year & "' As Base_Year,"
sDef = sDef & "			(Case When A.Me_Dedu > 0 Then 1 Else 0 End) + (Case When A.Me_Dedu > 0 Then 1 Else 0 End) + A.Family_Cnt as Dedu_Count"
sDef = sDef & " From "
sDef = sDef & "			TB5005 A "
sDef = sDef & "			Left Outer Join TB1001 B "
sDef = sDef & "    	On  A.Com_Code = B.Com_Code "
sDef = sDef & "	 	And A.Emp_No = B.Emp_No "
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7001 C "
sDef = sDef & "		On  A.Com_Code = C.Com_code "
sDef = sDef & " Where "
sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "		and A.Base_Yymm = '" & Base_Yymm & "'"
sDef = sDef & "		and A.Emp_No = '"& Emp_No &"'"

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


If Not(Rs.EOF or Rs.BOF) Then
	K_Name = Rs("K_Name")
	Jumin_No = Rs("Jumin_No")
	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Regi_No = Rs("Regi_No")
	Print_Date = Rs("Print_Date")
	Base_Year = Rs("Base_Year")
	Dedu_Count = Rs("Dedu_Count")
Else
	K_Name = ""
	Jumin_No = ""
	Com_Name = ""
	Boss_Name = ""
	Regi_No = ""
	Print_Date = ""
	Base_Year = ""
	Dedu_Count = ""
End If

Set Rs = Nothing

'서브리포트 #1
sDef = ""
sDef = sDef & " Select"
sDef = sDef & "			A.Base_Yymm,"
sDef = sDef & "			IsNull(B.Jiguk_Yymm,'z'),"
sDef = sDef & "			IsNull(B.Emp_No,''),"
sDef = sDef & "			IsNull(B.Pay,0),"
sDef = sDef & "			IsNull(B.Bonus,0),"
sDef = sDef & "			IsNull(B.Allow_Bonus,0),"
sDef = sDef & "			IsNull(B.Total_Amt,0)"
sDef = sDef & " From"
sDef = sDef & "			ASP_Common.dbo.TB7090 A"
sDef = sDef & "			Left Outer Join"
sDef = sDef & "			("
sDef = sDef & " 		Select"
sDef = sDef & "         		A.Jiguk_Yymm,"
sDef = sDef & "         		A.Emp_No,"
sDef = sDef & "         		Sum(Case When A.Seq_No In ('A001','A003') Then A.Jiguk_Total - IsNull(A.No_Pay_Amt,0) Else 0 End)        as Pay,"
sDef = sDef & "         		Sum(Case When A.Seq_No Not In ('A001','A003') Then A.Jiguk_Total - IsNull(A.No_Pay_Amt,0) Else 0 End) + "
sDef = sDef & "         		Sum(Case When B.Tax_Gubun = 'Bonus' Then B.Tax_Amt Else 0 End)              	as Bonus,"
sDef = sDef & "         		Sum(Case When B.Tax_Gubun = 'Allow_Bonus' Then B.Tax_Amt Else 0 End)        	as Allow_Bonus,"
sDef = sDef & "         		Sum(Case When A.Seq_No In ('A001','A003') Then A.Jiguk_Total - IsNull(A.No_Pay_Amt,0) Else 0 End) +"
sDef = sDef & "         		Sum(Case When B.Tax_Gubun = 'Bonus' Then B.Tax_Amt Else 0 End) +"
sDef = sDef & "         		Sum(Case When B.Tax_Gubun = 'Allow_Bonus' Then B.Tax_Amt Else 0 End) +"
sDef = sDef & "         		Sum(Case When A.Seq_No Not In ('A001','A003') Then A.Jiguk_Total Else 0 End)    as Total_Amt"
sDef = sDef & " 		From"
sDef = sDef & "         		TB2102 A"
sDef = sDef & "         		Left Outer Join"
sDef = sDef & "         		("
sDef = sDef & "         		Select"
sDef = sDef & "                			A.Com_Code,"
sDef = sDef & "                 		A.Emp_No,"
sDef = sDef & "                 		A.Tax_Gubun,"
sDef = sDef & "                 		A.Tax_Yymm,"
sDef = sDef & "                 		A.Seq_No,"
sDef = sDef & "                 		IsNull(Sum(A.Tax_Amt),0) as Tax_Amt "
sDef = sDef & "         		From"
sDef = sDef & "                 		("
sDef = sDef & "                 		Select"
sDef = sDef & "                         		Com_Code,"
sDef = sDef & "                         		Emp_No,"
sDef = sDef & "                         		Case When Tax_Gubun = 'B001' Then 'Allow_Bonus' Else 'Bonus' End as Tax_Gubun,"
sDef = sDef & "                         		Tax_Yymm,"
sDef = sDef & "                         		Seq_No,"
sDef = sDef & "                         		Tax_Amt"
sDef = sDef & "                 		From"
sDef = sDef & "                         		TB2031"
sDef = sDef & "                 		Where"
sDef = sDef & "                         		Com_Code = '" & Com_Code & "'"
sDef = sDef & "                     		and Tax_Yymm Like '" & Base_Year & "%'"
sDef = sDef & "                     		and Emp_No = '" & Emp_No & "'"
sDef = sDef & "                 		) A"
sDef = sDef & "         		Group By"
sDef = sDef & "                 		A.Com_Code,"
sDef = sDef & "                 		A.Emp_No,"
sDef = sDef & "                 		A.Tax_Gubun,"
sDef = sDef & "                 		A.Tax_Yymm,"
sDef = sDef & "                 		A.Seq_No"
sDef = sDef & "         		) B"
sDef = sDef & "     		On  A.Com_Code = B.Com_Code"
sDef = sDef & "     		and A.Emp_No = B.Emp_No"
sDef = sDef & "     		and A.Jiguk_Yymm = B.Tax_Yymm"
sDef = sDef & "     		and A.Seq_No = B.Seq_No"
sDef = sDef & " 		Where"
sDef = sDef & "         		A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "     		and A.Jiguk_Yymm Like '" & Base_Year & "%'"
sDef = sDef & "     		and A.Emp_No = '" & Emp_No & "'"
sDef = sDef & " 		Group By"
sDef = sDef & "         		A.Jiguk_Yymm,"
sDef = sDef & "         		A.Emp_No"
sDef = sDef & "			) B"
sDef = sDef & "		On	Right(A.Base_Yymm,2) = Right(B.Jiguk_Yymm,2)"
sDef = sDef & "	Order By"
sDef = sDef & "			A.Base_Yymm"

Set Rs = Server.CreateObject("ADODB.Recordset")

Rs.Open sDef,Dbcon,1

jiguk_Cnt = Rs.RecordCount


'서브리포트 #2
sDef = ""
sDef = sDef & "	Select"
sDef = sDef & "			A.Base_Yymm,"
sDef = sDef & "			IsNull(B.Jiguk_Yymm,'z'),"
sDef = sDef & "			IsNull(B.Emp_No,''),"
sDef = sDef & "			IsNull(B.Ngt_Wrk_TF_Amt,0),"
sDef = sDef & "			IsNull(B.Etc_TF_Amt,0)"
sDef = sDef & " From"
sDef = sDef & "			ASP_Common.dbo.TB7090 A"
sDef = sDef & "			Left Outer Join"
sDef = sDef & "			("
sDef = sDef & "			Select"
sDef = sDef & "         		A.Jiguk_Yymm,"
sDef = sDef & "         		A.Emp_No,"
sDef = sDef & "         		IsNull(Sum(Ngt_Wrk_TF_Amt),0)   	as Ngt_Wrk_TF_Amt,"
sDef = sDef & "         		IsNull(Sum(Etc_TF_Amt),0)           as Etc_TF_Amt"
sDef = sDef & " 		From"
sDef = sDef & "         		TB2102 A"
sDef = sDef & " 		Where"
sDef = sDef & "         		A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "     		and A.Jiguk_Yymm Like '" & Base_Year & "%'"
sDef = sDef & "     		and A.Emp_No = '" & Emp_No & "'"
sDef = sDef & " 		Group By"
sDef = sDef & "         		A.Jiguk_Yymm,"
sDef = sDef & "         		A.Emp_No"
sDef = sDef & "			) B"
sDef = sDef & "		On	Right(A.Base_Yymm,2) = Right(B.Jiguk_Yymm,2)"
sDef = sDef & "	Order By"
sDef = sDef & "			A.Base_Yymm"

Set Rs1 = Server.CreateObject("ADODB.Recordset")

Rs1.Open sDef,Dbcon,1

NDadu_Cnt = Rs1.RecordCount


'서브리포트 #3
sDef = ""
sDef = sDef & "	Select"
sDef = sDef & "			A.Base_Yymm,"
sDef = sDef & "			IsNull(B.Jiguk_Yymm,'z'),"
sDef = sDef & "			IsNull(B.Emp_No,''),"
sDef = sDef & "			IsNull(B.Dedu_Amt1,0),"
sDef = sDef & "			IsNull(B.Dedu_Amt2,0)"
sDef = sDef & " From"
sDef = sDef & "			ASP_Common.dbo.TB7090 A"
sDef = sDef & "			Left Outer Join"
sDef = sDef & "			("
sDef = sDef & "			Select"
sDef = sDef & "         		A.Jiguk_Yymm,"
sDef = sDef & "         		A.Emp_No,"
sDef = sDef & "         		IsNull(Sum(Dedu_Amt1),0)   		as Dedu_Amt1,"
sDef = sDef & "         		IsNull(Sum(Dedu_Amt2),0)        as Dedu_Amt2"
sDef = sDef & " 		From"
sDef = sDef & "         		TB2102 A"
sDef = sDef & " 		Where"
sDef = sDef & "         		A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "     		and A.Jiguk_Yymm Like '" & Base_Year & "%'"
sDef = sDef & "     		and A.Emp_No = '" & Emp_No & "'"
sDef = sDef & " 		Group By"
sDef = sDef & "         		A.Jiguk_Yymm,"
sDef = sDef & "         		A.Emp_No"
sDef = sDef & "			) B"
sDef = sDef & "		On	Right(A.Base_Yymm,2) = Right(B.Jiguk_Yymm,2)"
sDef = sDef & "	Order By"
sDef = sDef & "			A.Base_Yymm"

Set Rs2 = Server.CreateObject("ADODB.Recordset")

Rs2.Open sDef,Dbcon,1

NDadu_Cnt = Rs2.RecordCount

%>
<root>
	<Emp_List id="<%=Emp_No%>">
		<Emp_No><%=Emp_No%></Emp_No>
		<K_Name><%=K_Name%></K_Name>
		<Jumin_No><%=Jumin_No%></Jumin_No>
		<Com_Name><%=Com_Name%></Com_Name>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Regi_No><%=Regi_No%></Regi_No>
		<Print_Date><%=Print_Date%></Print_Date>
		<Base_Year><%=Base_Year%></Base_Year>
		<Dedu_Count><%=Dedu_Count%></Dedu_Count>
		<jiguk id="<%=Emp_No%>">
		<%
			While Not (Rs.Bof or Rs.Eof) 
		%>
			<jiguk_Sub1>
				<JBase_Yymm><%=Rs("Base_Yymm")%></JBase_Yymm>
				<Jiguk_Yymm><%=Rs("Jiguk_Yymm")%></Jiguk_Yymm>
				<Emp_No><%=Rs("Emp_No")%></Emp_No>
				<Pay><%=Rs("Pay")%></Pay>
				<Bonus><%=Rs("Bonus")%></Bonus>
				<Allow_Bonus><%=Rs("Allow_Bonus")%></Allow_Bonus>
				<Total_Amt><%=Rs("Total_Amt")%></Total_Amt>
			</jiguk_Sub1>
		<%
				Rs.movenext
			Wend
			Set Rs = Nothing
			For i=1 To 12-jiguk_Cnt 
		%>
			<jiguk_Sub1>
				<JBase_Yymm></JBase_Yymm>
				<Jiguk_Yymm></Jiguk_Yymm>
				<Emp_No></Emp_No>
				<Pay></Pay>
				<Bonus></Bonus>
				<Allow_Bonus></Allow_Bonus>
				<Total_Amt></Total_Amt>
			</jiguk_Sub1>
		<%
			Next
		%>
		</jiguk>
		<NDadu id="<%=Emp_No%>">
		<%
			While Not (Rs1.Bof or Rs1.Eof) 
		%>
			<NDadu_Sub1>
				<NBase_Yymm><%=Rs1("Base_Yymm")%></NBase_Yymm>
				<NJiguk_Yymm><%=Rs1("Jiguk_Yymm")%></NJiguk_Yymm>
				<NEmp_No><%=Rs1("Emp_No")%></NEmp_No>
				<Ngt_Wrk_TF_Amt><%=Rs1("Ngt_Wrk_TF_Amt")%></Ngt_Wrk_TF_Amt>
				<Etc_TF_Amt><%=Rs1("Etc_TF_Amt")%></Etc_TF_Amt>
			</NDadu_Sub1>
		<%
				Rs1.movenext
			Wend
			Set Rs1 = Nothing
			For i=1 To 12-NDadu_Cnt
		%>
			<NDadu_Sub1>
				<NBase_Yymm></NBase_Yymm>
				<NJiguk_Yymm></NJiguk_Yymm>
				<NEmp_No></NEmp_No>
				<Ngt_Wrk_TF_Amt></Ngt_Wrk_TF_Amt>
				<Etc_TF_Amt></Etc_TF_Amt>
			</NDadu_Sub1>
		<%
			Next
		%>
		</NDadu>
		<Collect id="<%=Emp_No%>">
		<%
			While Not (Rs2.Bof or Rs2.Eof)
		%>
			<Collect_Sub1>
				<CBase_Yymm><%=Rs2("Base_Yymm")%></CBase_Yymm>
				<CJiguk_Yymm><%=Rs2("Jiguk_Yymm")%></CJiguk_Yymm>
				<CEmp_No><%=Rs2("Emp_No")%></CEmp_No>
				<Dedu_Amt1><%=Rs2("Dedu_Amt1")%></Dedu_Amt1>
				<Dedu_Amt2><%=Rs2("Dedu_Amt2")%></Dedu_Amt2>
			</Collect_Sub1>
		<%
				Rs2.movenext
			Wend
			Set Rs2 = Nothing
			For i=1 To 12-Collect
		%>
			<Collect_Sub1>
				<CBase_Yymm></CBase_Yymm>
				<CJiguk_Yymm></CJiguk_Yymm>
				<CEmp_No></CEmp_No>
				<Dedu_Amt1></Dedu_Amt1>
				<Dedu_Amt2></Dedu_Amt2>
			</Collect_Sub1>
		<%
			Next
		%>	
		</Collect>
	</Emp_List>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
