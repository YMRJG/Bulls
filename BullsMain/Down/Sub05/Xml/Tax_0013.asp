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
'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Case When IsNull(B.ComTax_Name,'') <> ''   Then B.ComTax_Name "
sDef = sDef & "					  Else A.Com_Name End													as Fac_Name "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Regi,'') <> ''   Then B.ComTax_Regi "
sDef = sDef & "					  Else A.Regi_No End													as Regi_No "

sDef = sDef & "				,CASE WHEN ISNULL(A.Com_Name,'') <> '' AND ISNULL(A.Bubin_Num,'') <> '' THEN A.Com_Name"
sDef = sDef & "					  WHEN IsNull(B.ComTax_Boss,'') <> ''   Then B.ComTax_Boss"
sDef = sDef & " 				  Else A.Boss_Name End													as Com_Name "

sDef = sDef & "				,CASE WHEN ISNULL(A.Com_Name,'') <> '' AND ISNULL(A.Bubin_Num,'') <> '' THEN A.Bubin_Num"
sDef = sDef & "					  WHEN IsNull(B.ComTax_BossJumin,'') <> '' Then B.ComTax_BossJumin"
sDef = sDef & " 				  Else A.Boss_Jumin End													as Bubin_Num "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Boss,'') <> ''   Then B.ComTax_Boss "
sDef = sDef & " 				  Else A.Boss_Name End													as Boss_Name "

sDef = sDef & " 			,Case When IsNull(B.ComTax_BossJumin,'') <> '' Then B.ComTax_BossJumin "
sDef = sDef & " 				  Else A.Boss_Jumin End													as Boss_Jumin "

sDef = sDef & "				,Case When IsNull(B.ComTax_Addr,'') <> ''   Then B.ComTax_Addr "
sDef = sDef & "					  Else A.Address End													as Com_Addr "

sDef = sDef & "  			,Case When IsNull(B.ComTax_Tel,'') <> ''    Then B.ComTax_Tel "
sDef = sDef & "  				  Else A.User_Tel End													as Com_Tel "

sDef = sDef & "				,Case When IsNull(B.ComTax_Jang,'') <> ''   Then B.ComTax_Jang  + ' 귀하'"
sDef = sDef & "					  Else '' End															as Tax_Office"
sDef = sDef & " From"
sDef = sDef & " 			ASP_Common.dbo.TB7001 A "

sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7005 B"
sDef = sDef & "			On 	A.Com_Code = B.Com_Code "
sDef = sDef & "			And B.ComTax_Gubun = '"& Jumin_Tax_Type &"'"

sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF and Rs.BOF) Then
	Com_Name = Rs("Com_Name")
	Fac_Name = Rs("Fac_Name")
	Boss_Name = Rs("Boss_Name")
	Boss_Jumin = Rs("Boss_Jumin")
	Regi_No = Rs("Regi_No")
	Bubin_Num = Rs("Bubin_Num")
	Com_Addr = Rs("Com_Addr")
	Com_Tel = Rs("Com_Tel")
	Com_Print = "신고인(납세자)             " & Boss_Name & "   (서명 또는 인) "
	Tax_Office = Rs("Tax_Office")
End If
	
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
		
		If Not (Rs.BOF and Rs.EOF) Then
			Tax_Office = Rs(0) & " 귀하"
		Else
			Tax_Office = ""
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
	
		If Not Rs.BOF or Not Rs.EOF Then
			Tax_Office = Rs(0) & " 귀하"
		Else
			Tax_Office = ""
		End If
	
		Set Rs = Nothing

	End If

End IF

