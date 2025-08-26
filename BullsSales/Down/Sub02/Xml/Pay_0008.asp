<%
''Option Explicit
%>
<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim Jiguk_YYmm		,Seq_No				,Fac_Code_From			,Fac_Code_To			,Jiguk_Date_Type
Dim Jikwe_Gubun		,Ar_Type			,Com_Name				,FacCount				,Com_Code
Dim Jiguk_Name_Count,Dedu_Name_Count	,i						,ReportName				,Path	
Dim iLen			,FormulaName		,DataBase				,Tables					,Table1				
Dim Rs				,sDef				,User_ID				,User_Gubun				

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Jiguk_Yymm = Request("Jiguk_Yymm")
Seq_No = Request("Seq_No")
Fac_Code_From = Request("Fac_Code_From")
Fac_Code_To = Request("Fac_Code_To")
Jiguk_Date_Type = Request("Jiguk_Date_Type")		'급여지급일
Jikwe_Gubun = Request("Jikwe_Gubun")				'정규직/계약직
Ar_Type = Request("Ar_Type")						'아르바이트 포함여부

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
sDef = sDef & "			and Seq_No = '" & Seq_No & "'"
sDef = sDef & "			and Jiguk_Yymm = '" & Jiguk_Yymm & "'"
sDef = sDef & " Order By"
sDef = sDef & "				Item_Seq_No"

Set Rs = Dbcon.Execute(sDef)

Jiguk_Name_Count = 24
	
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

Dedu_Name_Count = 19
	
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

'com_code="A101"
'jiguk_yymm="2004-10"
'seq_no="A001"
		

'******************************************메인쿼리 시작***********************************************************************************

	sDef = ""		
	sDef = sDef & " Select "
	sDef = sDef & " 			 Case When D.Jiguk_Name is Null Then  E.Small_Name + '대장' Else D.Jiguk_Name + '대장' End as Title"
	sDef = sDef & " 			,B.Emp_No 			,B.K_Name			,A.Dept_Code		,A.Dept_Name 		,A.Jik_We_Name "
	sDef = sDef & " 			,A.Jik_Guk_Name		,A.Jik_Chk_Name		,B.Ho_Bong			,B.Enter_Date		,B.Retire_Date "
	sDef = sDef & "				,A.Jiguk_Amt1		,A.Jiguk_Amt2		,A.Jiguk_Amt3		,A.Jiguk_Amt4 "
	sDef = sDef & "				,A.Jiguk_Amt5		,A.Jiguk_Amt6		,A.Jiguk_Amt7		,A.Jiguk_Amt8 "
	sDef = sDef & "				,A.Jiguk_Amt9		,A.Jiguk_Amt10		,A.Jiguk_Amt11		,A.Jiguk_Amt12 "
	sDef = sDef & "				,A.Jiguk_Amt13		,A.Jiguk_Amt14		,A.Jiguk_Amt15		,A.Jiguk_Amt16 "
	sDef = sDef & "				,A.Jiguk_Amt17		,A.Jiguk_Amt18		,A.Jiguk_Amt19		,A.Jiguk_Amt20 "
	sDef = sDef & "				,A.Jiguk_Amt21		,A.Jiguk_Amt22		,A.Jiguk_Amt23		,A.Jiguk_Amt24		,A.Jiguk_Amt25 "
	sDef = sDef & "				,A.Dedu_Amt1		,A.Dedu_Amt2		,A.Dedu_Amt3		,A.Dedu_Amt4 "
	sDef = sDef & "				,A.Dedu_Amt5		,A.Dedu_Amt6		,A.Dedu_Amt7		,A.Dedu_Amt8 "
	sDef = sDef & "				,A.Dedu_Amt9		,A.Dedu_Amt10		,A.Dedu_Amt11		,A.Dedu_Amt12 "
	sDef = sDef & "				,A.Dedu_Amt13		,A.Dedu_Amt14		,A.Dedu_Amt15		,A.Dedu_Amt16 "
	sDef = sDef & "				,A.Dedu_Amt17		,A.Dedu_Amt18		,A.Dedu_Amt19		,A.Dedu_Amt20 "
	sDef = sDef & "				,A.Jiguk_Total		,A.Dedu_Total		,A.Remain_Amt "
