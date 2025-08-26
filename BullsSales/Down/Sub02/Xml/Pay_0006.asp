<%
'Option Explicit
%>
<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim ReportName			,Path				,iLen				,FormulaName		,DataBase
Dim Tables				,Table1				,FromDate			,ToDate				,MokJuk
Dim Jechul				,Emp_No				,Print_Date			,K_Name				,Jumin_No
Dim Addr				,Com_Name			,Boss_Name			,Regi_No			,Bubin_Num
Dim Fac_Addr			,j					,i

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

FromDate = Request("FromDate")
ToDate = Request("ToDate")
Mokjuk = Request("Mokjuk")
Jechul = Request("Jechul")
Emp_No = Request("Sabun")

'오늘날짜

Print_Date = Mid(Now(),1,4) & " 년 " & Mid(Now(),6,2) & " 월 " & Mid(Now(),9,2) & " 일"

'징수의무자 정보 가지고 오는방식 변경 
'2008-07-17 권철규 
'해당사원의 사업장정보에 징수의무자 정보가 있는지 먼저 파악하고 
'없으면 회원사 정보의 징수의무자 정보를 찍어준다.
'법인(주민)번호는 기존 법인번호에서 대표자 주민등록번호로 변경
sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				 A.K_Name							as K_Name "
sDef = sDef & "				,A.Jumin_No1 + '-' + A.Jumin_No2	as Jumin_No "
sDef = sDef & "				,A.Address							as Addr "
sDef = sDef & "				,Case When C.Fac_Front_Name = '' Then B.Com_Name Else C.Fac_Front_Name End as Com_Name "
'sDef = sDef & "				,B.Boss_Name						as Boss_Name "
sDef = sDef & "				,Case When IsNull(C.Fac_Boss_Name,'') = '' Then IsNull(B.Boss_Name,'') Else IsNull(C.Fac_Boss_Name,'') End 			as Boss_Name "
sDef = sDef & "				,Case When C.Fac_Regi_No = '' Then B.Regi_No Else C.Fac_Regi_No End as Regi_No "
sDef = sDef & "				,Case	When IsNull(B.Bubin_Num,'') <> '' Then IsNull(B.Bubin_Num,'')											"
sDef = sDef & "						Else																									"
sDef = sDef & "							Case When IsNull(C.Fac_Boss_Jumin,'') = '' Then IsNull(B.Boss_Jumin,'') Else IsNull(C.Fac_Boss_Jumin,'') End	"
sDef = sDef & "						End		as Bubin_Num																					"
sDef = sDef & "				,Case When C.Address = '' Then B.Address Else C.Address End	as Fac_Addr "
sDef = sDef & " From "
sDef = sDef & "				TB1001 A "

sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7001 B "
sDef = sDef & "			On 	A.Com_Code = B.Com_Code"

sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7002 C "
sDef = sDef & "			On 	A.Com_Code = C.Com_Code "
sDef = sDef & "			And A.Fac_Code = C.Fac_Code"
sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And A.Emp_No = '" & Emp_No & "'"

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.Eof Or Rs.Bof) Then
	K_Name = Rs("K_Name")
	Jumin_No = Rs("Jumin_No")
	'Addr = Rs("Addr")
	Addr = Replace(Trim(Rs("Addr")), "&","&amp;")
	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Regi_No = Rs("Regi_No")
	Bubin_Num = Rs("Bubin_Num")
	Fac_Addr = Rs("Fac_Addr")
Else
	K_Name = ""
	Jumin_No = ""
	Addr = ""
	Com_Name = ""
	Boss_Name = ""
	Regi_No = ""
	Bubin_Num = ""
	Fac_Addr = ""
End If

Set Rs = Nothing

'포뮬라로 받아서 넘길 급여데이터들

sDef = ""
sDef = sDef & " Select"
sDef = sDef & " 			 Distinct A.Jiguk_Yymm "
sDef = sDef & " 			,SubString(Convert(Char(10),DateAdd(mm,+1,Convert(DateTime,A.Jiguk_Yymm + '-10',102)),120),1,10)	as Jiguk_Date "
sDef = sDef & " 			,IsNull(Sum(A.Jiguk_Total),0) + IsNull(Sum(B.Tax_Amt),0)	as Total_Amt "
sDef = sDef & " 			,IsNull(Sum(A.Dedu_Amt1),0)	as Dedu_Amt"
sDef = sDef & " From"
sDef = sDef & " 			TB2102 A"

