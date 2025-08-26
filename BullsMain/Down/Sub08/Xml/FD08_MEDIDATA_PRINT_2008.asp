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
sDef = sDef & " 	,A.Emp_No AS Emp_No																					"
sDef = sDef & " 	,A.K_NAME AS K_NAME																					"
sDef = sDef & " 	,A.JUMIN_NO1 + '-' + A.JUMIN_NO2 AS JUMIN_NO														"
sDef = sDef & " 	,A.ADDRESS AS ADDRESS																				"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_FRONT_NAME,'') ='' THEN C.COM_NAME ELSE B.FAC_FRONT_NAME END +SPACE(1)+'귀하' AS COM_NAME	"
sDef = sDef & " 	,CONVERT(VARCHAR,YEAR(GETDATE())) + '년 ' + CONVERT(VARCHAR, MONTH(GETDATE())) + '월 ' + CONVERT(VARCHAR,DAY(GETDATE())) + '일 ' AS PRINT_DATE"
sDef = sDef & " 	,ISNULL(D.SUB2_CNT,0) AS SUB2_CNT																	"
sDef = sDef & " 	,D.MEDI_BASE_YEAR																					"
sDef = sDef & " 	,D.TOT_MEDI_CARD_CNT																				"
sDef = sDef & " 	,D.TOT_MEDI_CARD_COST																				"
sDef = sDef & " 	,D.TOT_MEDI_CNT																						"
sDef = sDef & " 	,D.TOT_MEDI_COST																					"
sDef = sDef & " 	,'사번 : '+ISNULL(A.EMP_NO,'')+' 입사일 : '+ISNULL(A.ENTER_DATE,'')+' 퇴사일 : '+ISNULL(A.RETIRE_DATE,'')	AS	HEADER_DATA	"
sDef = sDef & " FROM																									"
sDef = sDef & " 	TB1001 A																							"
sDef = sDef & " 	LEFT OUTER JOIN Asp_COMMON.DBO.TB7002 B																	"
sDef = sDef & " 	ON A.COM_CODE = B.COM_CODE																			"
sDef = sDef & " 	AND A.FAC_CODE = B.FAC_CODE																			"
sDef = sDef & " 	LEFT OUTER JOIN Asp_COMMON.DBO.TB7001 C																	"
sDef = sDef & " 	ON B.COM_CODE = C.COM_CODE																			"
sDef = sDef & " 	LEFT OUTER JOIN (																					"
sDef = sDef & " 			SELECT 																						"
sDef = sDef & " 				ISNULL(COUNT(A.EMP_NO),0) - "& Limit_Cnt &" AS SUB2_CNT									"
sDef = sDef & " 				,'(' + CONVERT(VARCHAR,A.BASE_YEAR) + ') 년 의료비 지급명세' AS MEDI_BASE_YEAR			"
sDef = sDef & " 				,ISNULL(SUM(B.MEDI_CARD_CNT),0) AS TOT_MEDI_CARD_CNT									"
sDef = sDef & " 				,ISNULL(SUM(B.MEDI_CARD_COST),0) AS TOT_MEDI_CARD_COST									"
sDef = sDef & " 				,ISNULL(SUM(B.MEDI_CNT),0) AS TOT_MEDI_CNT												"
sDef = sDef & " 				,ISNULL(SUM(B.MEDI_COST),0) AS TOT_MEDI_COST											"
sDef = sDef & " 				,A.COM_CODE AS COM_CODE																	"
sDef = sDef & " 				,A.EMP_NO AS EMP_NO																		"
sDef = sDef & " 			FROM																						"
sDef = sDef & " 				TB6008 A																				"
sDef = sDef & " 				LEFT OUTER JOIN TB6007 B																"
sDef = sDef & " 				ON A.COM_CODE = B.COM_CODE																"
sDef = sDef & " 				AND A.BASE_YEAR = B.BASE_YEAR															"
sDef = sDef & " 				AND A.EMP_NO = B.EMP_NO																	"
sDef = sDef & " 			WHERE	1=1								"
sDef = sDef & " 			AND 	A.COM_CODE = '"& Com_Code &"'					"
sDef = sDef & " 			AND 	A.EMP_NO BETWEEN '" & Emp_No_From &"' AND '"& Emp_No_To &"'	"
sDef = sDef & " 			And	A.BASE_YEAR = '"& Base_Year &"'					"
sDef = sDef & " 			AND 	A.NUM = '0'																			"
sDef = sDef & " 			GROUP BY																					"
sDef = sDef & " 				A.BASE_YEAR																				"
sDef = sDef & " 				,A.COM_CODE																				"
sDef = sDef & " 				,A.EMP_NO) D																			"
sDef = sDef & " 		ON A.COM_CODE = D.COM_CODE																		"
sDef = sDef & " 		AND A.EMP_NO = D.EMP_NO																			"
sDef = sDef & " WHERE																									"
sDef = sDef & " 	1=1																									"
sDef = sDef & " 	AND A.COM_CODE = '" & Com_Code & "'																	"
sDef = sDef & "		AND A.EMP_NO BETWEEN '" & Emp_No_From &"' AND '"& Emp_No_To &"'										"
sDef = sDef & " ORDER BY	EMP_NO																						"

