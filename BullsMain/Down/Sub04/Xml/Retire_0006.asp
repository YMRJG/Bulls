<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim	iLen,		i,				formulaName,	DataBase,		Tables
Dim	Table1,		ReportName,		Path,			Tax_Yymm,		Base_Ymd
Dim	Income_Kind,Fac_Code,		Kind

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Tax_Yymm = Request("Tax_Yymm")		'기준년월
Base_Ymd = Request("Base_Ymd")		'제출일자
Fac_Code = Request("Fac_Code")			'사업장구분

If Fac_Code = "" Then

	sDef = ""
	sDef = sDef & " Select"
	sDef = sDef & "      Bubin_Num "
	sDef = sDef & "     ,Regi_No "
	sDef = sDef & "     ,Address As Com_Addr "
	sDef = sDef & "     ,Com_Name "
	sDef = sDef & "     ,Boss_Name "
	sDef = sDef & "		,Com_Tel"
	sDef = sDef & " From "
	sDef = sDef & "         ASP_Common.dbo.TB7001 "
	sDef = sDef & " Where"
	sDef = sDef & "     Com_Code = '" & Com_Code & "'"
	
Else
	sDef = ""
	sDef = sDef & " Select"
	sDef = sDef & "      A.Bubin_Num "
	sDef = sDef & "     ,C.Fac_Regi_No   as Regi_No "
	sDef = sDef & "   	,C.Address		as Com_Addr "
	sDef = sDef & " 	,Case When IsNull(C.Fac_Front_Name,'') <> '' Then C.Fac_Front_Name 	Else A.Com_Name	 End as Com_Name "
	sDef = sDef & " 	,Case When IsNull(C.Fac_Boss_Name,'') <> ''  Then C.Fac_Boss_Name 	Else A.Boss_Name End as Boss_Name "
	sDef = sDef & "     ,A.Com_Tel"
	sDef = sDef & " From "
	sDef = sDef & "         ASP_Common.dbo.TB7001 A"
	sDef = sDef & "		Left Outer join "
	sDef = sDef & "			ASP_Common.dbo.TB7002 C"
	sDef = sDef & "		On A.Com_Code = C.Com_Code"
	sDef = sDef & " Where"
	sDef = sDef & "     A.Com_Code = '" & Com_Code & "'"
	sDef = sDef & "     and C.Fac_Code = '"& Fac_Code &"'"

End If
	
Set Rs = Dbcon.execute(sDef)

If Not(Rs.EOF or Rs.BOF) Then
	Bubin_Num = Rs("Bubin_Num")
	Regi_No = Rs("Regi_No")
	Com_Addr = Rs("Com_Addr")
	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Com_Tel = Rs("Com_Tel")
Else
	Bubin_Num = ""
	Regi_No = ""
	Com_Addr = ""
	Com_Name = ""
	Boss_Name = ""
	Com_Tel = ""
End If

Set Rs = Nothing

'*****************************************************************메인쿼리 시작***************************************************************

Kind = "퇴직소득"
		
sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			 Sum(A.Goout_Tax)		as Income "
sDef = sDef & "			,Sum(A.Goout_Jumin)		as Jumin "
sDef = sDef & "			,0						as Afdc "
sDef = sDef & "			,Sum(A.Goout_Pay)		as Tot_pay "
sDef = sDef & "			,Sum(Case When A.Com_Code = '" & Com_Code & "' Then 1 Else 0 End) 	As SheetNum	"
sDef = sDef & "	From "
sDef = sDef & "			("
sDef = sDef & "				Select	"
sDef = sDef & "						 A.Com_Code "
sDef = sDef & "						,A.Emp_No "
sDef = sDef & "						,A.Deci_Income							as Goout_Tax "
sDef = sDef & "						,A.Deci_Jumin							as Goout_Jumin "
sDef = sDef & "						,0										as Afdc "
sDef = sDef & "						,A.Gpay									as Goout_Pay"
sDef = sDef & "				From "
sDef = sDef & "						TB5001 A"
sDef = sDef & "						Left Outer Join TB1001 B "
sDef = sDef & "					On 	A.Com_Code = B.Com_Code"
sDef = sDef & "					And A.Emp_No = B.Emp_No"
sDef = sDef & "	 			Where "
sDef = sDef & "						A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "					And A.Tax_Yymm = '"& Tax_Yymm &"'"

If Fac_Code <> "" Then
	sDef = sDef & "				And B.Fac_Code = '"& Fac_Code &"'"
End If

sDef = sDef & "			) A"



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
	Income = Rs("Income")
	Jumin = Rs("Jumin")
	Afdc = Rs("Afdc")
	Tot_pay = Rs("Tot_pay")
	SheetNum = Rs("SheetNum")
Else
	Income = ""
	Jumin = ""
	Afdc = ""
	Tot_pay = ""
	SheetNum = ""
End If
%>
<root>
	<Total>
		<Regi_No><%=Regi_No%></Regi_No>
		<Bubin_Num><%=Bubin_Num%></Bubin_Num>
		<Com_Name><%=Com_Name%></Com_Name>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Com_Addr><%=Com_Addr%></Com_Addr>
		<Com_Tel><%=Com_Tel%></Com_Tel>
		<Base_Ymd><%=Base_Ymd%></Base_Ymd>
		<Kind><%=Kind%></Kind>
		<SheetNum><%=SheetNum%></SheetNum>
		<Tot_pay><%=Tot_pay%></Tot_pay>
		<Income><%=Income%></Income>
		<Afdc><%=Afdc%></Afdc>
		<Jumin><%=Jumin%></Jumin>
	</Total>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
