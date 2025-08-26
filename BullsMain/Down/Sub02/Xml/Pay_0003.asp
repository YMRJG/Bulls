<%
''Option Explicit
%>
<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim Jiguk_YYmm		,Seq_No				,Fac_Code_From			,Fac_Code_To			,Jiguk_Date_Type
Dim Jikwe_Gubun		,Ar_Type			,Com_Name				,FacCount 				,Print_Gubun
Dim Jiguk_Name_Count,Dedu_Name_Count	,i						,ReportName				,Path
Dim iLen			,FormulaName		,DataBase				,Tables					,Table1	
Dim Rs				,sDef				,Com_Code				,User_ID				,User_Gubun

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Jiguk_Yymm = Request("Jiguk_Yymm")
Seq_No = Request("Seq_No")
Fac_Code_From = Request("Fac_Code_From")
Fac_Code_To = Request("Fac_Code_To")
Jiguk_Date_Type = Request("Jiguk_Date_Type")
Jikwe_Gubun = Request("Jikwe_Gubun")
Ar_Type = Request("Ar_Type")

Print_Gubun = Request("Print_Gubun")

If Print_Gubun = "" Then
	Print_Gubun = "Dept"
End If

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 A.Com_Name 						as Com_Name "
sDef = sDef & " 			,Count(B.Fac_Code)					as FacCount "
sDef = sDef & " From  "
sDef = sDef & " 			ASP_Common.dbo.TB7001 A "

sDef = sDef & " 			Left Outer Join ASP_Common.dbo.TB7002 B "
sDef = sDef & " 		On 	A.Com_Code = B.Com_Code "
sDef = sDef & " Where  "
sDef = sDef & " 			A.Com_Code = '" & Com_Code & "' "
sDef = sDef & " Group by "
sDef = sDef & " 			A.Com_Name "

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF or Rs.BOF) Then
	Com_Name = Rs("Com_Name")
	FacCount = Rs("FacCount")
End If

Set Rs = Nothing

'지급항목 공제항목 명칭 가져오기

sDef = ""
sDef = sDef & " Select"
sDef = sDef & "				Item_Name"
sDef = sDef & " From"
sDef = sDef & "				ASP_Common.dbo.TB7012"
sDef = sDef & " Where"
sDef = sDef & "				Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And Seq_No = '" & Seq_No & "'"
sDef = sDef & "			And Jiguk_Yymm = '" & Jiguk_Yymm & "'"
sDef = sDef & " Order By"
sDef = sDef & "				Item_Seq_No"

Set Rs = Dbcon.Execute(sDef)

Jiguk_Name_Count = 30
	
If Jiguk_Name_Count > 0 Then
	
	ReDim JigukName(Jiguk_Name_Count)
		
	For i = 0 To Jiguk_Name_Count
		If Rs.EOF or Rs.BOF Then
			JigukName(i) = ""
		Else
			JigukName(i) = Rs("Item_Name")
			Rs.MoveNext
		End If
	Next
End If

Set Rs = Nothing

sDef = ""
sDef = sDef & " Select"
sDef = sDef & "				Item_Name"
sDef = sDef & " From"
sDef = sDef & "				ASP_Common.dbo.TB7022"
sDef = sDef & " Where"
sDef = sDef & "				Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And Seq_No = '" & Seq_No & "'"
sDef = sDef & "			And Jiguk_Yymm = '" & Jiguk_Yymm & "'"
sDef = sDef & " Order By"
sDef = sDef & "				Item_Seq_No"

Set Rs = Dbcon.Execute(sDef)

Dedu_Name_Count = 30
	
If Dedu_Name_Count > 0 Then
	ReDim DeduName(Dedu_Name_Count)
		
	For i = 0 To Dedu_Name_Count
		If Rs.EOF or Rs.BOF Then
			DeduName(i) = ""
		Else
			DeduName(i) = Rs("Item_Name")
			Rs.MoveNext
		End If
	Next
End If
	