'***************************************************메인쿼리*****************************************************************


	sDef = ""
	sDef = sDef & " SELECT															"
	sDef = sDef & " 		A.COM_CODE                                                                                              "
	sDef = sDef & " 		,CASE WHEN ISNULL(A.TOT_CNT,0) = 0 THEN '인'                                                            "
	sDef = sDef & " 		      ELSE CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(ISNULL(A.TOT_CNT,0)))+' 인'                 "
	sDef = sDef & " 		END AS Tot_Cnt                                                                                          "
	sDef = sDef & " 		,CASE WHEN ISNULL(A.TF_AMT,0) = 0 THEN '원'                                                             "
	sDef = sDef & " 		      ELSE CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(ISNULL(A.TF_AMT,0)))+' 원'                  "
	sDef = sDef & " 		END	AS TF_AMT                                                                                       "
	sDef = sDef & " 		,CASE WHEN ISNULL(A.TAX_AMT,0) = 0 THEN '원'                                                            "
	sDef = sDef & " 		      ELSE CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(ISNULL(A.TAX_AMT,0)))+' 원'                 "
	sDef = sDef & " 		END	AS Tax_Amt                                                                                      "
	sDef = sDef & " 		,CASE WHEN ISNULL(A.TOT_AMT,0) = 0 THEN '원'                                                            "
	sDef = sDef & " 		      ELSE CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(ISNULL(A.TOT_AMT,0)))+' 원'                 "
	sDef = sDef & " 		END	AS Tot_Amt                                                                                      "
	sDef = sDef & " 		,CASE WHEN ISNULL(A.RESULT_TAX,0) = 0 THEN ' 원'                                 "
	sDef = sDef & " 		      ELSE CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(A.RESULT_TAX)) +' 원'          "
	sDef = sDef & " 		END	AS Result_Tax																			"
'	sDef = sDef & " 		,Space(3) + '과세대상' + Space(3)	 			                                        "
'	sDef = sDef & " 		+CASE WHEN ISNULL(A.TAX_AMT,0) = 0 THEN ' 원 x  0.5%  =' + Space(5)                                     "
'	sDef = sDef & " 		      ELSE COMMON.DBO.F_CONVERTHAN(CONVERT(VARCHAR(100),A.TAX_AMT))+' 원 x  0.5%  =' + Space(3)         "
'	sDef = sDef & " 		END	                                                                                                "
'	sDef = sDef & " 		+CASE WHEN ISNULL(A.RESULT_TAX,0) = 0 THEN '원 (￦  ' + Space(10) + ')'                                 "
'	sDef = sDef & " 		      ELSE COMMON.DBO.F_CONVERTHAN(CONVERT(VARCHAR(100),A.RESULT_TAX))+' 원 (￦  ' + Space(3)           "
'	sDef = sDef & " 			   + CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(A.RESULT_TAX)) +' )'                      "
'	sDef = sDef & " 		END	AS Result_Tax                                                                                   "
	sDef = sDef & " 		,LEFT(ISNULL(A.BASE_YYMM,''),4)+SPACE(1)+'년'+SPACE(1)                                                  "
	sDef = sDef & " 		+RIGHT(ISNULL(A.BASE_YYMM,''),2)+SPACE(1)+'월분'+SPACE(1)                                               "
	sDef = sDef & " 		+'신고납부'+SPACE(2)+'(급여지급일 : '                                                             "
	sDef = sDef & " 		+SUBSTRING(ISNULL(JIGUK_DATE,''),1,4)+' 년 '                                                            "
	sDef = sDef & " 		+SUBSTRING(ISNULL(JIGUK_DATE,''),6,2)+' 월 '                                                            "
	sDef = sDef & " 		+SUBSTRING(ISNULL(JIGUK_DATE,''),9,2)+' 일) ' AS Sub_Title1                                             "
	sDef = sDef & " 		,'접수증 ( '+LEFT(ISNULL(A.BASE_YYMM,''),4)+SPACE(1)+'년'+SPACE(1)                                      "
	sDef = sDef & " 		+RIGHT(ISNULL(A.BASE_YYMM,''),2)+SPACE(1)+'월분'+SPACE(1)                                               "
	sDef = sDef & " 		+'지방소득세(종업원분) 신고서 )'	AS Sub_Title2                                                           "
	sDef = sDef & " 		,LEFT(ISNULL(A.BASE_YYMM,''),4)+SPACE(1)+'년'+SPACE(1)                                                  "
	sDef = sDef & " 		+RIGHT(ISNULL(A.BASE_YYMM,''),2)+SPACE(1)+'월분'+SPACE(1)                                               "
	sDef = sDef & " 		+'지방소득세(종업원분) 신고서 접수증입니다.'	AS Sub_Title3                                           "
	sDef = sDef & "			,Print_Date 												"
	sDef = sDef & "			,CASE WHEN ISNULL(A.KASAN_AMT,0) = 0 THEN ' 원'																"
	sDef = sDef & "			      ELSE CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(A.KASAN_AMT)) +' 원'							"
	sDef = sDef & "			END	AS KASAN_AMT																							"
	sDef = sDef & "			,CASE WHEN (ISNULL(A.RESULT_TAX,0) + ISNULL(A.KASAN_AMT,0)) = 0 THEN ' 원'									"
	sDef = sDef & "      		ELSE CONVERT(VARCHAR(100),COMMON.DBO.F_CONVERT_AMOUNT(ISNULL(A.RESULT_TAX,0) + ISNULL(A.KASAN_AMT,0))) +' 원'	"
	sDef = sDef & "			END	AS REPORT_AMT																							"		
	sDef = sDef & " FROM		TB2145 A                                                                                                "
	sDef = sDef & " Where 															"
	sDef = sDef & "			Com_Code   = '" & Com_Code & "'										"
	sDef = sDef & "		And Jumin_Tax_Type = '"& Jumin_Tax_Type &"'									"
	sDef = sDef & "		And Print_Date = '"& Print_Date &"'										"

