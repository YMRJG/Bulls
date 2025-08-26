<%

Com_Code = Request("Com_Code")

%>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%
Dim Limit_Cnt

Limit_Cnt = 9
Base_Year = Request("Base_Year")
Emp_No_From = Request("Emp_No_From")
Emp_No_To = Request("Emp_No_To")

sDef = ""
sDef = sDef & " SELECT																									"
sDef = sDef & " 	"& Base_Year &"	AS BASE_YEAR																		"
sDef = sDef & " 	,A.EMP_NO																							"
sDef = sDef & " 	,A.K_NAME AS K_NAME																					"
sDef = sDef & " 	,A.JUMIN_NO1 + '-' + A.JUMIN_NO2 AS JUMIN_NO														"
sDef = sDef & " 	,A.ADDRESS AS ADDRESS																				"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_FRONT_NAME,'') <> '' THEN B.FAC_FRONT_NAME ELSE C.COM_NAME END AS COM_NAME	"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_BOSS_NAME,'') <> '' THEN B.FAC_BOSS_NAME ELSE C.BOSS_NAME END AS BOSS_NAME	"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_REGI_NO,'') <> '' THEN B.FAC_REGI_NO ELSE C.REGI_NO END AS REGI_NO 		"
sDef = sDef & " 	,CASE WHEN ISNULL(B.ADDRESS,'') <> '' THEN B.ADDRESS ELSE C.ADDRESS END AS COM_ADDR			"
sDef = sDef & " 	,CONVERT(VARCHAR,YEAR(GETDATE())) + '년 ' + CONVERT(VARCHAR, MONTH(GETDATE())) + '월 ' + CONVERT(VARCHAR,DAY(GETDATE())) + '일 ' AS PRINT_DATE"
sDef = sDef & " 	,ISNULL(D.SUB2_CNT,0) AS SUB2_CNT																	"
sDef = sDef & " 	,D.TOT_TOTAL_AMT																					"
sDef = sDef & " 	,D.TOT_CREDIT_CARD1																					"
sDef = sDef & " 	,D.TOT_CREDIT_CARD2																					"
sDef = sDef & " 	,D.TOT_CREDIT_CARD3																					"
sDef = sDef & " 	,'사번 : '+ISNULL(A.EMP_NO,'')+' 입사일 : '+ISNULL(A.ENTER_DATE,'')+' 퇴사일 : '+ISNULL(A.RETIRE_DATE,'')	AS	HEADER_DATA	"
sDef = sDef & " FROM																									"
sDef = sDef & " 	TB1001 A																							"
sDef = sDef & " 	LEFT OUTER JOIN ASP_COMMON.DBO.TB7002 B																	"
sDef = sDef & " 	ON A.COM_CODE = B.COM_CODE																			"
sDef = sDef & " 	AND A.FAC_CODE = B.FAC_CODE																			"
sDef = sDef & " 	LEFT OUTER JOIN ASP_COMMON.DBO.TB7001 C																	"
sDef = sDef & " 	ON B.COM_CODE = C.COM_CODE																			"
sDef = sDef & " 	LEFT OUTER JOIN (																					"
sDef = sDef & " 		SELECT 																							"
sDef = sDef & " 			ISNULL(COUNT(A.EMP_NO),0) - "& Limit_Cnt &" AS SUB2_CNT										"
sDef = sDef & " 			,SUM(A.CREDIT_CARD1) + SUM(A.CREDIT_CARD2) + SUM(A.CREDIT_CARD3) AS TOT_TOTAL_AMT			"
sDef = sDef & " 			,SUM(A.CREDIT_CARD1) AS TOT_CREDIT_CARD1													"
sDef = sDef & " 			,SUM(A.CREDIT_CARD2) AS TOT_CREDIT_CARD2													"
sDef = sDef & " 			,SUM(A.CREDIT_CARD3) AS TOT_CREDIT_CARD3													"
sDef = sDef & " 			,A.COM_CODE																					"
sDef = sDef & " 			,A.EMP_NO																					"
sDef = sDef & " 		FROM																							"
sDef = sDef & " 			TB6023 A																					"
sDef = sDef & " 		WHERE 																							"
sDef = sDef & " 			A.BASE_YEAR = '"& Base_Year &"'																"
sDef = sDef & " 			AND A.COM_CODE = '"& Com_Code &"'															"
sDef = sDef & " 			AND A.EMP_NO BETWEEN '" & Emp_No_From &"' AND '"& Emp_No_To &"'								"
sDef = sDef & " 		GROUP BY																						"
sDef = sDef & " 			A.COM_CODE																					"
sDef = sDef & " 			,A.EMP_NO)D																					"
sDef = sDef & " 	ON A.COM_CODE = D.COM_CODE																			"
sDef = sDef & " 	AND A.EMP_NO = D.EMP_NO																				"
sDef = sDef & " WHERE																									"
sDef = sDef & " 	1=1																									"
sDef = sDef & " 	AND A.COM_CODE = '" & Com_Code & "'																	"
sDef = sDef & "		AND A.EMP_NO BETWEEN '" & Emp_No_From &"' AND '"& Emp_No_To &"'										"
sDef = sDef & " ORDER BY	A.EMP_NO																						"