'Response.Write sDef
'Response.End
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
	sDef1 = sDef1 & " SELECT													"
	sDef1 = sDef1 & " 	A.MEDI_REGI_NO AS MEDI_REGI_NO							"
	sDef1 = sDef1 & " 	,A.MEDI_NAME AS MEDI_NAME								"
	sDef1 = sDef1 & " 	,A.MEDI_CARD_CNT AS MEDI_CARD_CNT						"
	sDef1 = sDef1 & " 	,A.MEDI_CARD_COST AS MEDI_CARD_COST 					"
	sDef1 = sDef1 & " 	,A.MEDI_CNT AS MEDI_CNT									"
	sDef1 = sDef1 & " 	,A.MEDI_COST AS MEDI_COST								"
	sDef1 = sDef1 & " 	,ISNULL(A.MEDI_PROOF_CODE,'') AS MEDI_PROOF_CODE		"
	sDef1 = sDef1 & " 	,C.REF_KEY1 AS REL_CODE									"
	sDef1 = sDef1 & " 	,B.JUMIN_NO as MEDI_JUMIN_NO							"
	sDef1 = sDef1 & " 	,CASE WHEN A.TAX_DEDU_NUM = '0' THEN 'Ｏ' 				"
	sDef1 = sDef1 & "	      WHEN B.HANDI = 'Y' THEN 'Ｏ'						"
	sDef1 = sDef1 & "	      WHEN COMMON.DBO.F_YEAR_AGE_CALCU(B.BASE_YEAR,B.JUMIN_NO) >= 65 THEN 'Ｏ'		"
	sDef1 = sDef1 & "	 ELSE 'Ｘ' END AS CHECK_RELATION						"
	sDef1 = sDef1 & " FROM														"
	sDef1 = sDef1 & " 	TB6007 A 												"
	sDef1 = sDef1 & " 	LEFT OUTER JOIN TB6008 B								"
	sDef1 = sDef1 & " 	ON A.COM_CODE = B.COM_CODE								"
	sDef1 = sDef1 & " 	AND A.EMP_NO = B.EMP_NO									"
	sDef1 = sDef1 & " 	AND A.TAX_DEDU_NUM = B.NUM								"
	sDef1 = sDef1 & " 	AND A.BASE_YEAR = B.BASE_YEAR							"
	sDef1 = sDef1 & " 	LEFT OUTER JOIN COMMON.DBO.TB7030 C						"
	sDef1 = sDef1 & " 	ON B.RELATION = C.SMALL_CODE							"
	sDef1 = sDef1 & " 	AND C.COM_CODE = 'AAAA'									"
	sDef1 = sDef1 & " 	AND C.LARGE_CODE = '06'									"
	sDef1 = sDef1 & " WHERE														"
	sDef1 = sDef1 & "  	A.COM_CODE = '" & Com_Code & "'							"
	sDef1 = sDef1 & " 	And A.BASE_YEAR = '" & Base_Year & "'					"


	While Not Rs.EOF
	
		Base_Year = Rs("Base_Year")
		Emp_No = Rs("Emp_No")
		K_Name = Rs("K_Name")
		Jumin_No = Rs("Jumin_No")
		Address = Rs("Address")
		Com_Name = Rs("Com_Name")
		Print_Date = Rs("Print_Date")
		Sub2_Cnt = Rs("Sub2_Cnt")
		Medi_Base_Year = Rs("Medi_Base_Year")
		Tot_Medi_Card_Cnt = Rs("Tot_Medi_Card_Cnt")
		Tot_Medi_Card_Cost = Rs("Tot_Medi_Card_Cost")
		Tot_Medi_Cnt = Rs("Tot_Medi_Cnt")
		Tot_Medi_Cost = Rs("Tot_Medi_Cost")
		HEADER_DATA = Rs("HEADER_DATA")

		'서브리포트

		sDef2 = sDef1 & " And 		A.EMP_NO = '" & Emp_No & "'	"
		sDef2 = sDef2 & " Order by 					"
		sDef2 = sDef2 & " 		 A.Tax_Dedu_Num			"
		sDef2 = sDef2 & " 		,A.Medi_Regi_No			"		
		
		Set Rs1 = Dbcon.Execute(sDef2)
		
		Medi_Detail_Cnt = Rs1.RecordCount
				
