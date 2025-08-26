<%
'Option Explicit
%>
<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Base_Ymd = Request("Base_Ymd")
Base_Year = Request("Base_Year")
Goout = Request("Goout")

If Base_Ymd = "" Then
	Base_Ymd = Left(Now(),10)
End If

Fac_Code = Request("Fac_Code")

If Fac_Code = "" Then
	sDef = ""
	sDef = sDef & " Select"
	sDef = sDef & "    		 Bubin_Num "
	sDef = sDef & "    		,Regi_No "
	sDef = sDef & "     	,Address As Com_Addr "
	sDef = sDef & "     	,Com_Name "
	sDef = sDef & "     	,Boss_Name "
	sDef = sDef & "			,Com_Tel "
	sDef = sDef & " From "
	sDef = sDef & "     	ASP_Common.dbo.TB7001 "
	sDef = sDef & " Where"
	sDef = sDef & "     Com_Code = '" & Com_Code & "'"
Else
	sDef = ""
	sDef = sDef & " Select"
	sDef = sDef & "     	 A.Bubin_Num "
	sDef = sDef & "     	,C.Fac_Regi_No            		as Regi_No "
	sDef = sDef & "   		,C.Address						as Com_Addr "
	sDef = sDef & " 		,Case When IsNull(C.Fac_Front_Name,'') <> '' Then C.Fac_Front_Name 	Else A.Com_Name  End  as Com_Name "
	sDef = sDef & " 		,Case When IsNull(C.Fac_Boss_Name,'') <> ''  Then C.Fac_Boss_Name 	Else A.Boss_Name End  as Boss_Name "
	sDef = sDef & "     	,A.Com_Tel "
	sDef = sDef & " From "
	sDef = sDef & " 		ASP_Common.dbo.TB7001 A"
	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7002 C"
	sDef = sDef & "		On 	A.Com_Code = C.Com_Code"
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

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & " 		 Sum(A.SheetNum)			as SheetNum "
	sDef = sDef & " 		,Sum(A.Tot_Pay)				as Tot_Pay "
	sDef = sDef & " 		,Sum(A.TaxFree_Count)		as TaxFree_Count "
	sDef = sDef & " 		,Sum(A.TaxFree_Tot)			as TaxFree_Tot "
	sDef = sDef & " 		,Sum(A.Medi_Count)			as Medi_Count "
	sDef = sDef & " 		,Sum(A.Medi_Cost)			as Medi_Cost "
	sDef = sDef & " 		,Sum(A.Donation_Count)		as Donation_Count "
	sDef = sDef & " 		,Sum(A.Donation_Cost)		as Donation_Cost "
	sDef = sDef & " 		,Sum(A.Deci_Income)			as Deci_Income "
	sDef = sDef & " 		,Sum(A.Bef_Income)			as Bef_Income "
	sDef = sDef & " 		,Sum(A.Paid_Income)			as Paid_Income "
	sDef = sDef & " 		,Sum(A.Bal_Income_P)		as Bal_Income_P "
	sDef = sDef & " 		,Sum(A.Bal_Income_M)		as Bal_Income_M "
	sDef = sDef & " 		,Sum(A.Result_Income)		as Result_Income "
	sDef = sDef & " From "
	sDef = sDef & " 		( "
	sDef = sDef & " 			Select "
	sDef = sDef & " 					 A.Com_Code														as Com_Code "
	sDef = sDef & " 					,Substring(A.Base_Year,1,4)												as Base_Year "
	sDef = sDef & " 					,Sum(Case When A.Com_Code = '"& Com_Code &"' Then 1 Else 0 End) as SheetNum "
