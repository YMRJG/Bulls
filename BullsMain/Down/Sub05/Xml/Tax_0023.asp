<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Jumin_Tax_Type = MyRequest(Request("Jumin_Tax_Type"),"x")
Print_Date = MyRequest(Request("Print_Date"),"Date")
Print_Front_Date = MyRequest(Request("Print_Front_Date"),"Date")

'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 A.Com_Name 																as Bubin_Name "
sDef = sDef & "  			,A.Bubin_Num																as Bubin_Num "
sDef = sDef & " 			,Case When IsNull(B.ComTax_Name,'') <> ''   Then B.ComTax_Name "
sDef = sDef & "					  Else A.Com_Name End													as Com_Name "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Regi,'') <> ''   Then B.ComTax_Regi "
sDef = sDef & "					  Else A.Regi_No End													as Regi_No "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Boss,'') <> ''   Then B.ComTax_Boss "
sDef = sDef & " 				  Else A.Boss_Name End													as Boss_Name "

sDef = sDef & "				,Case When IsNull(B.ComTax_Addr,'') <> ''   Then B.ComTax_Addr "
sDef = sDef & "					  Else A.Address End													as Com_Addr "

sDef = sDef & "  			,Case When IsNull(B.ComTax_Tel,'') <> ''    Then B.ComTax_Tel "
sDef = sDef & "  				  Else A.User_Tel End													as Com_Tel "

sDef = sDef & "				,Case When IsNull(B.ComTax_Jang,'') <> ''   Then B.ComTax_Jang "
sDef = sDef & "					  Else '' End															as Tax_Office"
sDef = sDef & " From"
sDef = sDef & " 			ASP_Common.dbo.TB7001 A "

sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7005 B"
sDef = sDef & "			On 	A.Com_Code = B.Com_Code "
sDef = sDef & "			And B.ComTax_Gubun = '"& Jumin_Tax_Type &"'"

sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"

Set Rs = Dbcon.Execute(sDef)

	Bubin_Name = Rs("Bubin_Name")
	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Regi_No = Rs("Regi_No")
	Bubin_Num = Rs("Bubin_Num")
	Com_Addr = Rs("Com_Addr")
	Com_Tel = Rs("Com_Tel")
	Tax_Office = Rs("Tax_Office") & " 귀하 "
	Tax_Office_In = Rs("Tax_Office") & "  (인)"
	Com_Name_Print = "납부자     " & Com_Name & "   (인)"
	
Set Rs = Nothing

'**************************************** 납부처 알아오기 **************************************************/

If Tax_Office = "" Then

	If Jumin_Tax_Type = "ALL" Then
		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & "			Top 1 IsNull(ComTax_Jang,'') "
		sDef = sDef & " From "
		sDef = sDef & "			ASP_Common.dbo.TB7005 "
		sDef = sDef & " Where "
		sDef = sDef & "			Com_Code = '" & Com_Code & "'"
		sDef = sDef & "	Order By "
		sDef = sDef & "			ComTax_Gubun" 
		
		Set Rs = Dbcon.Execute(sDef)
		
		If Not (Rs.BOF and Not Rs.EOF) Then
			Tax_Office = Rs(0) & " 귀하"
			Tax_Office_In = Rs(0) & " 인"
		Else
			Tax_Office = " 귀하"
			Tax_Office_In = " 인"
		End If
		
		Set Rs = Nothing

	Else

		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & " 		Top 1 IsNull(ComTax_Jang,'') "
		sDef = sDef & " From"
		sDef = sDef & " 		ASP_Common.dbo.TB7005"
		sDef = sDef & " Where"
		sDef = sDef & " 		Com_Code = '" & Com_Code & "'"
		sDef = sDef & " 	and ComTax_Gubun = '"& Jumin_Tax_Type &"'"
	
		Set Rs = Dbcon.Execute(sDef)
	
		If Not (Rs.BOF and Not Rs.EOF) Then
			Tax_Office = Rs(0) & " 귀하"
			Tax_Office_In = Rs(0) & " (인)"
		Else
			Tax_Office = " 귀하"
			Tax_Office_In = " (인)"
		End If
	
		Set Rs = Nothing

	End If

