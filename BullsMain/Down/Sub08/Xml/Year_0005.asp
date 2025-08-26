<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Base_Ymd = Request("Base_Ymd")
Base_Year = Request("Base_Year")
Income_Kind = Request("Income_Kind")
Fac_Code = Request("Fac_Code")
Report_Gubun = Request("Report_PrintType")

If Base_Ymd = "" Then
	Base_Ymd = Left(Now(),10)
End If

If Fac_Code = "" Then

	sDef = ""
	sDef = sDef & " Select"
	sDef = sDef & "     	 Bubin_Num "
	sDef = sDef & "     	,Regi_No "
	sDef = sDef & "     	,Address As Com_Addr "
	sDef = sDef & "    		,Com_Name "
	sDef = sDef & "    		,Boss_Name "
	sDef = sDef & "			,Com_Tel "
	sDef = sDef & " From "
	sDef = sDef & "    		ASP_Common.dbo.TB7001 "
	sDef = sDef & " Where"
	sDef = sDef & "     	Com_Code = '" & Com_Code & "'"

Else
	sDef = ""
	sDef = sDef & " Select"
	sDef = sDef & "     	 A.Bubin_Num "
	sDef = sDef & "     	,C.Fac_Regi_No 	as Regi_No "
	sDef = sDef & "   		,C.Address 		as Com_Addr "
	sDef = sDef & " 		,Case When IsNull(C.Fac_Front_Name,'') <> '' Then C.Fac_Front_Name Else A.Com_Name End   as Com_Name "
	sDef = sDef & " 		,Case When IsNull(C.Fac_Boss_Name,'')  <> '' Then C.Fac_Boss_Name  Else A.Boss_Name End  as Boss_Name "
	sDef = sDef & "     	,A.Com_Tel"
	sDef = sDef & " From "
	sDef = sDef & " 		ASP_Common.dbo.TB7001 A"
	sDef = sDef & "			Left Outer join ASP_Common.dbo.TB7002 C"
	sDef = sDef & "		On A.Com_Code = C.Com_code"
	sDef = sDef & " Where"
	sDef = sDef & "     	A.Com_Code = '" & Com_Code & "'"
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

