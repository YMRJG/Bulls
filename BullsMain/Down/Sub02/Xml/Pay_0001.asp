<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Jiguk_Yymm = Request("Jiguk_Yymm")
Seq_No = Request("Seq_No")
Fac_Code_From = Request("Fac_Code_From")
Fac_Code_To = Request("Fac_Code_To")
Jiguk_Date_Type = Request("Jiguk_Date_Type")		'급여지급일
Jikwe_Gubun = Request("Jikwe_Gubun")				'정규직/계약직
Ar_Type = Request("Ar_Type")						'아르바이트 포함여부

'지급항목 공제항목 명칭 가져오기

sDef = ""
sDef = sDef & " Select"
sDef = sDef & "				Item_Name"
sDef = sDef & " From"
sDef = sDef & "				ASP_Common.dbo.TB7012"
sDef = sDef & " Where"
sDef = sDef & "				Com_Code = '" & Com_Code & "'"
sDef = sDef & "			and Seq_No = '" & Seq_No & "'"
sDef = sDef & "			and Jiguk_Yymm = '" & Jiguk_Yymm & "'"
sDef = sDef & " Order By"
sDef = sDef & "				Item_Seq_No"

Set Rs = Dbcon.Execute(sDef)

Jiguk_Name_Count = 29
	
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
sDef = sDef & "			and Seq_No = '" & Seq_No & "'"
sDef = sDef & "			and Jiguk_Yymm = '" & Jiguk_Yymm & "'"
sDef = sDef & " Order By"
sDef = sDef & "				Item_Seq_No"

Set Rs = Dbcon.Execute(sDef)

Dedu_Name_Count = 29
	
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