'	sDef = sDef & " 					,Sum(A.Tot_Amt) + Sum(A.All_TF_Amt)								as Tot_Pay "
	sDef = sDef & " 					,Sum(Case When A.Frgn_SingleRate = '1' Then A.Tot_Amt + A.All_TF_Amt Else A.Taxa_pay + A.All_TF_Amt End)	as Tot_Pay"
	sDef = sDef & " 					,Sum(Case When A.All_TF_Amt-ISNULL(A.D_ETC_TF_AMT,0) > 0 Then 1 Else 0 End) 				as TaxFree_Count "
	sDef = sDef & " 					,Sum(A.All_TF_Amt-ISNULL(A.D_ETC_TF_AMT,0))												as TaxFree_Tot "
	sDef = sDef & " 					,Sum(Case When A.Medi_Cost > 0 Then 1 Else 0 End)				as Medi_Count "
	sDef = sDef & " 					,Sum(A.Medi_Cost)												as Medi_Cost "
	sDef = sDef & " 					,Sum(Case When A.Donation > 0 Then 1 Else 0 End)				as Donation_Count "
	sDef = sDef & " 					,Sum(A.Donation)												as Donation_Cost "
	sDef = sDef & " 					,Sum(A.Deci_Income)												as Deci_Income "
	sDef = sDef & " 					,Sum(A.Bef_Income)												as Bef_Income "
	sDef = sDef & " 					,Sum(A.Paid_Income)												as Paid_Income "
	sDef = sDef & " 					,Sum(Case When A.Bal_Income > 0 Then A.Bal_Income Else 0 End)	as Bal_Income_P "
	sDef = sDef & " 					,ABS(Sum(Case When A.Bal_Income < 0 Then A.Bal_Income Else 0 End))	as Bal_Income_M "
	sDef = sDef & " 					,Sum(Case When A.Bal_Income > 0 Then A.Bal_Income Else 0 End) + "
	sDef = sDef & " 					 Sum(Case When A.Bal_Income < 0 Then A.Bal_Income Else 0 End)	as Result_Income	 "
	sDef = sDef & " 			From "
	sDef = sDef & " 					TB6002 A "
	sDef = sDef & "						Left Outer Join TB1001 B"
	sDef = sDef & "					On 	A.Com_Code = B.Com_Code"
	sDef = sDef & "					and A.Emp_No = B.Emp_No"
	sDef = sDef & "  			Where "
	sDef = sDef & " 					A.Com_Code = '"& Com_Code &"' "
	sDef = sDef & " 				and A.Base_Year Like '"& Base_Year &"%' "
	sDef = sDef & "						and (Case When  A.Mid_Calcu_Yn = 'Y' Then  A.ESubmit Else Replace(IsNull(A.ESubmit,''),'N','') End ) = (Case When A.Mid_Calcu_Yn = 'Y' Then 'Y' Else '' End)"
	
	IF Fac_Code <> "" Then
		sDef = sDef & "				and A.Fac_Code = '"& Fac_Code &"'"
	End IF
	
	sDef = sDef & " 			Group by  "
	sDef = sDef & " 					A.Com_Code	,Substring(A.Base_Year,1,4) "
	
	sDef = sDef & "				Union "

	sDef = sDef & " 			Select "
	sDef = sDef & " 					 A.Com_Code														as Com_Code "
	sDef = sDef & " 					,A.Base_Year													as Base_Year "
	sDef = sDef & " 					,Sum(Case When A.Com_Code = '"& Com_Code &"' Then 1 Else 0 End) as SheetNum "