Set Rs = Dbcon.Execute(sDef)

'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf

%>
<root>
<%

	sDef1 = ""
	sDef1 = sDef1 & " SELECT 																		"
	sDef1 = sDef1 & " 	CASE WHEN B.FOREIGNER = 'Y' THEN '9' ELSE '1' END AS IN_OUT_GUBUN			"
	sDef1 = sDef1 & " 	,C.REF_KEY1 AS REL_CODE														"
	sDef1 = sDef1 & " 	,B.K_NAME AS CREDIT_NAME													"
	sDef1 = sDef1 & " 	,B.JUMIN_NO AS CREDIT_JUMIN_NO												"
	sDef1 = sDef1 & " 	,A.CREDIT_CARD1 + A.CREDIT_CARD2 + A.CREDIT_CARD3 AS TOTAL_AMT				"
	sDef1 = sDef1 & " 	,A.CREDIT_CARD1 AS CREDIT_CARD1												"
	sDef1 = sDef1 & " 	,A.CREDIT_CARD2 AS CREDIT_CARD2												"
	sDef1 = sDef1 & " 	,A.CREDIT_CARD3 AS CREDIT_CARD3												"
	sDef1 = sDef1 & " FROM 																			"
	sDef1 = sDef1 & " 	TB6023 A																	"
	sDef1 = sDef1 & " 	LEFT OUTER JOIN TB6008 B													"
	sDef1 = sDef1 & " 	ON A.COM_CODE = B.COM_CODE													"
	sDef1 = sDef1 & " 	AND A.EMP_NO = B.EMP_NO														"
	sDef1 = sDef1 & " 	AND A.TAX_DEDU_NUM = B.NUM									"
	sDef1 = sDef1 & " 	AND A.BASE_YEAR = B.BASE_YEAR									"
	sDef1 = sDef1 & " 	LEFT OUTER JOIN COMMON.DBO.TB7030 C											"
	sDef1 = sDef1 & " 	ON B.RELATION = C.SMALL_CODE												"
	sDef1 = sDef1 & " 	AND C.COM_CODE = 'AAAA'														"
	If Com_Code = "Y024" Then 
		sDef1 = sDef1 & " 	AND C.LARGE_CODE = '136'														"
	Else
		sDef1 = sDef1 & " 	AND C.LARGE_CODE = '135'														"	
	End If 	
	sDef1 = sDef1 & " WHERE 																		"
	sDef1 = sDef1 & "  	A.COM_CODE = '" & Com_Code & "'												"
	sDef1 = sDef1 & " 	AND A.BASE_YEAR = '" & Base_Year & "'										"

	While Not Rs.EOF


		Base_Year = Rs("Base_Year")
		Emp_No = Rs("Emp_No")
		K_Name = Rs("K_Name")
		Jumin_No = Rs("Jumin_No")
		Address = Rs("Address")
		Com_Name = Rs("Com_Name")
		Print_Date = Rs("Print_Date")
		Boss_Name = Rs("Boss_Name")
		Regi_No = Rs("Regi_No")
		Com_Addr = Rs("Com_Addr")
		HEADER_DATA = Rs("HEADER_DATA")
		Sub2_Cnt = Rs("Sub2_Cnt")
		Tot_Total_Amt = Rs("Tot_Total_Amt")
		Tot_Credit_Card1 = Rs("Tot_Credit_Card1")
		Tot_Credit_Card2 = Rs("Tot_Credit_Card2")
		Tot_Credit_Card3 = Rs("Tot_Credit_Card3")

		'서브리포트

		sDef2 = sDef1 & " 	AND A.EMP_NO = '" & Emp_No & "'"
		
		Set Rs1 = Dbcon.Execute(sDef2)
		
		Medi_Detail_Cnt = Rs1.RecordCount
		
		'RESPONSE.WRITE "<sDef>" & sDef2 & "</sDef>" '--------------------------------지울것
				
