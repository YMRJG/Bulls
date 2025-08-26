<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Emp_No = Request("Emp_No")
Base_Yymm = Request("Base_Yymm")
Print_Date = Trim(Request("Print_Date"))
If Request("Rcpt_Gubun") = "A001" Then
	Rcpt_Gubun = "( 발행자 보고용 )" 
ElseIf Request("Rcpt_Gubun") = "A002" Then
	Rcpt_Gubun = "( 소득자 보관용 )"
ElseIf Request("Rcpt_Gubun") = "A003" Then
	Rcpt_Gubun = "( 발행자 보관용 )"
End If

WDate = Year(now) & " 년    " & Month(Now) & " 월    " & Day(Now) & " 일 "

sDef = ""
sDef = sDef & " Select"
sDef = sDef & "     A.Bubin_Num,"
sDef = sDef & "     Case When C.Fac_Regi_No='' Then A.Regi_No Else C.Fac_Regi_No End  as Regi_No,"
sDef = sDef & "   	C.Address						as Fac_Addr,"
sDef = sDef & "     Case When C.Fac_Front_Name ='' Then A.Com_Name Else C.Fac_Front_Name End as Com_Name,"
sDef = sDef & "     A.Boss_Name         			as Boss_Name"'
sDef = sDef & " From "
sDef = sDef & "     ASP_Common.dbo.TB7001 A"

sDef = sDef & "		Left Outer join TB1001 B"
sDef = sDef & "	On  A.Com_Code = B.Com_Code"

sDef = sDef & "		Left Outer Join ASP_Common.dbo.TB7002 C"
sDef = sDef & "	On  A.Com_Code = C.Com_Code"
sDef = sDef & "	And B.Fac_Code = C.Fac_Code"
	
sDef = sDef & " Where"
sDef = sDef & "     A.Com_Code = '" & Com_Code & "'"
sDef = sDef & " And B.Emp_No = '" & Emp_No & "'"

Set Rs = Dbcon.Execute(sDef)

If Not Rs.BOF And Not Rs.EOF Then
	Bubin_Num = Rs("Bubin_Num")
	Regi_No = Rs("Regi_No")
	Fac_Addr = Rs("Fac_Addr")
	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
Else
	Bubin_Num = ""
	Regi_No = ""
	Fac_Addr = ""
	Com_Name = ""
	Boss_Name = ""
End If