'	sDef = sDef & " 					,Sum(A.Tot_Amt) + Sum(A.All_TF_Amt)								as Tot_Pay "
	sDef = sDef & " 					,Sum(Case When A.Frgn_SingleRate = '1' Then A.Tot_Amt + A.All_TF_Amt Else A.Taxa_pay + A.All_TF_Amt End)	as Tot_Pay"
	sDef = sDef & " 					,Sum(Case When A.All_TF_Amt > 0 Then 1 Else 0 End) 				as TaxFree_Count "
	sDef = sDef & " 					,Sum(A.All_TF_Amt)												as TaxFree_Tot "
	sDef = sDef & " 					,Sum(Case When A.Medi_Cost > 0 Then 1 Else 0 End)				as Medi_Count "
	sDef = sDef & " 					,Sum(A.Medi_Cost)												as Medi_Cost "
	sDef = sDef & " 					,Sum(Case When A.Donation > 0 Then 1 Else 0 End)				as Donation_Count "
	sDef = sDef & " 					,Sum(A.Donation)												as Donation_Cost "
	sDef = sDef & " 					,Sum(A.Deci_Income)												as Deci_Income "
	sDef = sDef & " 					,Sum(A.Bef_Income)												as Bef_Income "
	sDef = sDef & " 					,Sum(A.Paid_Income)												as Paid_Income "
	sDef = sDef & " 					,Sum(Case When A.Bal_Income > 0 Then A.Bal_Income Else 0 End)	as Bal_Income_P "
	sDef = sDef & " 					,ABS(Sum(Case When A.Bal_Income < 0 Then A.Bal_Income Else 0 End))	as Bal_Income_M "
	sDef = sDef & " 					,Sum(Case When A.Bal_Income > 0 Then A.Bal_Income Else 0 End) + "
	sDef = sDef & " 					 Sum(Case When A.Bal_Income < 0 Then A.Bal_Income Else 0 End)	as Result_Income	 "
	sDef = sDef & " 			From "
	sDef = sDef & " 					TB6020 A "
	sDef = sDef & "  			Where "
	sDef = sDef & " 					A.Com_Code = '"& Com_Code &"' "
	sDef = sDef & " 				and A.Base_Year Like '"& Base_Year &"%'"

	IF Fac_Code <> "" Then
		sDef = sDef & "				and (CASE WHEN ISNULL(A.Fac_Code,'') = '' THEN 'A001' ELSE A.Fac_Code END) = '"& Fac_Code &"'"
	End IF	

	sDef = sDef & " 			Group by "
	sDef = sDef & " 					A.Com_Code	,A.Base_Year "

	sDef = sDef & " 		) A "
	sDef = sDef & " Group By "
	sDef = sDef & " 		A.Com_Code	,A.Base_Year "

'*****************************************************************메인쿼리 끝***************************************************************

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
	Tot_Pay = Rs("Tot_Pay")
	TaxFree_Count = Rs("TaxFree_Count")
	TaxFree_Tot = Rs("TaxFree_Tot")
	Medi_Count = Rs("Medi_Count")
	Medi_Cost = Rs("Medi_Cost")
	Donation_Count = Rs("Donation_Count")
	Donation_Cost = Rs("Donation_Cost")
	Deci_Income = Rs("Deci_Income")
	Bef_Income = Rs("Bef_Income")
	Paid_Income = Rs("Paid_Income")
	Bal_Income_P = Rs("Bal_Income_P")
	Bal_Income_M = Rs("Bal_Income_M")
	Result_Income = Rs("Result_Income")
Else
	SheetNum = ""
	Tot_Pay = ""
	TaxFree_Count = ""
	TaxFree_Tot = ""
	Medi_Count = ""
	Medi_Cost = ""
	Donation_Count = ""
	Donation_Cost = ""
	Deci_Income = ""
	Bef_Income = ""
	Paid_Income = ""
	Bal_Income_P = ""
	Bal_Income_M = ""
	Result_Income = ""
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
		<SheetNum><%=SheetNum%></SheetNum>
		<Tot_Pay><%=Tot_Pay%></Tot_Pay>
		<TaxFree_Count><%=TaxFree_Count%></TaxFree_Count>
		<TaxFree_Tot><%=TaxFree_Tot%></TaxFree_Tot>
		<Medi_Count><%=Medi_Count%></Medi_Count>
		<Medi_Cost><%=Medi_Cost%></Medi_Cost>
		<Donation_Count><%=Donation_Count%></Donation_Count>
		<Donation_Cost><%=Donation_Cost%></Donation_Cost>
		<Deci_Income><%=Deci_Income%></Deci_Income>
		<Bef_Income><%=Bef_Income%></Bef_Income>
		<Paid_Income><%=Paid_Income%></Paid_Income>
		<Bal_Income_P><%=Bal_Income_P%></Bal_Income_P>
		<Bal_Income_M><%=Bal_Income_M%></Bal_Income_M>
		<Result_Income><%=Result_Income%></Result_Income>
	</Total>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