'sDef = sDef & " 			Left Outer Join	TB2031 B"
sDef = sDef & "   		Left Outer Join( "
sDef = sDef & " 			Select  "
sDef = sDef & " 				A.Com_Code, "
sDef = sDef & " 				A.Emp_No, "
sDef = sDef & " 				Sum(A.Tax_Amt) AS Tax_Amt, "
sDef = sDef & " 				A.Tax_Yymm, "
sDef = sDef & " 				A.Reflect_Gubun, "
sDef = sDef & " 				A.Seq_No "
sDef = sDef & " 			From "
sDef = sDef & " 				TB2031 A  "
sDef = sDef & " 			Where "
sDef = sDef & " 				A.Emp_No = '" & Emp_No & "'"
sDef = sDef & " 				And	A.Com_Code = '" & Com_Code & "'"
sDef = sDef & " 			Group By "
sDef = sDef & " 				A.Com_Code, "
sDef = sDef & " 				A.Emp_No, "
sDef = sDef & " 				A.Tax_Yymm, "
sDef = sDef & " 				A.Reflect_Gubun, "
sDef = sDef & " 				A.Seq_No )B "
sDef = sDef & " 		On 	A.Com_Code = B.Com_Code"
sDef = sDef & " 		And A.Emp_No = B.Emp_No"
sDef = sDef & " 		And A.Jiguk_Yymm = B.Tax_Yymm"
sDef = sDef & " 		And B.Reflect_Gubun = 'A002'"
sDef = sDef & " 		And A.Seq_No = B.Seq_No"
sDef = sDef & " Where"
sDef = sDef & " 			A.Jiguk_Yymm Between '"& FromDate &"' And '"& ToDate &"'"
sDef = sDef & " 		And	A.Emp_No = '" & Emp_No & "'"
sDef = sDef & " 		And	A.Com_Code = '" & Com_Code & "'"
sDef = sDef & " Group By"
sDef = sDef & " 			A.Jiguk_Yymm,A.Emp_No,A.Com_Code"

Set Rs = Dbcon.Execute(sDef)

ReDim GapData(12,3)
	
J = 0
	
For i = 0 To 12
	
	If Not(Rs.BOF or Rs.EOF) Then
	
		For J = 0 To 3
			If J = 2 or J = 3 Then
				GapData(i,J) = FormatNumber(Rs(J),0)
			Else
				GapData(i,J) = Rs(J)
			End If
		Next

		Rs.MoveNext
	
	Else
		
		For J = 0 To 3
			GapData(i,J) = ""
		Next

	End If
	
Next

Set Rs = Nothing

'***************************************************메인쿼리*****************************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				IsNull(Sum(A.Jiguk_Total),0) + IsNull(Sum(B.Tax_Amt),0) as Total_Amt,"
sDef = sDef & "				IsNull(Sum(A.Dedu_Amt1),0)	as Dedu_Amt"
sDef = sDef & " From"
sDef = sDef & " 			TB2102 A"

'sDef = sDef & " 			Left Outer Join	TB2031 B"
sDef = sDef & "   		Left Outer Join( "
sDef = sDef & " 			Select  "
sDef = sDef & " 				A.Com_Code, "
sDef = sDef & " 				A.Emp_No, "
sDef = sDef & " 				Sum(A.Tax_Amt) AS Tax_Amt, "
sDef = sDef & " 				A.Tax_Yymm, "
sDef = sDef & " 				A.Reflect_Gubun, "
sDef = sDef & " 				A.Seq_No "
sDef = sDef & " 			From "
sDef = sDef & " 				TB2031 A  "
sDef = sDef & " 			Where "
sDef = sDef & " 				A.Emp_No = '" & Emp_No & "'"
sDef = sDef & " 				And	A.Com_Code = '" & Com_Code & "'"
sDef = sDef & " 			Group By "
sDef = sDef & " 				A.Com_Code, "
sDef = sDef & " 				A.Emp_No, "
sDef = sDef & " 				A.Tax_Yymm, "
sDef = sDef & " 				A.Reflect_Gubun, "
sDef = sDef & " 				A.Seq_No )B "
sDef = sDef & " 		On 	A.Com_Code = B.Com_Code"
sDef = sDef & " 		And A.Emp_No = B.Emp_No"
sDef = sDef & " 		And A.Jiguk_Yymm = B.Tax_Yymm"
sDef = sDef & " 		And B.Reflect_Gubun = 'A002'"
sDef = sDef & " 		And A.Seq_No = B.Seq_No"
sDef = sDef & " Where"
sDef = sDef & " 			A.Jiguk_Yymm Between '"& FromDate &"' and '"& ToDate &"'"
sDef = sDef & " 		And	A.Emp_No = '" & Emp_No & "'"
sDef = sDef & " 		And	A.Com_Code = '" & Com_Code & "'"