%>
	<DETAIL>
		<K_NAME><%=K_Name%></K_NAME>
		<JUMIN_NO><%=Jumin_No%></JUMIN_NO>
		<ADDRESS><%=Address%></ADDRESS>
		<COM_NAME><%=Com_Name%></COM_NAME>
		<BOSS_NAME><%=Boss_Name%></BOSS_NAME>
		<REGI_NO><%=Regi_No%></REGI_NO>
		<COM_ADDR><%=Com_Addr%></COM_ADDR>
		<TOT_TOTAL_AMT><%=Tot_Total_Amt%></TOT_TOTAL_AMT>
		<TOT_CREDIT_CARD1><%=Tot_Credit_Card1%></TOT_CREDIT_CARD1>
		<TOT_CREDIT_CARD2><%=Tot_Credit_Card2%></TOT_CREDIT_CARD2>
		<TOT_CREDIT_CARD3><%=Tot_Credit_Card3%></TOT_CREDIT_CARD3>
		<PRINT_DATE><%=Print_Date%></PRINT_DATE>
		<CALCU_AMT1></CALCU_AMT1>
		<CALCU_AMT2></CALCU_AMT2>
		<CALCU_AMT3></CALCU_AMT3>
		<CALCU_AMT4></CALCU_AMT4>
		<CALCU_AMT5></CALCU_AMT5>
		<CALCU_AMT6></CALCU_AMT6>
		<HEADER_DATA><%=HEADER_DATA%></HEADER_DATA>
		<SUB2_CNT><%=Sub2_Cnt%></SUB2_CNT>
		<%
		i = 1
		While Not Rs1.EOF
			If i <= Limit_Cnt Then
		%>
		<DETAIL_SUBREPORT_1>
			<IN_OUT_GUBUN><%=Rs1("In_Out_Gubun")%></IN_OUT_GUBUN>
			<REL_CODE><%=Rs1("Rel_Code")%></REL_CODE>
			<CREDIT_NAME><%=Rs1("Credit_Name")%></CREDIT_NAME>
			<CREDIT_JUMIN_NO><%=Rs1("Credit_Jumin_No")%></CREDIT_JUMIN_NO>
			<TOTAL_AMT><%=Rs1("Total_Amt")%></TOTAL_AMT>
			<CREDIT_CARD1><%=Rs1("Credit_Card1")%></CREDIT_CARD1>
			<CREDIT_CARD2><%=Rs1("Credit_Card2")%></CREDIT_CARD2>
			<CREDIT_CARD3><%=Rs1("Credit_Card3")%></CREDIT_CARD3>
		</DETAIL_SUBREPORT_1>
		<%
			Else
		%>
		<DETAIL_SUBREPORT_2>
			<IN_OUT_GUBUN><%=Rs1("In_Out_Gubun")%></IN_OUT_GUBUN>
			<REL_CODE><%=Rs1("Rel_Code")%></REL_CODE>
			<CREDIT_NAME><%=Rs1("Credit_Name")%></CREDIT_NAME>
			<CREDIT_JUMIN_NO><%=Rs1("Credit_Jumin_No")%></CREDIT_JUMIN_NO>
			<TOTAL_AMT><%=Rs1("Total_Amt")%></TOTAL_AMT>
			<CREDIT_CARD1><%=Rs1("Credit_Card1")%></CREDIT_CARD1>
			<CREDIT_CARD2><%=Rs1("Credit_Card2")%></CREDIT_CARD2>
			<CREDIT_CARD3><%=Rs1("Credit_Card3")%></CREDIT_CARD3>
		</DETAIL_SUBREPORT_2>
		<%
			End If
			i = i + 1
			Rs1.MoveNext
		Wend	
		If Medi_Detail_Cnt < Limit_Cnt Then
			For j = 1 To (Limit_Cnt-Medi_Detail_Cnt)
		%>
		<DETAIL_SUBREPORT_1>
			<IN_OUT_GUBUN></IN_OUT_GUBUN>
			<REL_CODE></REL_CODE>
			<CREDIT_NAME></CREDIT_NAME>
			<CREDIT_JUMIN_NO></CREDIT_JUMIN_NO>
			<TOTAL_AMT></TOTAL_AMT>
			<CREDIT_CARD1></CREDIT_CARD1>
			<CREDIT_CARD2></CREDIT_CARD2>
			<CREDIT_CARD3></CREDIT_CARD3>
		</DETAIL_SUBREPORT_1>
		<%
			Next
		End If
		Set Rs1 = Nothing
		%>
	</DETAIL>
<%
	Rs.MoveNext
	Wend
	Set Rs = Nothing
%>
</root>
<!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