'***************************************************메인쿼리끝***************************************************************
Set Rs = Dbcon.Execute(sDef) 

If Not (Rs.EOF and Rs.BOF) Then
	Tot_Cnt    = Rs("Tot_Cnt")
	Tot_Amt      = Rs("Tot_Amt")
	Tax_Amt      = Rs("Tax_Amt")
	TF_Amt  	 = Rs("TF_Amt")
	Result_Tax   = Rs("Result_Tax")
	Print_Date   = Rs("Print_Date")
	Sub_Title1 = Rs("Sub_Title1")
	Sub_Title2 = Rs("Sub_Title2")
	Sub_Title3 = Rs("Sub_Title3")	
	
	KASAN_AMT    = Rs("KASAN_AMT")
	REPORT_AMT   = Rs("REPORT_AMT")	
End If

Set Rs = Nothing

' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
	<Tax_Data>
		<Fac_Name><%=Fac_Name%></Fac_Name>
		<Com_Name><%=Com_Name%></Com_Name>
		<Com_Print><%=Com_Print%></Com_Print>
		<Regi_No><%=Regi_No%></Regi_No>
		<Bubin_Num><%=Bubin_Num%></Bubin_Num>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Boss_Jumin><%=Boss_Jumin%></Boss_Jumin>
		<Com_Addr><%=Com_Addr%></Com_Addr>
		<Com_Tel><%=Com_Tel%></Com_Tel>
		<Base_YYmm><%=Base_YYmm%></Base_YYmm>   
		<Tax_Office><%=Tax_Office%></Tax_Office>   
		<Tot_Cnt><%=Tot_Cnt%></Tot_Cnt>
		<TF_Amt><%=TF_Amt%></TF_Amt>
		<Tax_Amt><%=Tax_Amt%></Tax_Amt>
		<Tot_Amt><%=Tot_Amt%></Tot_Amt>		
		<Result_Tax><%=Result_Tax%></Result_Tax>
		<Print_Date><%=Print_Date%></Print_Date>   
		<Sub_Title1><%=Sub_Title1%></Sub_Title1>
		<Sub_Title2><%=Sub_Title2%></Sub_Title2>
		<Sub_Title3><%=Sub_Title3%></Sub_Title3>				
		<KASAN_AMT><%=KASAN_AMT%></KASAN_AMT>		
		<REPORT_AMT><%=REPORT_AMT%></REPORT_AMT>		
	</Tax_Data>
</root>
<!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