'*****************************************************************메인쿼리 시작 ***************************************************************

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "		B.K_Name,"
	sDef = sDef & "		B.Jumin_No1 + '-' +  B.Jumin_No2 as Jumin_No,"
	sDef = sDef & "		B.Address,"
	sDef = sDef & "		A.Enter_Date,"
	sDef = sDef & "		A.Retire_Date,"
	sDef = sDef & "		Left(A.Base_Yymm,4),"
	sDef = sDef & "		A.Now_All_pay,"
	sDef = sDef & "		A.Now_All_Bonus,"
	sDef = sDef & "		A.Now_Allow_Bonus,"
	sDef = sDef & "		A.Now_All_Amt,"
	sDef = sDef & "		A.All_Pay,"
	sDef = sDef & "		A.All_Bonus,"
	sDef = sDef & "		A.Allow_Bonus,"
	sDef = sDef & "		A.Tot_Amt,"
	sDef = sDef & "		A.Frgn_TF_Amt,"
	sDef = sDef & "		A.Ngt_Wrk_TF_Amt,"
	sDef = sDef & "		A.Etc_TF_Amt,"
	sDef = sDef & "		A.All_TF_Amt,"
	sDef = sDef & "		A.Taxa_Pay,"
	sDef = sDef & "		A.Work_Dedu,"
	sDef = sDef & "		A.Taxa_Work_Amt,"
	sDef = sDef & "		A.Me_Dedu,"
	sDef = sDef & "		A.Wife_Dedu,"
	sDef = sDef & "		A.Family_Dedu,"
	sDef = sDef & "		A.Basic_Dedu,"
	sDef = sDef & "		A.Old_Dedu,"
	sDef = sDef & "		A.Handicap_Dedu,"
	sDef = sDef & "		A.woman_Dedu,"
	sDef = sDef & "		A.Bringup_Dedu,"
	sDef = sDef & "		A.Minor_Dedu,"
	sDef = sDef & "		A.Insu_Tot,"
	sDef = sDef & "		A.Medi_Cost,"
	sDef = sDef & "		A.Educ_Cost,"
	sDef = sDef & "		A.House_Dedu,"
	sDef = sDef & "		A.Donation,"
	sDef = sDef & "		A.MarryCost,"
	sDef = sDef & "		A.Stan_Dedu,"
	sDef = sDef & "		A.Spec_Dedu,"
	sDef = sDef & "		A.K_Annuity,"
	sDef = sDef & "		A.Chagam_Amt,"
	sDef = sDef & "		A.P_Annuity,"
	sDef = sDef & "		A.Annuity,"
	sDef = sDef & "		A.Invest_Amt,"
	sDef = sDef & "		A.Credit_Card,"
	sDef = sDef & "		A.Mycom_Stock_Dedu,"
	sDef = sDef & "		A.Foreign_Work_Dedu,"
	sDef = sDef & "		A.Tax_Standard,"
	sDef = sDef & "		A.Calcu_Tax,"
	sDef = sDef & "		A.Work_Tax_Dedu,"
	sDef = sDef & "		A.Long_Stock_Save,"
	sDef = sDef & "		A.Tax_Johap_Dedu,"
	sDef = sDef & "		A.House_Interest,"
	sDef = sDef & "		A.Foreign_Paid,"
	sDef = sDef & "		A.Tot_Tax_Dedu,"
	sDef = sDef & "		A.Income_Law,"
	sDef = sDef & "		A.Jo_Spec_Law,"
	sDef = sDef & "		A.Tot_Law_Dedu,"
	sDef = sDef & "		A.Deci_Income,"
	sDef = sDef & "		A.Deci_Afdc,"
	sDef = sDef & "		A.Deci_Jumin,"
	sDef = sDef & "		A.Tot_Deci_Tax,"
	sDef = sDef & "		A.Bef_Income,"
	sDef = sDef & "		A.Bef_Afdc,"
	sDef = sDef & "		A.Bef_Jumin,"
	sDef = sDef & "		A.Tot_Bef_Tax,"
	sDef = sDef & "		A.Paid_Income,"
	sDef = sDef & "		A.Paid_Afdc,"
	sDef = sDef & "		A.Paid_Jumin,"
	sDef = sDef & "		A.Tot_Paid_Tax,"
	sDef = sDef & "		A.Bal_Income,"
	sDef = sDef & "		A.Bal_Afdc,"
	sDef = sDef & "		A.Bal_Jumin,"
	sDef = sDef & "		A.Tot_Bal_Tax,"
	sDef = sDef & "		A.Cust_Name1,"
	sDef = sDef & "		A.Cust_Code1,"
	sDef = sDef & "		A.Old_All_Pay1,"
	sDef = sDef & "		A.Old_All_Bonus1,"
	sDef = sDef & "		A.Old_Allow_Bonus1,"
	sDef = sDef & "		A.Old_All_Amt1,"
	sDef = sDef & "		A.Cust_Name2,"
	sDef = sDef & "		A.Cust_Code2,"
	sDef = sDef & "		A.Old_All_Pay2,"
	sDef = sDef & "		A.Old_All_Bonus2,"
	sDef = sDef & "		A.Old_Allow_Bonus2,"
	sDef = sDef & "		A.Old_All_Amt2"
	sDef = sDef & " From "
	sDef = sDef & "		TB5005 a "
	sDef = sDef & "			Left Outer Join "
	sDef = sDef & "		TB1001 B "
	sDef = sDef & "         	On A.Com_Code=B.Com_Code "
	sDef = sDef & "	 			and A.Emp_No=B.Emp_No "
	sDef = sDef & " Where "
	sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
	sDef = sDef & "		And A.Base_Yymm = '"& Base_Yymm &"'"
	sDef = sDef & "		And A.Emp_No = '"& Emp_No &"'"
	sDef = sDef & "	Order by "
	sDef = sDef & "		A.Base_Yymm	,A.Emp_NO"	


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
If Not (Rs.EOF or Rs.BOF) Then
	K_Name = Rs("K_Name")
	Jumin_No = Rs("Jumin_No")
	Address = Rs("Address")
	Enter_Date = Rs("Enter_Date")
	Retire_Date = Rs("Retire_Date")
	Now_All_pay = Rs("Now_All_pay")
	Now_All_Bonus = Rs("Now_All_Bonus")
	Now_Allow_Bonus = Rs("Now_Allow_Bonus")
	Now_All_Amt = Rs("Now_All_Amt")
	All_Pay = Rs("All_Pay")
	All_Bonus = Rs("All_Bonus")
	Allow_Bonus = Rs("Allow_Bonus")
	Tot_Amt = Rs("Tot_Amt")
	Frgn_TF_Amt = Rs("Frgn_TF_Amt")
	Ngt_Wrk_TF_Amt = Rs("Ngt_Wrk_TF_Amt")
	Etc_TF_Amt = Rs("Etc_TF_Amt")
	All_TF_Amt = Rs("All_TF_Amt")
	Taxa_Pay = Rs("Taxa_Pay")
	Work_Dedu = Rs("Work_Dedu")
	Taxa_Work_Amt = Rs("Taxa_Work_Amt")
	Me_Dedu = Rs("Me_Dedu")
	Wife_Dedu = Rs("Wife_Dedu")
	Family_Dedu = Rs("Family_Dedu")
	Basic_Dedu = Rs("Basic_Dedu")
	Old_Dedu = Rs("Old_Dedu")
	Handicap_Dedu = Rs("Handicap_Dedu")
	Woman_Dedu = Rs("Woman_Dedu")
	Bringup_Dedu = Rs("Bringup_Dedu")
	Minor_Dedu = Rs("Minor_Dedu")
	Insu_Tot = Rs("Insu_Tot")
	Medi_Cost = Rs("Medi_Cost")
	Educ_Cost = Rs("Educ_Cost")
	House_Dedu = Rs("House_Dedu")
	Donation = Rs("Donation")
	MarryCost = Rs("MarryCost")
	Stan_Dedu = Rs("Stan_Dedu")
	Spec_Dedu = Rs("Spec_Dedu")
	K_Annuity = Rs("K_Annuity")
	Chagam_Amt = Rs("Chagam_Amt")
	P_Annuity = Rs("P_Annuity")
	Annuity = Rs("Annuity")
	Invest_Amt = Rs("Invest_Amt")
	Credit_Card = Rs("Credit_Card")
	Mycom_Stock_Dedu = Rs("Mycom_Stock_Dedu")
	Foreign_Work_Dedu = Rs("Foreign_Work_Dedu")
	Tax_Standard = Rs("Tax_Standard")
	Calcu_Tax = Rs("Calcu_Tax")
	Work_Tax_Dedu = Rs("Work_Tax_Dedu")
	Long_Stock_Save = Rs("Long_Stock_Save")
	Tax_Johap_Dedu = Rs("Tax_Johap_Dedu")
	House_Interest = Rs("House_Interest")
	Foreign_Paid = Rs("Foreign_Paid")
	Tot_Tax_Dedu = Rs("Tot_Tax_Dedu")
	Income_Law = Rs("Income_Law")
	Jo_Spec_Law = Rs("Jo_Spec_Law")
	Tot_Law_Dedu = Rs("Tot_Law_Dedu")
	Deci_Income = Rs("Deci_Income")
	Deci_Afdc = Rs("Deci_Afdc")
	Deci_Jumin = Rs("Deci_Jumin")
	Tot_Deci_Tax = Rs("Tot_Deci_Tax")
	Bef_Income = Rs("Bef_Income")
	Bef_Afdc = Rs("Bef_Afdc")
	Bef_Jumin = Rs("Bef_Jumin")
	Tot_Bef_Tax = Rs("Tot_Bef_Tax")
	Paid_Income = Rs("Paid_Income")
	Paid_Afdc = Rs("Paid_Afdc")
	Paid_Jumin = Rs("Paid_Jumin")
	Tot_Paid_Tax = Rs("Tot_Paid_Tax")
	Bal_Income = Rs("Bal_Income")
	Bal_Afdc = Rs("Bal_Afdc")
	Bal_Jumin = Rs("Bal_Jumin")
	Tot_Bal_Tax = Rs("Tot_Bal_Tax")
	Cust_Name1 = Rs("Cust_Name1")
	Cust_Code1 = Rs("Cust_Code1")
	Old_All_Pay1 = Rs("Old_All_Pay1")
	Old_All_Bonus1 = Rs("Old_All_Bonus1")
	Old_Allow_Bonus1 = Rs("Old_Allow_Bonus1")
	Old_All_Amt1 = Rs("Old_All_Amt1")
	Cust_Name2 = Rs("Cust_Name2")
	Cust_Code2 = Rs("Cust_Code2")
	Old_All_Pay2 = Rs("Old_All_Pay2")
	Old_All_Bonus2 = Rs("Old_All_Bonus2")
	Old_Allow_Bonus2 = Rs("Old_Allow_Bonus2")
	Old_All_Amt2 = Rs("Old_All_Amt2")
	
	Jt_Income_Dedu_Sum = CDbl(P_Annuity) + CDbl(Annuity) + CDbl(Invest_Amt) + CDbl(Credit_Card) + CDbl(Mycom_Stock_Dedu) + CDbl(Foreign_Work_Dedu)

	If Left(Retire_Date,4) = Left(Enter_Date,4) Then
		ReturnDate = Left(Enter_Date,4) & "년" & Mid(Enter_Date,6,2) & "월" & Right(Enter_Date,2) & "일부터    " & Left(Retire_Date,4) & "년" & Mid(Retire_Date,6,2) & "월" & Right(Retire_Date,2) & "일까지"
	Else
		ReturnDate = Left(Retire_Date,4) & "년01월01일부터    " & Left(Retire_Date,4) & "년" & Mid(Retire_Date,6,2) & "월" & Right(Retire_Date,2) & "일" & "까지"
	End If