'***************************************************메인쿼리끝***************************************************************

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
	<Employee>
		<K_Name><%=K_Name%></K_Name>
		<Jumin_No><%=Jumin_No%></Jumin_No>
		<Addr><%=Addr%></Addr>
		<Com_Name><%=Com_Name%></Com_Name>
		<Regi_No><%=Regi_No%></Regi_No>
		<Fac_Addr><%=Fac_Addr%></Fac_Addr>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Bubin_Num><%=Bubin_Num%></Bubin_Num>
		<Mokjuk><%=Mokjuk%></Mokjuk>
		<Jechul><%=Jechul%></Jechul>
		<Yymm1><%=GapData(0,0)%></Yymm1>
		<Total_Amt1><%=GapData(0,2)%></Total_Amt1>
		<Dedu_Amt1><%=GapData(0,3)%></Dedu_Amt1>
		<Jiguk_Date1><%=GapData(0,1)%></Jiguk_Date1>
		<Yymm2><%=GapData(1,0)%></Yymm2>
		<Total_Amt2><%=GapData(1,2)%></Total_Amt2>
		<Dedu_Amt2><%=GapData(1,3)%></Dedu_Amt2>
		<Jiguk_Date2><%=GapData(1,1)%></Jiguk_Date2>
		<Yymm3><%=GapData(2,0)%></Yymm3>
		<Total_Amt3><%=GapData(2,2)%></Total_Amt3>
		<Dedu_Amt3><%=GapData(2,3)%></Dedu_Amt3>
		<Jiguk_Date3><%=GapData(2,1)%></Jiguk_Date3>
		<Yymm4><%=GapData(3,0)%></Yymm4>
		<Total_Amt4><%=GapData(3,2)%></Total_Amt4>
		<Dedu_Amt4><%=GapData(3,3)%></Dedu_Amt4>
		<Jiguk_Date4><%=GapData(3,1)%></Jiguk_Date4>
		<Yymm5><%=GapData(4,0)%></Yymm5>
		<Total_Amt5><%=GapData(4,2)%></Total_Amt5>
		<Dedu_Amt5><%=GapData(4,3)%></Dedu_Amt5>
		<Jiguk_Date5><%=GapData(4,1)%></Jiguk_Date5>
		<Yymm6><%=GapData(5,0)%></Yymm6>
		<Total_Amt6><%=GapData(5,2)%></Total_Amt6>
		<Dedu_Amt6><%=GapData(5,3)%></Dedu_Amt6>
		<Jiguk_Date6><%=GapData(5,1)%></Jiguk_Date6>
		<Yymm7><%=GapData(6,0)%></Yymm7>
		<Total_Amt7><%=GapData(6,2)%></Total_Amt7>
		<Dedu_Amt7><%=GapData(6,3)%></Dedu_Amt7>
		<Jiguk_Date7><%=GapData(6,1)%></Jiguk_Date7>
		<Yymm8><%=GapData(7,0)%></Yymm8>
		<Total_Amt8><%=GapData(7,2)%></Total_Amt8>
		<Dedu_Amt8><%=GapData(7,3)%></Dedu_Amt8>
		<Jiguk_Date8><%=GapData(7,1)%></Jiguk_Date8>
		<Yymm9><%=GapData(8,0)%></Yymm9>
		<Total_Amt9><%=GapData(8,2)%></Total_Amt9>
		<Dedu_Amt9><%=GapData(8,3)%></Dedu_Amt9>
		<Jiguk_Date9><%=GapData(8,1)%></Jiguk_Date9>
		<Yymm10><%=GapData(9,0)%></Yymm10>
		<Total_Amt10><%=GapData(9,2)%></Total_Amt10>
		<Dedu_Amt10><%=GapData(9,3)%></Dedu_Amt10>
		<Jiguk_Date10><%=GapData(9,1)%></Jiguk_Date10>
		<Yymm11><%=GapData(10,0)%></Yymm11>
		<Total_Amt11><%=GapData(10,2)%></Total_Amt11>
		<Dedu_Amt11><%=GapData(10,3)%></Dedu_Amt11>
		<Jiguk_Date11><%=GapData(10,1)%></Jiguk_Date11>
		<Yymm12><%=GapData(11,0)%></Yymm12>
		<Total_Amt12><%=GapData(11,2)%></Total_Amt12>
		<Dedu_Amt12><%=GapData(11,3)%></Dedu_Amt12>
		<Jiguk_Date12><%=GapData(11,1)%></Jiguk_Date12>
		<Yymm13><%=GapData(12,0)%></Yymm13>
		<Total_Amt13><%=GapData(12,2)%></Total_Amt13>
		<Dedu_Amt13><%=GapData(12,3)%></Dedu_Amt13>
		<Jiguk_Date13><%=GapData(12,1)%></Jiguk_Date13>
		<Total_Amt><%=FormatNumber(Rs.Fields("Total_Amt").value,0)%></Total_Amt>
		<Dedu_Amt><%=FormatNumber(Rs.Fields("Dedu_Amt").value,0)%></Dedu_Amt>
		<Print_Date><%=Print_Date%></Print_Date>
	</Employee>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