Select Case Report_Gubun
	Case "1"
	
		Kind = "근로소득"


		sDef = ""
		sDef = sDef & "	Select "
        sDef = sDef & "		 	 Sum(A.SheetNum) as SheetNum"
        sDef = sDef & "			,Count(*) as PersNum "
		sDef = sDef & " 		,Sum(A.Tot_Pay) 		as Tot_Pay"
        sDef = sDef & "		 	,Sum(A.Deci_Income) as Deci_Income"
        sDef = sDef & "		 	,Sum(A.Deci_Jumin) as Deci_Jumin"
        sDef = sDef & "		 	,0 as Deci_Law"
        sDef = sDef & "		 	,0 as Deci_Afdc"		
		
		sDef = sDef & "	From "
		sDef = sDef & "			("
		sDef = sDef & "				Select	"
		sDef = sDef & "							 Count(*) as SheetNum "
		sDef = sDef & "							,Sum(A.Deci_Income)	as Deci_Income "
		sDef = sDef & "							,Sum(A.Deci_Jumin)	as Deci_Jumin "
		sDef = sDef & "							,Sum(A.Deci_Afdc) 	as Deci_Afdc "
		sDef = sDef & "							,Sum(A.Taxa_Pay + A.All_TF_Amt)	as Tot_pay "
		sDef = sDef & "				 From "
		sDef = sDef & "							TB6002 A "
			
		sDef = sDef & "				 			Left Outer Join TB1001 B "
		sDef = sDef & "				 		On 	A.Com_Code= B.Com_Code"
		sDef = sDef & "				 		And A.Emp_No= B.Emp_No"
		sDef = sDef & "	 			Where "
		sDef = sDef & "							A.Com_Code = '" & Com_Code & "'"
		sDef = sDef & "						And A.Mid_Calcu_YN = 'Y' "
		sDef = sDef & " 					and	A.Esubmit = 'Y'"		
		sDef = sDef & "						And A.Tax_Yymm = '"& Tax_Yymm &"'"
		
		If Fac_Code <> "" Then
				sDef = sDef & "					and B.Fac_Code = '"& Fac_Code &"'"
		End If
		
		sDef = sDef & "	 			Group by "
		sDef = sDef & "							A.Com_Code,A.Emp_No"
		sDef = sDef & "			) A"

	Case "2"

		Kind = "퇴직소득"


		sDef = ""
		sDef = sDef & " Select"
        sDef = sDef & "		 	 Sum(A.SheetNum) as SheetNum"
        sDef = sDef & "			,Count(*) as PersNum "
		sDef = sDef & " 		,Sum(A.Gpay) 		as Tot_Pay"
        sDef = sDef & "		 	,Sum(A.Deci_Income) as Deci_Income"
        sDef = sDef & "		 	,Sum(A.Deci_Jumin) as Deci_Jumin"
        sDef = sDef & "		 	,0 as Deci_Law"
        sDef = sDef & "		 	,0 as Deci_Afdc"
		sDef = sDef & " From"
		sDef = sDef & " 		("
		sDef = sDef & " 		Select"
		sDef = sDef & " 				 Count(*) as  SheetNum "
		sDef = sDef & " 				,IsNull(Sum(A.Deci_Income),0) as Deci_Income "
		sDef = sDef & " 				,IsNull(Sum(A.Deci_Jumin),0) as Deci_Jumin "
		sDef = sDef & " 				,IsNull(Sum(A.Gpay),0) as Gpay "
		
		sDef = sDef & " 		From"
		sDef = sDef & " 				TB5001 A"
		sDef = sDef & " 				Left Outer Join TB1001 B"
		sDef = sDef & " 			On	A.Com_Code = B.Com_Code"
		sDef = sDef & " 			and	A.Emp_No = B.Emp_No"
		sDef = sDef & " 		Where"
		sDef = sDef & " 				A.Com_Code = '" & Com_Code & "'"
		sDef = sDef & " 			and	A.Esubmit = 'Y'"
		sDef = sDef & " 			and A.Base_Year Like '" & Base_Year & "%'"

		If Fac_Code <> "" Then
			sDef = sDef & "			and	B.Fac_Code = '" & Fac_Code & "'"
		End If
		
		sDef = sDef & " 		Group by"		
		sDef = sDef & " 					A.Emp_No"		

		sDef = sDef & " "
		sDef = sDef & " 		UNION All"
		sDef = sDef & " 		"
		sDef = sDef & " 		Select"
		sDef = sDef & " 				 Count(*) as  SheetNum "
		sDef = sDef & " 				,IsNull(Sum(Deci_Income),0) as Deci_Income "
		sDef = sDef & " 				,IsNull(Sum(Deci_Jumin),0) as Deci_Jumin "
		sDef = sDef & " 				,IsNull(Sum(All_Total),0) as Gpay "
		sDef = sDef & " 		From"
		sDef = sDef & " 				TB5030"
		sDef = sDef & " 		Where"
		sDef = sDef & " 				Com_Code = '" & Com_Code & "'"
		sDef = sDef & " 			and	Base_Year Like '" & Base_Year & "%'"
		If Fac_Code <> "" Then
			sDef = sDef & "			and	Fac_Code = '" & Fac_Code & "'"
		End If		
		sDef = sDef & " 		Group by"		
		sDef = sDef & " 					Jumin_No1 + Jumin_No2"		

		sDef = sDef & " 		) A"
		
	Case "3"
	
		Kind = "기타소득"

		sDef = ""
        sDef = sDef & "	Select "
        sDef = sDef & "		 	 Sum(SheetNum) as SheetNum"
        sDef = sDef & "			,Count(*) as PersNum "
        sDef = sDef & "		 	,Sum(Jiguk_Total) as Tot_Pay"
        sDef = sDef & "		 	,Sum(Deci_Income) as Deci_Income"
        sDef = sDef & "		 	,Sum(Deci_Jumin) as Deci_Jumin"
        sDef = sDef & "		 	,Sum(Deci_Law) as Deci_Law"
        sDef = sDef & "		 	,Sum(Deci_Afdc) as Deci_Afdc"
        sDef = sDef & "	From "
        sDef = sDef & "		( Select "
        sDef = sDef & "		 		 Count(*) as SheetNum "
        sDef = sDef & "		 		,Sum(Jiguk_Total)  as Jiguk_Total "
        sDef = sDef & "		 		,Sum(Deci_Income)  as Deci_Income "
        sDef = sDef & "		 		,Sum(Deci_Jumin) as Deci_Jumin "
        sDef = sDef & "		 		,Sum(Deci_Law) as Deci_Law "
        sDef = sDef & "		 		,Sum(Deci_Afdc) as Deci_Afdc "
        sDef = sDef & "		 From "
        sDef = sDef & "		 		TB2211 "
        sDef = sDef & "		 Where "
        sDef = sDef & "					Com_Code = '"& Com_Code &"'"