Else
	K_Name = ""
	Jumin_No = ""
	Address = ""
	Enter_Date = ""	
	Retire_Date = ""
	Base_Yymm = ""
	Now_All_pay = ""
	Now_All_Bonus = ""
	Now_Allow_Bonus = ""
	Now_All_Amt = ""
	All_Pay = ""
	All_Bonus = ""
	Allow_Bonus = ""
	Tot_Amt = ""
	Frgn_TF_Amt = ""
	Ngt_Wrk_TF_Amt = ""
	Etc_TF_Amt = ""
	All_TF_Amt = ""
	Taxa_Pay = ""
	Work_Dedu = ""
	Taxa_Work_Amt = ""
	Me_Dedu = ""
	Wife_Dedu = ""
	Family_Dedu = ""
	Basic_Dedu = ""
	Old_Dedu = ""
	Handicap_Dedu = ""
	Woman_Dedu = ""
	Bringup_Dedu = ""
	Minor_Dedu = ""
	Insu_Tot = ""
	Medi_Cost = ""
	Educ_Cost = ""
	House_Dedu = ""
	Donation = ""
	MarryCost = ""
	Stan_Dedu = ""
	Spec_Dedu = ""
	K_Annuity = ""
	Chagam_Amt = ""
	P_Annuity = ""
	Annuity = ""
	Invest_Amt = ""
	Credit_Card = ""
	Mycom_Stock_Dedu = ""
	Foreign_Work_Dedu = ""
	Tax_Standard = ""
	Calcu_Tax = ""
	Work_Tax_Dedu = ""
	Long_Stock_Save = ""
	Tax_Johap_Dedu = ""
	House_Interest = ""
	Foreign_Paid = ""
	Tot_Tax_Dedu = ""
	Income_Law = ""
	Jo_Spec_Law = ""
	Tot_Law_Dedu = ""
	Deci_Income = ""
	Deci_Afdc = ""
	Deci_Jumin = ""
	Tot_Deci_Tax = ""
	Bef_Income = ""
	Bef_Afdc = ""
	Bef_Jumin = ""
	Tot_Bef_Tax = ""
	Paid_Income = ""
	Paid_Afdc = ""
	Paid_Jumin = ""
	Tot_Paid_Tax = ""
	Bal_Income = ""
	Bal_Afdc = ""
	Bal_Jumin = ""
	Tot_Bal_Tax = ""
	Cust_Name1 = ""
	Cust_Code1 = ""
	Old_All_Pay1 = ""
	Old_All_Bonus1 = ""
	Old_Allow_Bonus1 = ""
	Old_All_Amt1 = ""
	Cust_Name2 = ""
	Cust_Code2 = ""
	Old_All_Pay2 = ""
	Old_All_Bonus2 = ""
	Old_Allow_Bonus2 = ""
	Old_All_Amt2 = ""
	