%>
	<DETAIL>
		<K_NAME><%=K_Name%></K_NAME>
		<JUMIN_NO><%=Jumin_No%></JUMIN_NO>
		<ADDRESS><%="<![CDATA[" & ADDRESS & "]]>"%></ADDRESS>
		<BASE_YEAR><%=Medi_Base_Year%></BASE_YEAR>
		<TOT_MEDI_CARD_CNT><%=Tot_Medi_Card_Cnt%></TOT_MEDI_CARD_CNT>
		<TOT_MEDI_CARD_COST><%=Tot_Medi_Card_Cost%></TOT_MEDI_CARD_COST>
		<TOT_MEDI_CNT><%=Tot_Medi_Cnt%></TOT_MEDI_CNT>
		<TOT_MEDI_COST><%=Tot_Medi_Cost%></TOT_MEDI_COST>
		<PRINT_DATE><%=Print_Date%></PRINT_DATE>
		<COM_NAME><%="<![CDATA[" & COM_NAME & "]]>"%></COM_NAME>
		<HEADER_DATA><%="<![CDATA[" & HEADER_DATA & "]]>"%></HEADER_DATA>
		<SUB2_CNT><%=Sub2_Cnt%></SUB2_CNT>
		<%
		i = 1
		While Not Rs1.EOF
			If i <= Limit_Cnt Then
		%>
		<DETAIL_SUBREPORT_1>
			<MEDI_REGI_NO><%=Rs1("Medi_Regi_No")%></MEDI_REGI_NO>
			<MEDI_NAME><%="<![CDATA[" & Rs1("Medi_Name") & "]]>"%></MEDI_NAME>
			<MEDI_CARD_CNT><%=Rs1("Medi_Card_Cnt")%></MEDI_CARD_CNT>
			<MEDI_CARD_COST><%=Rs1("Medi_Card_Cost")%></MEDI_CARD_COST>
			<MEDI_CNT><%=Rs1("Medi_Cnt")%></MEDI_CNT>
			<MEDI_COST><%=Rs1("Medi_Cost")%></MEDI_COST>
			<MEDI_PROOF_CODE><%=Rs1("MEDI_PROOF_CODE")%></MEDI_PROOF_CODE>
			<REL_CODE><%=Rs1("Rel_Code")%></REL_CODE>
			<MEDI_JUMIN_NO><%=Rs1("Medi_Jumin_No")%></MEDI_JUMIN_NO>
			<CHECK_RELATION><%=Rs1("Check_Relation")%></CHECK_RELATION>
		</DETAIL_SUBREPORT_1>
		<%
			Else
		%>
		<DETAIL_SUBREPORT_2>
			<MEDI_REGI_NO><%=Rs1("Medi_Regi_No")%></MEDI_REGI_NO>
			<MEDI_NAME><%="<![CDATA[" & Rs1("Medi_Name") & "]]>"%></MEDI_NAME>
			<MEDI_CARD_CNT><%=Rs1("Medi_Card_Cnt")%></MEDI_CARD_CNT>
			<MEDI_CARD_COST><%=Rs1("Medi_Card_Cost")%></MEDI_CARD_COST>
			<MEDI_CNT><%=Rs1("Medi_Cnt")%></MEDI_CNT>
			<MEDI_COST><%=Rs1("Medi_Cost")%></MEDI_COST>
			<MEDI_PROOF_CODE><%=Rs1("MEDI_PROOF_CODE")%></MEDI_PROOF_CODE>
			<REL_CODE><%=Rs1("Rel_Code")%></REL_CODE>
			<MEDI_JUMIN_NO><%=Rs1("Medi_Jumin_No")%></MEDI_JUMIN_NO>
			<CHECK_RELATION><%=Rs1("Check_Relation")%></CHECK_RELATION>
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
			<MEDI_REGI_NO></MEDI_REGI_NO>
			<MEDI_NAME></MEDI_NAME>
			<MEDI_CARD_CNT></MEDI_CARD_CNT>
			<MEDI_CARD_COST></MEDI_CARD_COST>
			<MEDI_CNT></MEDI_CNT>
			<MEDI_COST></MEDI_COST>
			<MEDI_PROOF_CODE></MEDI_PROOF_CODE>
			<REL_CODE></REL_CODE>
			<MEDI_JUMIN_NO></MEDI_JUMIN_NO>
			<CHECK_RELATION></CHECK_RELATION>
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