Set Rs = Nothing		

	If Print_Gubun = "Dept" Then
	
		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & " 				Case When F.Jiguk_Name is Null Then  G.Small_Name + '총괄표' "
		sDef = sDef & " 				     Else F.Jiguk_Name + '총괄표' End as Title "
		sDef = sDef & " 				,A.Dept_Code							,E.Dept_Name "
		sDef = sDef & " 				,Count(A.Emp_No)	as Count	 	,SUM(A.Jiguk_Amt1)	as Jiguk_Amt1 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt2) 	as Jiguk_Amt2 	,SUM(A.Jiguk_Amt3) 	as Jiguk_Amt3 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt4) 	as Jiguk_Amt4 	,SUM(A.Jiguk_Amt5) 	as Jiguk_Amt5 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt6) 	as Jiguk_Amt6 	,SUM(A.Jiguk_Amt7) 	as Jiguk_Amt7 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt8) 	as Jiguk_Amt8 	,SUM(A.Jiguk_Amt9) 	as Jiguk_Amt9 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt10) as Jiguk_Amt10	,SUM(A.Jiguk_Amt11) as Jiguk_Amt11 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt12) as Jiguk_Amt12 	,SUM(A.Jiguk_Amt13) as Jiguk_Amt13 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt14) as Jiguk_Amt14	,SUM(A.Jiguk_Amt15) as Jiguk_Amt15 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt16) as Jiguk_Amt16	,SUM(A.Jiguk_Amt17) as Jiguk_Amt17 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt18) as Jiguk_Amt18	,SUM(A.Jiguk_Amt19) as Jiguk_Amt19 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt20) as Jiguk_Amt20	,SUM(A.Jiguk_Amt21) as Jiguk_Amt21 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt22) as Jiguk_Amt22	,SUM(A.Jiguk_Amt23) as Jiguk_Amt23 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt24) as Jiguk_Amt24	,SUM(A.Jiguk_Amt25) as Jiguk_Amt25 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt26) as Jiguk_Amt26	,SUM(A.Jiguk_Amt27) as Jiguk_Amt27 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt28) as Jiguk_Amt28	,SUM(A.Jiguk_Amt29) as Jiguk_Amt29 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt30) as Jiguk_Amt30 "

		sDef = sDef & "					,SUM(A.Dedu_Amt1) 	as Dedu_Amt1	,SUM(A.Dedu_Amt2) 	as Dedu_Amt2 "
		sDef = sDef & "					,SUM(A.Dedu_Amt3)	as Dedu_Amt3	,SUM(A.Dedu_Amt4) 	as Dedu_Amt4 "
		sDef = sDef & "					,SUM(A.Dedu_Amt5) 	as Dedu_Amt5	,SUM(A.Dedu_Amt6) 	as Dedu_Amt6 "
		sDef = sDef & "					,SUM(A.Dedu_Amt7) 	as Dedu_Amt7	,SUM(A.Dedu_Amt8) 	as Dedu_Amt8 "
		sDef = sDef & "					,SUM(A.Dedu_Amt9) 	as Dedu_Amt9	,SUM(A.Dedu_Amt10) 	as Dedu_Amt10 "
		sDef = sDef & "					,SUM(A.Dedu_Amt11) 	as Dedu_Amt11	,SUM(A.Dedu_Amt12) 	as Dedu_Amt12 "
		sDef = sDef & "					,SUM(A.Dedu_Amt13) 	as Dedu_Amt13	,SUM(A.Dedu_Amt14) 	as Dedu_Amt14 "
		sDef = sDef & "					,SUM(A.Dedu_Amt15) 	as Dedu_Amt15	,SUM(A.Dedu_Amt16) 	as Dedu_Amt16 "
		sDef = sDef & "					,SUM(A.Dedu_Amt17) 	as Dedu_Amt17	,SUM(A.Dedu_Amt18) 	as Dedu_Amt18 "
		sDef = sDef & "					,SUM(A.Dedu_Amt19) 	as Dedu_Amt19	,SUM(A.Dedu_Amt20) 	as Dedu_Amt20 "
		sDef = sDef & "					,SUM(A.Dedu_Amt21) 	as Dedu_Amt21	,SUM(A.Dedu_Amt22) 	as Dedu_Amt22 "
		sDef = sDef & "					,SUM(A.Dedu_Amt23) 	as Dedu_Amt23	,SUM(A.Dedu_Amt24) 	as Dedu_Amt24 "
		sDef = sDef & "					,SUM(A.Dedu_Amt25) 	as Dedu_Amt25	,SUM(A.Dedu_Amt26) 	as Dedu_Amt26 "
		sDef = sDef & "					,SUM(A.Dedu_Amt27) 	as Dedu_Amt27	,SUM(A.Dedu_Amt28) 	as Dedu_Amt28 "
		sDef = sDef & "					,SUM(A.Dedu_Amt29) 	as Dedu_Amt29	,SUM(A.Dedu_Amt30) 	as Dedu_Amt30 "
		sDef = sDef & " 				,SUM(A.Jiguk_Total) as Jiguk_Total	,SUM(A.Dedu_Total) 	as Dedu_Total "
		sDef = sDef & " 				,SUM(A.Remain_Amt) 	as Remain_Amt	,A.Fac_Code "
		sDef = sDef & " 				,A.Fac_Name "
		sDef = sDef & " From "
		sDef = sDef & "					TB2101 A "

		sDef = sDef & " 				Left Outer Join TB1001 B"
		sDef = sDef & " 			On	A.Emp_No = B.Emp_No"
		sDef = sDef & " 			And A.Com_Code = B.Com_Code"

		sDef = sDef & "					Left Outer Join TB2001 D"
		sDef = sDef & "				On 	A.Emp_No = D.Emp_No"
		sDef = sDef & "				And A.Com_Code = D.Com_Code"

		sDef = sDef & "					Left Outer Join ASP_Common.dbo.TB7003 E "
		sDef = sDef & "				On 	A.Com_Code = E.Com_Code "
		sDef = sDef & "				And A.Dept_Code = E.Dept_Code "	
  		
		sDef = sDef & "					Left Outer Join ASP_Common.dbo.TB7034 F"
		sDef = sDef & "				On	A.Com_Code = F.Com_Code"
		sDef = sDef & "				And A.Seq_No = F.Seq_No"
		sDef = sDef & "				And A.Jiguk_Yymm = F.Jiguk_Yymm"

		sDef = sDef & "					Left Outer Join ASP_Common.dbo.TB7030 G"
		sDef = sDef & "				On	A.Seq_No = G.Small_Code"
		sDef = sDef & "				And G.Large_Code = 'Seq_No'"
		sDef = sDef & "				And G.Com_Code = 'Pubc'"

		sDef = sDef & " Where "
		sDef = sDef & " 				A.Jiguk_Yymm = '"& Jiguk_Yymm &"'"
		sDef = sDef & " 			And A.Com_Code = '" & Com_Code & "'"

		If Ar_Type = "A002" Then
			sDef = sDef & " 		And (A.Jik_We <> 'A999' or A.Jik_We is null) "
		ElseIf Ar_Type = "A003" Then
			sDef = sDef & "			And A.Jik_We = 'A999'"
		End If
		
		sDef = sDef & " 			And A.Seq_No = '"& Seq_No &"'"

		If Not (Fac_Code_From = "" and Fac_Code_To = "") Then
			sDef = sDef & " 		And A.Fac_Code Between '"& Fac_Code_From &"' and '"& Fac_Code_To &"'"
		End If
			
		If Jiguk_Date_Type <> "" Then
			sDef = sDef & " 		And A.Jiguk_Date_Type = '" & Jiguk_Date_Type & "'"
		End If	
				
		sDef = sDef & " Group By "
		sDef = sDef & " 			F.Jiguk_Name, 	G.Small_Name,	A.Dept_Code,	E.Dept_Name,	A.Fac_Code,		A.Fac_Name 	"
		
		sDef = sDef & " Order By A.Fac_Code Asc"
	Else
	
		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & " 				Case When F.Jiguk_Name is Null Then  G.Small_Name + '총괄표' "
		sDef = sDef & " 					 Else F.Jiguk_Name + '총괄표' End as Title "
		sDef = sDef & " 				,D.Wonga_Type							,E.Small_Name As Wonga_Name"
		sDef = sDef & " 				,Count(A.Emp_No) as Count				,SUM(A.Jiguk_Amt1) as Jiguk_Amt1 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt2) as Jiguk_Amt2		,SUM(A.Jiguk_Amt3) as Jiguk_Amt3 "
		sDef = sDef & " 				,SUM(A.Jiguk_Amt4) as Jiguk_Amt4 		,SUM(A.Jiguk_Amt5) as Jiguk_Amt5 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt6) as Jiguk_Amt6		,SUM(A.Jiguk_Amt7) as Jiguk_Amt7 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt8) as Jiguk_Amt8 		,SUM(A.Jiguk_Amt9) as Jiguk_Amt9 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt10) as Jiguk_Amt10		,SUM(A.Jiguk_Amt11) as Jiguk_Amt11 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt12) as Jiguk_Amt12		,SUM(A.Jiguk_Amt13) as Jiguk_Amt13 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt14) as Jiguk_Amt14		,SUM(A.Jiguk_Amt15) as Jiguk_Amt15 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt16) as Jiguk_Amt16		,SUM(A.Jiguk_Amt17) as Jiguk_Amt17 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt18) as Jiguk_Amt18		,SUM(A.Jiguk_Amt19) as Jiguk_Amt19 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt20) as Jiguk_Amt20 		,SUM(A.Jiguk_Amt21) as Jiguk_Amt21 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt22) as Jiguk_Amt22		,SUM(A.Jiguk_Amt23) as Jiguk_Amt23 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt24) as Jiguk_Amt24 		,SUM(A.Jiguk_Amt25) as Jiguk_Amt25 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt26) as Jiguk_Amt26		,SUM(A.Jiguk_Amt27) as Jiguk_Amt27 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt28) as Jiguk_Amt28		,SUM(A.Jiguk_Amt29) as Jiguk_Amt29 "
		sDef = sDef & "					,SUM(A.Jiguk_Amt30) as Jiguk_Amt30 "


		sDef = sDef & "					,SUM(A.Dedu_Amt1) as Dedu_Amt1			,SUM(A.Dedu_Amt2) as Dedu_Amt2 "
		sDef = sDef & "					,SUM(A.Dedu_Amt3) as Dedu_Amt3			,SUM(A.Dedu_Amt4) as Dedu_Amt4 "
		sDef = sDef & "					,SUM(A.Dedu_Amt5) as Dedu_Amt5			,SUM(A.Dedu_Amt6) as Dedu_Amt6 "
		sDef = sDef & "					,SUM(A.Dedu_Amt7) as Dedu_Amt7			,SUM(A.Dedu_Amt8) as Dedu_Amt8 "
		sDef = sDef & "					,SUM(A.Dedu_Amt9) as Dedu_Amt9			,SUM(A.Dedu_Amt10) as Dedu_Amt10 "
		sDef = sDef & "					,SUM(A.Dedu_Amt11) as Dedu_Amt11		,SUM(A.Dedu_Amt12) as Dedu_Amt12 "
		sDef = sDef & "					,SUM(A.Dedu_Amt13) as Dedu_Amt13		,SUM(A.Dedu_Amt14) as Dedu_Amt14 "
		sDef = sDef & "					,SUM(A.Dedu_Amt15) as Dedu_Amt15 		,SUM(A.Dedu_Amt16) as Dedu_Amt16 "
		sDef = sDef & "					,SUM(A.Dedu_Amt17) as Dedu_Amt17		,SUM(A.Dedu_Amt18) as Dedu_Amt18 "
		sDef = sDef & "					,SUM(A.Dedu_Amt19) as Dedu_Amt19		,SUM(A.Dedu_Amt20) as Dedu_Amt20 "
		sDef = sDef & "					,SUM(A.Dedu_Amt21) as Dedu_Amt21		,SUM(A.Dedu_Amt22) as Dedu_Amt22 "
		sDef = sDef & "					,SUM(A.Dedu_Amt23) as Dedu_Amt23		,SUM(A.Dedu_Amt24) as Dedu_Amt24 "
		sDef = sDef & "					,SUM(A.Dedu_Amt25) as Dedu_Amt25		,SUM(A.Dedu_Amt26) as Dedu_Amt26 "
		sDef = sDef & "					,SUM(A.Dedu_Amt27) as Dedu_Amt27		,SUM(A.Dedu_Amt28) as Dedu_Amt28 "
		sDef = sDef & "					,SUM(A.Dedu_Amt29) as Dedu_Amt29		,SUM(A.Dedu_Amt30) as Dedu_Amt30 "
		
		sDef = sDef & "					,SUM(A.Jiguk_Total) as Jiguk_Total		,SUM(A.Dedu_Total) as Dedu_Total "
		sDef = sDef & "					,SUM(A.Remain_Amt) as Remain_Amt "
		sDef = sDef & " 				,A.Fac_Code								,A.Fac_Name"
		sDef = sDef & " From"
		sDef = sDef & "					TB2101 A "
			
		sDef = sDef & " 				Left Outer Join TB1001 B"
		sDef = sDef & " 			On	A.Emp_No = B.Emp_No"
		sDef = sDef & " 			And A.Com_Code = B.Com_Code"
			
		sDef = sDef & "					Left Outer Join TB2001 D"
		sDef = sDef & "				On 	A.Emp_No = D.Emp_No"
		sDef = sDef & "				And	A.Com_Code = D.Com_Code"	
			
		sDef = sDef & "					Left Outer Join ASP_Common.dbo.TB7030 E"
		sDef = sDef & "				On 	D.Com_Code = E.Com_Code"
		sDef = sDef & "				And E.Large_Code = 'Wonga_Type'"
		sDef = sDef & "				And D.Wonga_Type = E.Small_Code"
		
		sDef = sDef & "					Left Outer Join ASP_Common.dbo.TB7034 F"
		sDef = sDef & "				On	A.Com_Code = F.Com_Code"
		sDef = sDef & "				And A.Seq_No = F.Seq_No"
		sDef = sDef & "				And A.Jiguk_Yymm = F.Jiguk_Yymm"
	
		sDef = sDef & "					Left Outer Join ASP_Common.dbo.TB7030 G"
		sDef = sDef & "				On	A.Seq_No = G.Small_Code"
		sDef = sDef & "				And G.Large_Code = 'Seq_No'"		
		sDef = sDef & "				And G.Com_Code = 'Pubc'"
			
		sDef = sDef & " Where "
		sDef = sDef & " 				A.Jiguk_Yymm = '"& Jiguk_Yymm &"'"
		sDef = sDef & " 			And A.Com_Code = '" & Com_Code & "'"

		If Ar_Type = "A002" Then
			sDef = sDef & " 		And (A.Jik_We <> 'A999' or A.Jik_We is null) "
		ElseIf Ar_Type = "A003" Then
			sDef = sDef & "			And A.Jik_We = 'A999'"
		End If
			
		sDef = sDef & " 			And A.Seq_No = '"& Seq_No &"'"

		If Not (Fac_Code_From = "" and Fac_Code_To = "") Then
			sDef = sDef & " 		And A.Fac_Code Between '"& Fac_Code_From &"' and '"& Fac_Code_To &"'"
		End If
			
		If Jiguk_Date_Type <> "" Then
			sDef = sDef & " 		And A.Jiguk_Date_Type = '" & Jiguk_Date_Type & "'"
		End If
					
		sDef = sDef & " Group By "
		sDef = sDef & " 			F.Jiguk_Name, 	G.Small_Name,	D.Wonga_Type,	E.Small_Name,	A.Fac_Code,	A.Fac_Name"
		
		sDef = sDef & " Order By A.Fac_Code Asc"
	End If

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
End If