'	sDef = sDef & " 			,A.Fac_Code			,A.Fac_Name	"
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
	sDef = sDef & "			and IsNull(A.Jik_We,'') = 'A999'"
			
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
	<급여대장>
		<대장명><%=Title%>(일용직)</대장명>
		<급여년월><%=Jiguk_Yymm%></급여년월>
		<회사명><%=Com_Name%></회사명>
		<지급항목1><%=JigukName(0)%></지급항목1>
		<지급항목2><%=JigukName(1)%></지급항목2>
		<지급항목3><%=JigukName(2)%></지급항목3>
		<지급항목4><%=JigukName(3)%></지급항목4>
		<지급항목5><%=JigukName(4)%></지급항목5>
		<지급항목6><%=JigukName(5)%></지급항목6>
		<지급항목7><%=JigukName(6)%></지급항목7>
		<지급항목8><%=JigukName(7)%></지급항목8>
		<지급항목9><%=JigukName(8)%></지급항목9>
		<지급항목10><%=JigukName(9)%></지급항목10>
		<지급항목11><%=JigukName(10)%></지급항목11>
		<지급항목12><%=JigukName(11)%></지급항목12>
		<지급항목13><%=JigukName(12)%></지급항목13>
		<지급항목14><%=JigukName(13)%></지급항목14>
		<지급항목15><%=JigukName(14)%></지급항목15>
		<공제항목1><%=DeduName(0)%></공제항목1>
		<공제항목2><%=DeduName(1)%></공제항목2>
		<공제항목3><%=DeduName(2)%></공제항목3>
		<공제항목4><%=DeduName(3)%></공제항목4>
		<공제항목5><%=DeduName(4)%></공제항목5>
		<공제항목6><%=DeduName(5)%></공제항목6>
		<공제항목7><%=DeduName(6)%></공제항목7>
		<공제항목8><%=DeduName(7)%></공제항목8>
		<공제항목9><%=DeduName(8)%></공제항목9>
		<공제항목10><%=DeduName(9)%></공제항목10>
		<공제항목11><%=DeduName(10)%></공제항목11>
		<공제항목12><%=DeduName(11)%></공제항목12>
		<공제항목13><%=DeduName(12)%></공제항목13>
		<공제항목14><%=DeduName(13)%></공제항목14>
		<공제항목15><%=DeduName(14)%></공제항목15>
		<% If Not (Rs.Eof or Rs.Bof) Then
			While Not (Rs.Bof or Rs.Eof) 
		%>
		<사원>
			<사원번호><%=Rs("Emp_No")%></사원번호>
			<성명><%=Rs("K_Name")%></성명>
			<직위><%="<![CDATA[" & Rs("Jik_We_Name") & "]]>"%></직위>
			<입사일><%=Rs("Enter_Date")%></입사일>
			<부서><%="<![CDATA[" & Rs("Dept_Name") & "]]>"%></부서>
			<직급><%="<![CDATA[" & Rs("Jik_Guk_Name") & "]]>"%></직급>
			<퇴사일><%=Rs("Retire_Date")%></퇴사일>
			<직책><%="<![CDATA[" & Rs("Jik_Chk_Name") & "]]>"%></직책>
			<지급액1><%=Rs("Jiguk_Amt1")%></지급액1>
			<지급액2><%=Rs("Jiguk_Amt2")%></지급액2>
			<지급액3><%=Rs("Jiguk_Amt3")%></지급액3>
			<지급액4><%=Rs("Jiguk_Amt4")%></지급액4>
			<지급액5><%=Rs("Jiguk_Amt5")%></지급액5>
			<지급액6><%=Rs("Jiguk_Amt6")%></지급액6>
			<지급액7><%=Rs("Jiguk_Amt7")%></지급액7>
			<지급액8><%=Rs("Jiguk_Amt8")%></지급액8>
			<지급액9><%=Rs("Jiguk_Amt9")%></지급액9>
			<지급액10><%=Rs("Jiguk_Amt10")%></지급액10>
			<지급액11><%=Rs("Jiguk_Amt11")%></지급액11>
			<지급액12><%=Rs("Jiguk_Amt12")%></지급액12>
			<지급액13><%=Rs("Jiguk_Amt13")%></지급액13>
			<지급액14><%=Rs("Jiguk_Amt14")%></지급액14>
			<지급액15><%=Rs("Jiguk_Amt15")%></지급액15>
			<공제액1><%=Rs("Dedu_Amt1")%></공제액1>
			<공제액2><%=Rs("Dedu_Amt2")%></공제액2>
			<공제액3><%=Rs("Dedu_Amt3")%></공제액3>
			<공제액4><%=Rs("Dedu_Amt4")%></공제액4>
			<공제액5><%=Rs("Dedu_Amt5")%></공제액5>
			<공제액6><%=Rs("Dedu_Amt6")%></공제액6>
			<공제액7><%=Rs("Dedu_Amt7")%></공제액7>
			<공제액8><%=Rs("Dedu_Amt8")%></공제액8>
			<공제액9><%=Rs("Dedu_Amt9")%></공제액9>
			<공제액10><%=Rs("Dedu_Amt10")%></공제액10>
			<공제액11><%=Rs("Dedu_Amt11")%></공제액11>
			<공제액12><%=Rs("Dedu_Amt12")%></공제액12>
			<공제액13><%=Rs("Dedu_Amt13")%></공제액13>
			<공제액14><%=Rs("Dedu_Amt14")%></공제액14>
			<공제액15><%=Rs("Dedu_Amt15")%></공제액15>
			<총지급액><%=Rs("Jiguk_Total")%></총지급액>
			<총공제액><%=Rs("Dedu_Total")%></총공제액>
			<실지급액><%=Rs("Remain_Amt")%></실지급액>
		</사원>
		<% 
			  Rs.MoveNext
			  Wend 
			Else
		%>
		<사원>
			<사원번호></사원번호>
			<성명></성명>
			<직위></직위>
			<입사일></입사일>
			<부서></부서>
			<직급></직급>
			<퇴사일></퇴사일>
			<직책></직책>
			<지급액1></지급액1>
			<지급액2></지급액2>
			<지급액3></지급액3>
			<지급액4></지급액4>
			<지급액5></지급액5>
			<지급액6></지급액6>
			<지급액7></지급액7>
			<지급액8></지급액8>
			<지급액9></지급액9>
			<지급액10></지급액10>
			<지급액11></지급액11>
			<지급액12></지급액12>
			<지급액13></지급액13>
			<지급액14></지급액14>
			<지급액15></지급액15>
			<공제액1></공제액1>
			<공제액2></공제액2>
			<공제액3></공제액3>
			<공제액4></공제액4>
			<공제액5></공제액5>
			<공제액6></공제액6>
			<공제액7></공제액7>
			<공제액8></공제액8>
			<공제액9></공제액9>
			<공제액10></공제액10>
			<공제액11></공제액11>
			<공제액12></공제액12>
			<공제액13></공제액13>
			<공제액14></공제액14>
			<공제액15></공제액15>
			<총지급액></총지급액>
			<총공제액></총공제액>
			<실지급액></실지급액>
		</사원>	
		<% End If %>
	</급여대장>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