End If
%>
<root>
	<Rcpt_Gubun><%=Rcpt_Gubun%></Rcpt_Gubun>
	<Bubin_Num><%=Bubin_Num%></Bubin_Num>
	<Regi_No><%=Regi_No%></Regi_No>
	<Fac_Addr><%=Fac_Addr%></Fac_Addr>
	<Com_Name><%=Com_Name%></Com_Name>
	<Boss_Name><%=Boss_Name%></Boss_Name>
	<Date><%=WDate%></Date>
	<Taxman><%=Com_Name&"   "&Boss_Name%></Taxman>
	<Emp_List>
		<K_Name><%=K_Name%></K_Name>
		<Jumin_No><%=Jumin_No%></Jumin_No>
		<Address><%=Address%></Address>
		<ReturnDate><%=ReturnDate%></ReturnDate>
		<Base_Yymm><%=Base_Yymm%></Base_Yymm>
		<Now_All_pay><%=Now_All_pay%></Now_All_pay>
		<Now_All_Bonus><%=Now_All_Bonus%></Now_All_Bonus>
		<Now_Allow_Bonus><%=Now_Allow_Bonus%></Now_Allow_Bonus>
		<Now_All_Amt><%=Now_All_Amt%></Now_All_Amt>
		<All_Pay><%=All_Pay%></All_Pay>
		<All_Bonus><%=All_Bonus%></All_Bonus>
		<Allow_Bonus><%=Allow_Bonus%></Allow_Bonus>
		<Tot_Amt><%=Tot_Amt%></Tot_Amt>
		<Frgn_TF_Amt><%=Frgn_TF_Amt%></Frgn_TF_Amt>
		<Ngt_Wrk_TF_Amt><%=Ngt_Wrk_TF_Amt%></Ngt_Wrk_TF_Amt>
		<Etc_TF_Amt><%=Etc_TF_Amt%></Etc_TF_Amt>
		<All_TF_Amt><%=All_TF_Amt%></All_TF_Amt>
		<Taxa_Pay><%=Taxa_Pay%></Taxa_Pay>
		<Work_Dedu><%=Work_Dedu%></Work_Dedu>
		<Taxa_Work_Amt><%=Taxa_Work_Amt%></Taxa_Work_Amt>
		<Me_Dedu><%=Me_Dedu%></Me_Dedu>
		<Wife_Dedu><%=Wife_Dedu%></Wife_Dedu>
		<Family_Dedu><%=Family_Dedu%></Family_Dedu>
		<Basic_Dedu><%=Basic_Dedu%></Basic_Dedu>
		<Old_Dedu><%=Old_Dedu%></Old_Dedu>
		<Handicap_Dedu><%=Handicap_Dedu%></Handicap_Dedu>
		<Woman_Dedu><%=Woman_Dedu%></Woman_Dedu>
		<Bringup_Dedu><%=Bringup_Dedu%></Bringup_Dedu>
		<Minor_Dedu><%=Minor_Dedu%></Minor_Dedu>
		<Insu_Tot><%=Insu_Tot%></Insu_Tot>
		<Medi_Cost><%=Medi_Cost%></Medi_Cost>
		<Educ_Cost><%=Educ_Cost%></Educ_Cost>
		<House_Dedu><%=House_Dedu%></House_Dedu>
		<Donation><%=Donation%></Donation>
		<MarryCost><%=MarryCost%></MarryCost>
		<Stan_Dedu><%=Stan_Dedu%></Stan_Dedu>
		<Spec_Dedu><%=Spec_Dedu%></Spec_Dedu>
		<K_Annuity><%=K_Annuity%></K_Annuity>
		<Chagam_Amt><%=Chagam_Amt%></Chagam_Amt>
		<P_Annuity><%=P_Annuity%></P_Annuity>
		<Annuity><%=Annuity%></Annuity>
		<Invest_Amt><%=Invest_Amt%></Invest_Amt>
		<Credit_Card><%=Credit_Card%></Credit_Card>
		<Mycom_Stock_Dedu><%=Mycom_Stock_Dedu%></Mycom_Stock_Dedu>
		<Foreign_Work_Dedu><%=Foreign_Work_Dedu%></Foreign_Work_Dedu>
		<Tax_Standard><%=Tax_Standard%></Tax_Standard>
		<Calcu_Tax><%=Calcu_Tax%></Calcu_Tax>
		<Work_Tax_Dedu><%=Work_Tax_Dedu%></Work_Tax_Dedu>
		<Long_Stock_Save><%=Long_Stock_Save%></Long_Stock_Save>
		<Tax_Johap_Dedu><%=Tax_Johap_Dedu%></Tax_Johap_Dedu>
		<House_Interest><%=House_Interest%></House_Interest>
		<Foreign_Paid><%=Foreign_Paid%></Foreign_Paid>
		<Tot_Tax_Dedu><%=Tot_Tax_Dedu%></Tot_Tax_Dedu>
		<Income_Law><%=Income_Law%></Income_Law>
		<Jo_Spec_Law><%=Jo_Spec_Law%></Jo_Spec_Law>
		<Tot_Law_Dedu><%=Tot_Law_Dedu%></Tot_Law_Dedu>
		<Deci_Income><%=Deci_Income%></Deci_Income>
		<Deci_Afdc><%=Deci_Afdc%></Deci_Afdc>
		<Deci_Jumin><%=Deci_Jumin%></Deci_Jumin>
		<Tot_Deci_Tax><%=Tot_Deci_Tax%></Tot_Deci_Tax>
		<Bef_Income><%=Bef_Income%></Bef_Income>
		<Bef_Afdc><%=Bef_Afdc%></Bef_Afdc>
		<Bef_Jumin><%=Bef_Jumin%></Bef_Jumin>
		<Tot_Bef_Tax><%=Tot_Bef_Tax%></Tot_Bef_Tax>
		<Paid_Income><%=Paid_Income%></Paid_Income>
		<Paid_Afdc><%=Paid_Afdc%></Paid_Afdc>
		<Paid_Jumin><%=Paid_Jumin%></Paid_Jumin>
		<Tot_Paid_Tax><%=Tot_Paid_Tax%></Tot_Paid_Tax>
		<Bal_Income><%=Bal_Income%></Bal_Income>
		<Bal_Afdc><%=Bal_Afdc%></Bal_Afdc>
		<Bal_Jumin><%=Bal_Jumin%></Bal_Jumin>
		<Tot_Bal_Tax><%=Tot_Bal_Tax%></Tot_Bal_Tax>
		<Cust_Name1><%=Cust_Name1%></Cust_Name1>
		<Cust_Code1><%=Cust_Code1%></Cust_Code1>
		<Old_All_Pay1><%=Old_All_Pay1%></Old_All_Pay1>
		<Old_All_Bonus1><%=Old_All_Bonus1%></Old_All_Bonus1>
		<Old_Allow_Bonus1><%=Old_Allow_Bonus1%></Old_Allow_Bonus1>
		<Old_All_Amt1><%=Old_All_Amt1%></Old_All_Amt1>
		<Cust_Name2><%=Cust_Name2%></Cust_Name2>
		<Cust_Code2><%=Cust_Code2%></Cust_Code2>
		<Old_All_Pay2><%=Old_All_Pay2%></Old_All_Pay2>
		<Old_All_Bonus2><%=Old_All_Bonus2%></Old_All_Bonus2>
		<Old_Allow_Bonus2><%=Old_Allow_Bonus2%></Old_Allow_Bonus2>
		<Old_All_Amt2><%=Old_All_Amt2%></Old_All_Amt2>
		<Jt_Income_Dedu_Sum><%=Jt_Income_Dedu_Sum%></Jt_Income_Dedu_Sum>
	</Emp_List>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