'******************************************메인쿼리 시작***********************************************************************************

	sDef = ""		
	sDef = sDef & " Select "
	sDef = sDef & " 			 Case When D.Jiguk_Name is Null Then  E.Small_Name + '대장' Else D.Jiguk_Name + '대장' End as Title"
	sDef = sDef & " 			,B.Emp_No 			,B.K_Name			,A.Dept_Code		,A.Dept_Name 		,A.Jik_We_Name "
	sDef = sDef & " 			,A.Jik_Guk_Name		,A.Jik_Chk_Name		,B.Ho_Bong			,B.Enter_Date		,B.Retire_Date "
	sDef = sDef & "				,A.Jiguk_Amt1		,A.Jiguk_Amt2		,A.Jiguk_Amt3		,A.Jiguk_Amt4 		,A.Jiguk_Amt5"
	sDef = sDef & "				,A.Jiguk_Amt6		,A.Jiguk_Amt7		,A.Jiguk_Amt8 		,A.Jiguk_Amt9		,A.Jiguk_Amt10"
	sDef = sDef & "				,A.Jiguk_Amt11		,A.Jiguk_Amt12 		,A.Jiguk_Amt13		,A.Jiguk_Amt14		,A.Jiguk_Amt15"
	sDef = sDef & "				,A.Jiguk_Amt16 		,A.Jiguk_Amt17		,A.Jiguk_Amt18		,A.Jiguk_Amt19		,A.Jiguk_Amt20"
	sDef = sDef & "				,A.Jiguk_Amt21		,A.Jiguk_Amt22		,A.Jiguk_Amt23		,A.Jiguk_Amt24		,A.Jiguk_Amt25 "
	sDef = sDef & "				,A.Jiguk_Amt26		,A.Jiguk_Amt27		,A.Jiguk_Amt28		,A.Jiguk_Amt29		,A.Jiguk_Amt30 "
	sDef = sDef & "				,A.Dedu_Amt1		,A.Dedu_Amt2		,A.Dedu_Amt3		,A.Dedu_Amt4 		,A.Dedu_Amt5"
	sDef = sDef & "				,A.Dedu_Amt6		,A.Dedu_Amt7		,A.Dedu_Amt8 		,A.Dedu_Amt9		,A.Dedu_Amt10 "
	sDef = sDef & "				,A.Dedu_Amt11		,A.Dedu_Amt12 		,A.Dedu_Amt13		,A.Dedu_Amt14		,A.Dedu_Amt15 "
	sDef = sDef & "				,A.Dedu_Amt16		,A.Dedu_Amt17		,A.Dedu_Amt18		,A.Dedu_Amt19		,A.Dedu_Amt20 "
	sDef = sDef & "				,A.Dedu_Amt21		,A.Dedu_Amt22		,A.Dedu_Amt23		,A.Dedu_Amt24		,A.Dedu_Amt25 "
	sDef = sDef & "				,A.Dedu_Amt26		,A.Dedu_Amt27		,A.Dedu_Amt28		,A.Dedu_Amt29		,A.Dedu_Amt30 "
	sDef = sDef & "				,A.Jiguk_Total		,A.Dedu_Total		,A.Remain_Amt "
	sDef = sDef & " From "
	sDef = sDef & " 			TB2101 A "
			
	sDef = sDef & " 			Left Outer Join TB1001 B "
	sDef = sDef & " 		On	A.Emp_No = B.Emp_No "
	sDef = sDef & " 		and	A.Com_Code = B.Com_Code "
			
	sDef = sDef & "				Left Outer Join TB2001 C "
	sDef = sDef & "			On 	A.Emp_No = C.Emp_No "
	sDef = sDef & "			and A.Com_Code = C.Com_Code "
				
	sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7034 D "
	sDef = sDef & "			On	A.Com_Code = D.Com_Code "
	sDef = sDef & "			and A.Seq_No = D.Seq_No "
	sDef = sDef & "			and A.Jiguk_Yymm = D.Jiguk_Yymm "

	sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7030 E "
	sDef = sDef & "			On	A.Seq_No = E.Small_Code "
	sDef = sDef & "			and E.Large_Code = 'Seq_No'"			
	sDef = sDef & "			and E.Com_Code = 'Pubc'"
					
	sDef = sDef & " Where"
	sDef = sDef & " 			A.Jiguk_Yymm = '" & Jiguk_Yymm & "'"
	sDef = sDef & " 		and B.Com_Code = '" & Com_Code & "'"
	sDef = sDef & " 		and A.Seq_No = '" & Seq_No & "'"

	If Ar_Type = "A002" Then	'아르바이트제외시
		sDef = sDef & " 	and IsNull(A.Jik_We,'') <> 'A999'"
	End If
			
	If Not (Fac_Code_From = "" and Fac_Code_To = "") Then
		sDef = sDef & " 	and A.Fac_Code Between '" & Fac_Code_From & "' and '" & Fac_Code_To & "'"
	End If

	If Jiguk_Date_Type <> "" Then
		sDef = sDef & " 	and A.Jiguk_Date_Type = '" & Jiguk_Date_Type & "'"
	End If		

	sDef = sDef & " Order By "


	sDef = sDef & "			A.Fac_Code,A.Dept_Code,A.Jik_We,A.Jik_Guk,A.Jik_Chk,B.Emp_No"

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
	<PayRegister>
		<PrintTitle><%="<![CDATA[" & Title & "]]>"%></PrintTitle>
		<JigukDate><%="<![CDATA[" & Jiguk_Yymm & "]]>"%></JigukDate>
		<ComName><%="<![CDATA[" & Com_Name & "]]>"%></ComName>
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
		<PayDetail>
			<EmpNo><%=Rs("Emp_No")%></EmpNo>
			<KName><%="<![CDATA[" & Rs("K_Name") & "]]>"%></KName>
			<Jikwe><%="<![CDATA[" & Rs("Jik_We_Name") & "]]>"%></Jikwe>
			<Enter><%="<![CDATA[" & Rs("Enter_Date") & "]]>"%></Enter>
			<Dept><%="<![CDATA[" & Rs("Dept_Name") & "]]>"%></Dept>
			<JikGuk><%="<![CDATA[" & Rs("Jik_Guk_Name") & "]]>"%></JikGuk>
			<Retire><%=Rs("Retire_Date")%></Retire>
			<JikChk><%="<![CDATA[" & Rs("Jik_Chk_Name") & "]]>"%></JikChk>
			<Jiguk1><%=Rs("Jiguk_Amt1")%></Jiguk1>
			<Jiguk2><%=Rs("Jiguk_Amt2")%></Jiguk2>
			<Jiguk3><%=Rs("Jiguk_Amt3")%></Jiguk3>
			<Jiguk4><%=Rs("Jiguk_Amt4")%></Jiguk4>
			<Jiguk5><%=Rs("Jiguk_Amt5")%></Jiguk5>
			<Jiguk6><%=Rs("Jiguk_Amt6")%></Jiguk6>
			<Jiguk7><%=Rs("Jiguk_Amt7")%></Jiguk7>
			<Jiguk8><%=Rs("Jiguk_Amt8")%></Jiguk8>
			<Jiguk9><%=Rs("Jiguk_Amt9")%></Jiguk9>
			<Jiguk10><%=Rs("Jiguk_Amt10")%></Jiguk10>
			<Jiguk11><%=Rs("Jiguk_Amt11")%></Jiguk11>
			<Jiguk12><%=Rs("Jiguk_Amt12")%></Jiguk12>
			<Jiguk13><%=Rs("Jiguk_Amt13")%></Jiguk13>
			<Jiguk14><%=Rs("Jiguk_Amt14")%></Jiguk14>
			<Jiguk15><%=Rs("Jiguk_Amt15")%></Jiguk15>
			<Jiguk16><%=Rs("Jiguk_Amt16")%></Jiguk16>
			<Jiguk17><%=Rs("Jiguk_Amt17")%></Jiguk17>
			<Jiguk18><%=Rs("Jiguk_Amt18")%></Jiguk18>
			<Jiguk19><%=Rs("Jiguk_Amt19")%></Jiguk19>
			<Jiguk20><%=Rs("Jiguk_Amt20")%></Jiguk20>
			<Jiguk21><%=Rs("Jiguk_Amt21")%></Jiguk21>
			<Jiguk22><%=Rs("Jiguk_Amt22")%></Jiguk22>
			<Jiguk23><%=Rs("Jiguk_Amt23")%></Jiguk23>
			<Jiguk24><%=Rs("Jiguk_Amt24")%></Jiguk24>
			<Jiguk25><%=Rs("Jiguk_Amt25")%></Jiguk25>
			<Jiguk26><%=Rs("Jiguk_Amt26")%></Jiguk26>
			<Jiguk27><%=Rs("Jiguk_Amt27")%></Jiguk27>
			<Jiguk28><%=Rs("Jiguk_Amt28")%></Jiguk28>
			<Jiguk29><%=Rs("Jiguk_Amt29")%></Jiguk29>
			<Jiguk30><%=Rs("Jiguk_Amt30")%></Jiguk30>
			<Dedu1><%=Rs("Dedu_Amt1")%></Dedu1>
			<Dedu2><%=Rs("Dedu_Amt2")%></Dedu2>
			<Dedu3><%=Rs("Dedu_Amt3")%></Dedu3>
			<Dedu4><%=Rs("Dedu_Amt4")%></Dedu4>
			<Dedu5><%=Rs("Dedu_Amt5")%></Dedu5>
			<Dedu6><%=Rs("Dedu_Amt6")%></Dedu6>
			<Dedu7><%=Rs("Dedu_Amt7")%></Dedu7>
			<Dedu8><%=Rs("Dedu_Amt8")%></Dedu8>
			<Dedu9><%=Rs("Dedu_Amt9")%></Dedu9>
			<Dedu10><%=Rs("Dedu_Amt10")%></Dedu10>
			<Dedu11><%=Rs("Dedu_Amt11")%></Dedu11>
			<Dedu12><%=Rs("Dedu_Amt12")%></Dedu12>
			<Dedu13><%=Rs("Dedu_Amt13")%></Dedu13>
			<Dedu14><%=Rs("Dedu_Amt14")%></Dedu14>
			<Dedu15><%=Rs("Dedu_Amt15")%></Dedu15>
			<Dedu16><%=Rs("Dedu_Amt16")%></Dedu16>
			<Dedu17><%=Rs("Dedu_Amt17")%></Dedu17>
			<Dedu18><%=Rs("Dedu_Amt18")%></Dedu18>
			<Dedu19><%=Rs("Dedu_Amt19")%></Dedu19>
			<Dedu20><%=Rs("Dedu_Amt20")%></Dedu20>
			<Dedu21><%=Rs("Dedu_Amt21")%></Dedu21>
			<Dedu22><%=Rs("Dedu_Amt22")%></Dedu22>
			<Dedu23><%=Rs("Dedu_Amt23")%></Dedu23>
			<Dedu24><%=Rs("Dedu_Amt24")%></Dedu24>
			<Dedu25><%=Rs("Dedu_Amt25")%></Dedu25>
			<Dedu26><%=Rs("Dedu_Amt26")%></Dedu26>
			<Dedu27><%=Rs("Dedu_Amt27")%></Dedu27>
			<Dedu28><%=Rs("Dedu_Amt28")%></Dedu28>
			<Dedu29><%=Rs("Dedu_Amt29")%></Dedu29>
			<Dedu30><%=Rs("Dedu_Amt30")%></Dedu30>
			<JigukTotal><%=Rs("Jiguk_Total")%></JigukTotal>
			<DeduTotal><%=Rs("Dedu_Total")%></DeduTotal>
			<Remain><%=Rs("Remain_Amt")%></Remain>
		</PayDetail>
		<% 
			  Rs.MoveNext
			  Wend 
			Else
		%><Emp_Info><EmpNo></EmpNo><KName></KName><Jikwe></Jikwe><Enter></Enter><Dept></Dept><JikGuk></JikGuk><Retire></Retire><JikChk></JikChk><Jiguk1></Jiguk1><Jiguk2></Jiguk2><Jiguk3></Jiguk3><Jiguk4></Jiguk4><Jiguk5></Jiguk5><Jiguk6></Jiguk6><Jiguk7></Jiguk7><Jiguk8></Jiguk8><Jiguk9></Jiguk9><Jiguk10></Jiguk10><Jiguk11></Jiguk11><Jiguk12></Jiguk12><Jiguk13></Jiguk13><Jiguk14></Jiguk14><Jiguk15></Jiguk15><Jiguk16></Jiguk16><Jiguk17></Jiguk17><Jiguk18></Jiguk18><Jiguk19></Jiguk19><Jiguk20></Jiguk20><Jiguk21></Jiguk21><Jiguk22></Jiguk22><Jiguk23></Jiguk23><Jiguk24></Jiguk24><Jiguk25></Jiguk25><Jiguk26></Jiguk26><Jiguk27></Jiguk27><Jiguk28></Jiguk28><Jiguk29></Jiguk29><Jiguk30></Jiguk30><Dedu1></Dedu1><Dedu2></Dedu2><Dedu3></Dedu3><Dedu4></Dedu4><Dedu5></Dedu5><Dedu6></Dedu6><Dedu7></Dedu7><Dedu8></Dedu8><Dedu9></Dedu9><Dedu10></Dedu10><Dedu11></Dedu11><Dedu12></Dedu12><Dedu13></Dedu13><Dedu14></Dedu14><Dedu15></Dedu15><Dedu16></Dedu16><Dedu17></Dedu17><Dedu18></Dedu18><Dedu19></Dedu19><Dedu20></Dedu20><Dedu21></Dedu21><Dedu22></Dedu22><Dedu23></Dedu23><Dedu24></Dedu24><Dedu25></Dedu25><Dedu26></Dedu26><Dedu27></Dedu27><Dedu28></Dedu28><Dedu29></Dedu29><Dedu30></Dedu30><JigukTotal></JigukTotal><DeduTotal></DeduTotal><Remain></Remain></Emp_Info><% End If %>
	</PayRegister>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