End IF

'*************************************************메인쿼리********************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			 Base_Yymm "
sDef = sDef & "			,Jiguk_Yymm "
sDef = sDef & "			,Jiguk_Date "
sDef = sDef & "			,Tax_Cnt "
sDef = sDef & "			,Tot_Amt "
sDef = sDef & "			,Tax_Amt "
sDef = sDef & "			,TF_Amt "
sDef = sDef & "			,Result_Tax "
sDef = sDef & "			,CASE WHEN ISNULL(RESULT_TAX,0) + ISNULL(KASAN_AMT,0) <=0 THEN 0 ELSE ISNULL(RESULT_TAX,0) + ISNULL(KASAN_AMT,0) END AS REPORT_TAX "
sDef = sDef & " From "
sDef = sDef & "			TB2145 "
sDef = sDef & " Where "
sDef = sDef & " 		Com_Code   = '"& Com_Code &"'"
sDef = sDef & "		And Print_Date = '"& Print_Date &"'"
sDef = sDef & "		And Jumin_Tax_Type = '"& Jumin_Tax_Type &"'"

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF and Rs.BOF) Then
	Base_Yymm   = Rs("Base_Yymm")
	Jiguk_Date  = Rs("Jiguk_Date")
	Tax_Cnt     = Rs("Tax_Cnt")    
	Tot_Amt     = Rs("Tot_Amt")    
	Tax_Amt     = Rs("Tax_Amt")    
	TF_Amt = Rs("TF_Amt") 
	Result_Tax  = Rs("Result_Tax")
	'/*** 납부금액이 - (환급)이면 Zero Setting
	If CDbl(Result_Tax)  < 0 Then 
		Result_Tax = 0 
	End If

	Temp_Result_Tax = Result_Tax 

	REPORT_TAX  = Rs("REPORT_TAX")
	Temp_REPORT_TAX = REPORT_TAX	
	
	Han_Tax     = ConvertHan(Temp_REPORT_TAX)

End If

Set Rs = Nothing

'납부일자 기입해서 넘어오는 경우는 기존 제출일자에서 변경

If Print_Front_Date <> "" Then
	Print_Date = Print_Front_Date
End If


'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
	<Tax_Data>
		<Bubin_Name><%=Bubin_Name%></Bubin_Name>
		<Com_Name><%=Com_Name%></Com_Name>
		<Regi_No><%=Regi_No%></Regi_No>
		<Bubin_Num><%=Bubin_Num%></Bubin_Num>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Com_Addr><%=Com_Addr%></Com_Addr>
		<Com_Tel><%=Com_Tel%></Com_Tel>
		<Jiguk_Date><%=Jiguk_Date%></Jiguk_Date>
		<Jiguk_Yymm><%=Jiguk_Yymm%></Jiguk_Yymm>
		<Base_Yymm><%=Base_Yymm%></Base_Yymm>
		<Print_Date><%=Print_Date%></Print_Date>		
		<Tax_Office><%=Tax_Office%></Tax_Office>
		<Han_Tax><%=Han_Tax%></Han_Tax>
		<Tax_Cnt><%=Tax_Cnt%></Tax_Cnt>
		<Tot_Amt><%=Tot_Amt%></Tot_Amt>
		<Tax_Amt><%=Tax_Amt%></Tax_Amt>
		<TF_Amt><%=TF_Amt%></TF_Amt> 
		<Result_Tax><%=Result_Tax%></Result_Tax>
		<Com_Name_Print><%=Com_Name_Print%></Com_Name_Print>
		<Tax_Office_In><%=Tax_Office_In%></Tax_Office_In>
		<REPORT_TAX><%=REPORT_TAX%></REPORT_TAX>		
	</Tax_Data>
</root><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