%>

<root>
	<Pay_Total>
		<Title><%=Title%></Title>
		<Jiguk_Yymm><%=Jiguk_Yymm%></Jiguk_Yymm>
		<Com_Name><%=Com_Name%></Com_Name>
		<JigukName1><%=JigukName(0)%></JigukName1>
		<JigukName2><%=JigukName(1)%></JigukName2>
		<JigukName3><%=JigukName(2)%></JigukName3>
		<JigukName4><%=JigukName(3)%></JigukName4>
		<JigukName5><%=JigukName(4)%></JigukName5>
		<JigukName6><%=JigukName(5)%></JigukName6>
		<JigukName7><%=JigukName(6)%></JigukName7>
		<JigukName8><%=JigukName(7)%></JigukName8>
		<JigukName9><%=JigukName(8)%></JigukName9>
		<JigukName10><%=JigukName(9)%></JigukName10>
		<JigukName11><%=JigukName(10)%></JigukName11>
		<JigukName12><%=JigukName(11)%></JigukName12>
		<JigukName13><%=JigukName(12)%></JigukName13>
		<JigukName14><%=JigukName(13)%></JigukName14>
		<JigukName15><%=JigukName(14)%></JigukName15>
		<JigukName16><%=JigukName(15)%></JigukName16>
		<JigukName17><%=JigukName(16)%></JigukName17>
		<JigukName18><%=JigukName(17)%></JigukName18>
		<JigukName19><%=JigukName(18)%></JigukName19>
		<JigukName20><%=JigukName(19)%></JigukName20>
		<JigukName21><%=JigukName(20)%></JigukName21>
		<JigukName22><%=JigukName(21)%></JigukName22>
		<JigukName23><%=JigukName(22)%></JigukName23>
		<JigukName24><%=JigukName(23)%></JigukName24>
		<JigukName25><%=JigukName(24)%></JigukName25>
		<JigukName26><%=JigukName(25)%></JigukName26>
		<JigukName27><%=JigukName(26)%></JigukName27>
		<JigukName28><%=JigukName(27)%></JigukName28>
		<JigukName29><%=JigukName(28)%></JigukName29>
		<JigukName30><%=JigukName(29)%></JigukName30>
		<DeduName1><%=DeduName(0)%></DeduName1>
		<DeduName2><%=DeduName(1)%></DeduName2>
		<DeduName3><%=DeduName(2)%></DeduName3>
		<DeduName4><%=DeduName(3)%></DeduName4>
		<DeduName5><%=DeduName(4)%></DeduName5>
		<DeduName6><%=DeduName(5)%></DeduName6>
		<DeduName7><%=DeduName(6)%></DeduName7>
		<DeduName8><%=DeduName(7)%></DeduName8>
		<DeduName9><%=DeduName(8)%></DeduName9>
		<DeduName10><%=DeduName(9)%></DeduName10>
		<DeduName11><%=DeduName(10)%></DeduName11>
		<DeduName12><%=DeduName(11)%></DeduName12>
		<DeduName13><%=DeduName(12)%></DeduName13>
		<DeduName14><%=DeduName(13)%></DeduName14>
		<DeduName15><%=DeduName(14)%></DeduName15>
		<DeduName16><%=DeduName(15)%></DeduName16>
		<DeduName17><%=DeduName(16)%></DeduName17>
		<DeduName18><%=DeduName(17)%></DeduName18>
		<DeduName19><%=DeduName(18)%></DeduName19>
		<DeduName20><%=DeduName(19)%></DeduName20>
		<DeduName21><%=DeduName(20)%></DeduName21>
		<DeduName22><%=DeduName(21)%></DeduName22>
		<DeduName23><%=DeduName(22)%></DeduName23>
		<DeduName24><%=DeduName(23)%></DeduName24>
		<DeduName25><%=DeduName(24)%></DeduName25>
		<DeduName26><%=DeduName(25)%></DeduName26>
		<DeduName27><%=DeduName(26)%></DeduName27>
		<DeduName28><%=DeduName(27)%></DeduName28>
		<DeduName29><%=DeduName(28)%></DeduName29>
		<DeduName30><%=DeduName(29)%></DeduName30>						
		<% If Not (Rs.Eof or Rs.Bof) Then
			While Not (Rs.Bof or Rs.Eof) 
		%>
		<Dept>
			<% If Print_Gubun = "Dept" Then %>
				<Dept_Name><%="<![CDATA[" & Rs("Dept_Name") & "]]>"%></Dept_Name>
			<% Else %>
				<Dept_Name><%="<![CDATA[" & Rs("Wonga_Name") & "]]>"%></Dept_Name>
			<% End If %>
			
			<Count><%=Rs("Count")%></Count>
			<Jiguk_Amt1><%=Rs("Jiguk_Amt1")%></Jiguk_Amt1>
			<Jiguk_Amt2><%=Rs("Jiguk_Amt2")%></Jiguk_Amt2>
			<Jiguk_Amt3><%=Rs("Jiguk_Amt3")%></Jiguk_Amt3>
			<Jiguk_Amt4><%=Rs("Jiguk_Amt4")%></Jiguk_Amt4>
			<Jiguk_Amt5><%=Rs("Jiguk_Amt5")%></Jiguk_Amt5>
			<Jiguk_Amt6><%=Rs("Jiguk_Amt6")%></Jiguk_Amt6>
			<Jiguk_Amt7><%=Rs("Jiguk_Amt7")%></Jiguk_Amt7>
			<Jiguk_Amt8><%=Rs("Jiguk_Amt8")%></Jiguk_Amt8>
			<Jiguk_Amt9><%=Rs("Jiguk_Amt9")%></Jiguk_Amt9>
			<Jiguk_Amt10><%=Rs("Jiguk_Amt10")%></Jiguk_Amt10>
			<Jiguk_Amt11><%=Rs("Jiguk_Amt11")%></Jiguk_Amt11>
			<Jiguk_Amt12><%=Rs("Jiguk_Amt12")%></Jiguk_Amt12>
			<Jiguk_Amt13><%=Rs("Jiguk_Amt13")%></Jiguk_Amt13>
			<Jiguk_Amt14><%=Rs("Jiguk_Amt14")%></Jiguk_Amt14>
			<Jiguk_Amt15><%=Rs("Jiguk_Amt15")%></Jiguk_Amt15>
			<Jiguk_Amt16><%=Rs("Jiguk_Amt16")%></Jiguk_Amt16>
			<Jiguk_Amt17><%=Rs("Jiguk_Amt17")%></Jiguk_Amt17>
			<Jiguk_Amt18><%=Rs("Jiguk_Amt18")%></Jiguk_Amt18>
			<Jiguk_Amt19><%=Rs("Jiguk_Amt19")%></Jiguk_Amt19>
			<Jiguk_Amt20><%=Rs("Jiguk_Amt20")%></Jiguk_Amt20>
			<Jiguk_Amt21><%=Rs("Jiguk_Amt21")%></Jiguk_Amt21>
			<Jiguk_Amt22><%=Rs("Jiguk_Amt22")%></Jiguk_Amt22>
			<Jiguk_Amt23><%=Rs("Jiguk_Amt23")%></Jiguk_Amt23>
			<Jiguk_Amt24><%=Rs("Jiguk_Amt24")%></Jiguk_Amt24>
			<Jiguk_Amt25><%=Rs("Jiguk_Amt25")%></Jiguk_Amt25>
			<Jiguk_Amt26><%=Rs("Jiguk_Amt26")%></Jiguk_Amt26>
			<Jiguk_Amt27><%=Rs("Jiguk_Amt27")%></Jiguk_Amt27>
			<Jiguk_Amt28><%=Rs("Jiguk_Amt28")%></Jiguk_Amt28>
			<Jiguk_Amt29><%=Rs("Jiguk_Amt29")%></Jiguk_Amt29>
			<Jiguk_Amt30><%=Rs("Jiguk_Amt30")%></Jiguk_Amt30>
			<Dedu_Amt1><%=Rs("Dedu_Amt1")%></Dedu_Amt1>
			<Dedu_Amt2><%=Rs("Dedu_Amt2")%></Dedu_Amt2>
			<Dedu_Amt3><%=Rs("Dedu_Amt3")%></Dedu_Amt3>
			<Dedu_Amt4><%=Rs("Dedu_Amt4")%></Dedu_Amt4>
			<Dedu_Amt5><%=Rs("Dedu_Amt5")%></Dedu_Amt5>
			<Dedu_Amt6><%=Rs("Dedu_Amt6")%></Dedu_Amt6>
			<Dedu_Amt7><%=Rs("Dedu_Amt7")%></Dedu_Amt7>
			<Dedu_Amt8><%=Rs("Dedu_Amt8")%></Dedu_Amt8>
			<Dedu_Amt9><%=Rs("Dedu_Amt9")%></Dedu_Amt9>
			<Dedu_Amt10><%=Rs("Dedu_Amt10")%></Dedu_Amt10>
			<Dedu_Amt11><%=Rs("Dedu_Amt11")%></Dedu_Amt11>
			<Dedu_Amt12><%=Rs("Dedu_Amt12")%></Dedu_Amt12>
			<Dedu_Amt13><%=Rs("Dedu_Amt13")%></Dedu_Amt13>
			<Dedu_Amt14><%=Rs("Dedu_Amt14")%></Dedu_Amt14>
			<Dedu_Amt15><%=Rs("Dedu_Amt15")%></Dedu_Amt15>
			<Dedu_Amt16><%=Rs("Dedu_Amt16")%></Dedu_Amt16>
			<Dedu_Amt17><%=Rs("Dedu_Amt17")%></Dedu_Amt17>
			<Dedu_Amt18><%=Rs("Dedu_Amt18")%></Dedu_Amt18>
			<Dedu_Amt19><%=Rs("Dedu_Amt19")%></Dedu_Amt19>
			<Dedu_Amt20><%=Rs("Dedu_Amt20")%></Dedu_Amt20>
			<Dedu_Amt21><%=Rs("Dedu_Amt21")%></Dedu_Amt21>
			<Dedu_Amt22><%=Rs("Dedu_Amt22")%></Dedu_Amt22>
			<Dedu_Amt23><%=Rs("Dedu_Amt23")%></Dedu_Amt23>
			<Dedu_Amt24><%=Rs("Dedu_Amt24")%></Dedu_Amt24>
			<Dedu_Amt25><%=Rs("Dedu_Amt25")%></Dedu_Amt25>
			<Dedu_Amt26><%=Rs("Dedu_Amt26")%></Dedu_Amt26>
			<Dedu_Amt27><%=Rs("Dedu_Amt27")%></Dedu_Amt27>
			<Dedu_Amt28><%=Rs("Dedu_Amt28")%></Dedu_Amt28>
			<Dedu_Amt29><%=Rs("Dedu_Amt29")%></Dedu_Amt29>
			<Dedu_Amt30><%=Rs("Dedu_Amt30")%></Dedu_Amt30>
			<Jiguk_Total><%=Rs("Jiguk_Total")%></Jiguk_Total>
			<Dedu_Total><%=Rs("Dedu_Total")%></Dedu_Total>
			<Remain_Amt><%=Rs("Remain_Amt")%></Remain_Amt>
			<Fac_Name><%="<![CDATA[" & Rs("Fac_Name") & "]]>"%></Fac_Name>
		</Dept>
		<% 
			  Rs.MoveNext
			  Wend 
			Else
		%>
		<Dept>
			<Dept_Name></Dept_Name>
			<Count></Count>
			<Jiguk_Amt1></Jiguk_Amt1>
			<Jiguk_Amt2></Jiguk_Amt2>
			<Jiguk_Amt3></Jiguk_Amt3>
			<Jiguk_Amt4></Jiguk_Amt4>
			<Jiguk_Amt5></Jiguk_Amt5>
			<Jiguk_Amt6></Jiguk_Amt6>
			<Jiguk_Amt7></Jiguk_Amt7>
			<Jiguk_Amt8></Jiguk_Amt8>
			<Jiguk_Amt9></Jiguk_Amt9>
			<Jiguk_Amt10></Jiguk_Amt10>
			<Jiguk_Amt11></Jiguk_Amt11>
			<Jiguk_Amt12></Jiguk_Amt12>
			<Jiguk_Amt13></Jiguk_Amt13>
			<Jiguk_Amt14></Jiguk_Amt14>
			<Jiguk_Amt15></Jiguk_Amt15>
			<Jiguk_Amt16></Jiguk_Amt16>
			<Jiguk_Amt17></Jiguk_Amt17>
			<Jiguk_Amt18></Jiguk_Amt18>
			<Jiguk_Amt19></Jiguk_Amt19>
			<Jiguk_Amt20></Jiguk_Amt20>
			<Jiguk_Amt21></Jiguk_Amt21>
			<Jiguk_Amt22></Jiguk_Amt22>
			<Jiguk_Amt23></Jiguk_Amt23>
			<Jiguk_Amt24></Jiguk_Amt24>
			<Jiguk_Amt25></Jiguk_Amt25>
			<Jiguk_Amt26></Jiguk_Amt26>
			<Jiguk_Amt27></Jiguk_Amt27>
			<Jiguk_Amt28></Jiguk_Amt28>
			<Jiguk_Amt29></Jiguk_Amt29>
			<Jiguk_Amt30></Jiguk_Amt30>
			<Dedu_Amt1></Dedu_Amt1>
			<Dedu_Amt2></Dedu_Amt2>
			<Dedu_Amt3></Dedu_Amt3>
			<Dedu_Amt4></Dedu_Amt4>
			<Dedu_Amt5></Dedu_Amt5>
			<Dedu_Amt6></Dedu_Amt6>
			<Dedu_Amt7></Dedu_Amt7>
			<Dedu_Amt8></Dedu_Amt8>
			<Dedu_Amt9></Dedu_Amt9>
			<Dedu_Amt10></Dedu_Amt10>
			<Dedu_Amt11></Dedu_Amt11>
			<Dedu_Amt12></Dedu_Amt12>
			<Dedu_Amt13></Dedu_Amt13>
			<Dedu_Amt14></Dedu_Amt14>
			<Dedu_Amt15></Dedu_Amt15>
			<Dedu_Amt16></Dedu_Amt16>
			<Dedu_Amt17></Dedu_Amt17>
			<Dedu_Amt18></Dedu_Amt18>
			<Dedu_Amt19></Dedu_Amt19>
			<Dedu_Amt20></Dedu_Amt20>
			<Dedu_Amt21></Dedu_Amt21>
			<Dedu_Amt22></Dedu_Amt22>
			<Dedu_Amt23></Dedu_Amt23>
			<Dedu_Amt24></Dedu_Amt24>
			<Dedu_Amt25></Dedu_Amt25>
			<Dedu_Amt26></Dedu_Amt26>
			<Dedu_Amt27></Dedu_Amt27>
			<Dedu_Amt28></Dedu_Amt28>
			<Dedu_Amt29></Dedu_Amt29>
			<Dedu_Amt30></Dedu_Amt30>
			<Jiguk_Total></Jiguk_Total>
			<Dedu_Total></Dedu_Total>
			<Remain_Amt></Remain_Amt>
			<Fac_Name></Fac_Name>
		</Dept>	
		<% End If %>
	</Pay_Total>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