'		sDef = sDef & "				and Jiguk_Date Like '"& Base_Year &"%'"
		sDef = sDef & "				and Base_Yymm Like '"& Base_Year &"%'"
		If Fac_Code <> "" Then
			sDef = sDef & "			and	Fac_Code = '" & Fac_Code & "'"
		End If
        sDef = sDef & "		Group by "
        sDef = sDef & "				Jumin_No1 + Jumin_No2 ) A "
	
	Case "4"
		Kind = "사업소득"

		sDef = ""
        sDef = sDef & "	Select "
        sDef = sDef & "		 	 Sum(SheetNum) as SheetNum"
        sDef = sDef & "			,Count(*) as PersNum "
        sDef = sDef & "		 	,Sum(Jiguk_Total) as Tot_Pay"
        sDef = sDef & "		 	,Sum(Deci_Income) as Deci_Income"
        sDef = sDef & "		 	,Sum(Deci_Jumin) as Deci_Jumin"
        sDef = sDef & "		 	,Sum(Deci_Law) as Deci_Law"
        sDef = sDef & "		 	,Sum(Deci_Afdc) as Deci_Afdc"
        sDef = sDef & "	From "
        sDef = sDef & "		( Select "
        sDef = sDef & "		 		 Count(*) as SheetNum "
        sDef = sDef & "		 		,Sum(Jiguk_Total)  as Jiguk_Total "
        sDef = sDef & "		 		,Sum(Deci_Income)  as Deci_Income "
        sDef = sDef & "		 		,Sum(Deci_Jumin) as Deci_Jumin "
        sDef = sDef & "		 		,0 as Deci_Law "
        sDef = sDef & "		 		,0 as Deci_Afdc "
        sDef = sDef & "		 From "
        sDef = sDef & "		 		TB2212 "
        sDef = sDef & "		 Where "
        sDef = sDef & "					Com_Code = '"& Com_Code &"'"
'		sDef = sDef & "				and Jiguk_Date Like '"& Base_Year &"%'"
		sDef = sDef & "				and Base_Yymm Like '"& Base_Year &"%'"
		If Fac_Code <> "" Then
			sDef = sDef & "			and	Fac_Code = '" & Fac_Code & "'"
		End If
        sDef = sDef & "		Group by "
        sDef = sDef & "				Jumin_No1 + Jumin_No2 ) A "

End Select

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
	SheetNum = Rs("SheetNum")
	PersNum = Rs("PersNum")
	Tot_pay = Rs("Tot_pay")
	Income = Rs("Deci_Income")
	Jumin = Rs("Deci_Jumin")
	Law = Rs("Deci_Law")
	Afdc = Rs("Deci_Afdc")
Else
	SheetNum = 0
	PersNum = 0	
	Tot_pay = 0
	Income = 0
	Jumin = 0
	Afdc = 0
	Law = 0
End If
%>
<root>
	<Total>
		<Regi_No><%=Regi_No%></Regi_No>
		<Bubin_Num><%=Bubin_Num%></Bubin_Num>
		<Com_Name><%="<![CDATA[" & Com_Name & "]]>"%></Com_Name>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Com_Addr><%=Com_Addr%></Com_Addr>
		<Com_Tel><%=Com_Tel%></Com_Tel>
		<Base_Ymd><%=Base_Ymd%></Base_Ymd>
		<Kind><%=Kind%></Kind>
		<SheetNum><%=SheetNum%></SheetNum>
		<PersNum><%=PersNum%></PersNum>
		<Tot_pay><%=Tot_pay%></Tot_pay>
		<Income><%=Income%></Income>
		<Law><%=Law%></Law>
		<Afdc><%=Afdc%></Afdc>
		<Jumin><%=Jumin%></Jumin>
	</Total>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
