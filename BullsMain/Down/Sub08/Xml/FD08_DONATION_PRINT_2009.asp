<%

Com_Code = Request("Com_Code")

%>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim Limit_Cnt

Limit_Cnt = 18
Base_Year = Request("Base_Year")
Emp_No_From = Request("Emp_No_From")
Emp_No_To = Request("Emp_No_To")

sDef = ""
sDef = sDef & " SELECT																									"
sDef = sDef & " 	"& Base_Year &"	AS BASE_YEAR																		"
sDef = sDef & " 	,A.Emp_No AS Emp_No																					"																			
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_FRONT_NAME,'') ='' THEN C.COM_NAME ELSE B.FAC_FRONT_NAME END AS COM_NAME	"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_REGI_NO,'') ='' THEN  C.REGI_NO ELSE B.FAC_REGI_NO   END AS REGI_NO			"
sDef = sDef & " 	,A.K_NAME AS K_NAME																					"
sDef = sDef & " 	,A.JUMIN_NO1 + '-' + A.JUMIN_NO2 AS JUMIN_NO														"
sDef = sDef & " 	,A.ADDRESS + '   ☎ ' + A.TEL  AS ADDRESS															"
sDef = sDef & " 	,CASE WHEN ISNULL(B.ADDRESS,'') <> '' THEN B.ADDRESS+' '+B.FAC_FRONT_NAME + '   ☎ ' + C.COM_TEL ELSE C.ADDRESS+' '+C.COM_NAME + '   ☎ ' + C.COM_TEL END AS COM_ADDR	"
sDef = sDef & " 	,IsNull(D.SUB2_CNT,0)	as SUB2_CNT																						"
sDef = sDef & " 	,D.AMT_1																							"
sDef = sDef & " 	,D.AMT_2																							"
sDef = sDef & " 	,D.AMT_3																							"
sDef = sDef & " 	,D.AMT_4																							"
sDef = sDef & " 	,D.AMT_5																							"
sDef = sDef & " 	,D.AMT_6																							"
sDef = sDef & " 	,D.AMT_7																							"
sDef = sDef & " 	,D.AMT_8																							"
sDef = sDef & " 	,D.AMT_9																							"
sDef = sDef & " 	,D.TOTAL_AMT																						"
sDef = sDef & " 	,'사번 : '+ISNULL(A.EMP_NO,'')+' 입사일 : '+ISNULL(A.ENTER_DATE,'')+' 퇴사일 : '+ISNULL(A.RETIRE_DATE,'')	AS	HEADER_DATA	"
sDef = sDef & " FROM																									"
sDef = sDef & " 	TB1001 A																							"
sDef = sDef & " 	LEFT OUTER JOIN Asp_COMMON.DBO.TB7002 B																	"
sDef = sDef & " 	ON A.COM_CODE = B.COM_CODE																			"
sDef = sDef & " 	AND A.FAC_CODE = B.FAC_CODE																			"
sDef = sDef & " 	LEFT OUTER JOIN Asp_COMMON.DBO.TB7001 C																	"
sDef = sDef & " 	ON B.COM_CODE = C.COM_CODE																			"
sDef = sDef & " 	LEFT OUTER JOIN (																					"
sDef = sDef & " 		SELECT 																							"
sDef = sDef & " 			ISNULL(COUNT(A.EMP_NO),0) -"& Limit_Cnt &" AS SUB2_CNT										"
sDef = sDef & " 			,A.COM_CODE																					"
sDef = sDef & " 			,A.EMP_NO																					"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A010' THEN A.DONATION_AMT ELSE 0 END) AS AMT_1			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A020' THEN A.DONATION_AMT ELSE 0 END) AS AMT_2			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A021' THEN A.DONATION_AMT ELSE 0 END) AS AMT_3			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A030' THEN A.DONATION_AMT ELSE 0 END) AS AMT_4			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A031' THEN A.DONATION_AMT ELSE 0 END) AS AMT_5			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A040' THEN A.DONATION_AMT ELSE 0 END) AS AMT_6			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A041' THEN A.DONATION_AMT ELSE 0 END) AS AMT_7			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A042' THEN A.DONATION_AMT ELSE 0 END) AS AMT_8			"
sDef = sDef & " 			,SUM(CASE WHEN A.DONATION_TYPE = 'A050' THEN A.DONATION_AMT ELSE 0 END) AS AMT_9			"
sDef = sDef & " 			,(SUM(CASE WHEN A.DONATION_TYPE = 'A010' THEN A.DONATION_AMT ELSE 0 END)					"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A020' THEN A.DONATION_AMT ELSE 0 END)						"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A021' THEN A.DONATION_AMT ELSE 0 END)						"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A030' THEN A.DONATION_AMT ELSE 0 END)						"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A031' THEN A.DONATION_AMT ELSE 0 END)						"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A040' THEN A.DONATION_AMT ELSE 0 END)						"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A041' THEN A.DONATION_AMT ELSE 0 END)						"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A042' THEN A.DONATION_AMT ELSE 0 END)						"
sDef = sDef & " 			+SUM(CASE WHEN A.DONATION_TYPE = 'A050' THEN A.DONATION_AMT ELSE 0 END)) AS TOTAL_AMT 		"
sDef = sDef & " 		FROM 																							"
sDef = sDef & " 			TB6013 A																					"
sDef = sDef & " 		WHERE 	1=1																						"
sDef = sDef & " 		AND 	A.COM_CODE = '"& Com_Code &"'															"
sDef = sDef & " 		AND 	A.EMP_NO BETWEEN '" & Emp_No_From &"' AND '"& Emp_No_To &"'								"
sDef = sDef & " 		And	A.BASE_YEAR = '"& Base_Year &"'					"
sDef = sDef & " 		GROUP BY																						"
sDef = sDef & " 			A.EMP_NO																					"
sDef = sDef & " 			,A.EMP_NO																					"
sDef = sDef & " 			,A.COM_CODE)D																				"
sDef = sDef & " 	ON A.COM_CODE = D.COM_CODE																			"
sDef = sDef & " 	AND A.EMP_NO = D.EMP_NO																				"
sDef = sDef & " WHERE																									"
sDef = sDef & " 	1=1																									"
sDef = sDef & " 	AND A.COM_CODE = '" & Com_Code & "'																	"
sDef = sDef & "		AND A.EMP_NO BETWEEN '" & Emp_No_From &"' AND '"& Emp_No_To &"'										"
sDef = sDef & " ORDER BY	EMP_NO																						"


'Response.Write "DefaultDatabase >> " & Dbcon.DefaultDatabase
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
	sDef1 = sDef1 & " SELECT 																		"
	sDef1 = sDef1 & " 	COMMON.DBO.F_FINDCODE('AAAA','65',A.DONATION_TYPE) AS DONATION_TYPE			"
	sDef1 = sDef1 & " 	,RIGHT(A.DONATION_TYPE,2) AS DONATION_CODE									"
	sDef1 = sDef1 & " 	,A.DONATION_YYMM  AS DONATION_YYMM											"
	sDef1 = sDef1 & " 	,A.DONATION_NAME AS DONATION_NAME											"
	sDef1 = sDef1 & " 	,A.DONATION_REGI_NO AS DONATION_REGI_NO										"
	sDef1 = sDef1 & " 	,A.DONATION_AMT AS DONATION_AMT												"
	sDef1 = sDef1 & " 	,A.K_NAME	AS	K_NAME														"
	sDef1 = sDef1 & " 	,A.JUMIN_NO	AS	JUMIN_NO													"
	sDef1 = sDef1 & " 	,CASE WHEN B.RELATION = 'A000' THEN '거주자' WHEN B.RELATION = 'A001' THEN '배우자' WHEN B.RELATION = 'A021' THEN '직계비속' ELSE '' END	AS RELATION	"
	sDef1 = sDef1 & " FROM 																			"
	sDef1 = sDef1 & " 		TB6013 A																"
	sDef1 = sDef1 & " 	LEFT OUTER JOIN TB6008 B													"
	sDef1 = sDef1 & " 	ON	A.COM_CODE		= B.COM_CODE											"
	sDef1 = sDef1 & " 	AND	A.BASE_YEAR		= B.BASE_YEAR											"
	sDef1 = sDef1 & " 	AND	A.EMP_NO		= B.EMP_NO												"
	sDef1 = sDef1 & " 	AND	A.TAX_DEDU_NUM	= B.NUM													"

	sDef1 = sDef1 & " WHERE 																		"
	sDef1 = sDef1 & "  	A.COM_CODE = '" & Com_Code & "'												"
	sDef1 = sDef1 & " 	And A.BASE_YEAR = '" & Base_Year & "'										"
	
	

	While Not Rs.EOF
		
		Emp_No = Rs("Emp_No")
		Com_Name = Rs("Com_Name")
		Regi_No = Rs("Regi_No")
		K_Name = Rs("K_Name")
		Jumin_No = Rs("Jumin_No")
		Address = Rs("Address")
		Com_Addr = Rs("Com_Addr")
		Sub2_Cnt = Rs("Sub2_Cnt")
		
		Amt_1 = Rs("Amt_1")
		Amt_2 = Rs("Amt_2")
		Amt_3 = Rs("Amt_3")
		Amt_4 = Rs("Amt_4")
		Amt_5 = Rs("Amt_5")
		Amt_6 = Rs("Amt_6")
		Amt_7 = Rs("Amt_7")
		Amt_8 = Rs("Amt_8")
		Amt_9 = Rs("Amt_9")
		Total_Amt = Rs("Total_Amt")
		HEADER_DATA = Rs("HEADER_DATA")

		'서브리포트

		sDef2 = sDef1 & " 	And A.EMP_NO = '" & Emp_No & "'"
		sDef2 = sDef2 & " ORDER BY 	 																	"
		sDef2 = sDef2 & " 	CASE WHEN A.DONATION_TYPE = 'A020' THEN 'A000' ELSE A.DONATION_TYPE END		"
		sDef2 = sDef2 & " 	,A.DONATION_YYMM															"
		
		Set Rs1 = Dbcon.Execute(sDef2)
		
		Medi_Detail_Cnt = Rs1.RecordCount
				
%>
	<DETAIL>
		<COM_NAME><%="<![CDATA[" & COM_NAME & "]]>"%></COM_NAME>
		<REGI_NO><%=Regi_No%></REGI_NO>
		<K_NAME><%=K_Name%></K_NAME>
		<JUMIN_NO><%=Jumin_No%></JUMIN_NO>
		<ADDRESS><%="<![CDATA[" & ADDRESS & "]]>"%></ADDRESS>
		<COM_ADDR><%=Com_Addr%></COM_ADDR>
		<AMT_1><%=Amt_1%></AMT_1>
		<AMT_2><%=Amt_2%></AMT_2>
		<AMT_3><%=Amt_3%></AMT_3>
		<AMT_4><%=Amt_4%></AMT_4>
		<AMT_5><%=Amt_5%></AMT_5>
		<AMT_6><%=Amt_6%></AMT_6>
		<AMT_7><%=Amt_7%></AMT_7>
		<AMT_8><%=Amt_8%></AMT_8>
		<AMT_9><%=Amt_9%></AMT_9>
		<TOTAL_AMT><%=Total_Amt%></TOTAL_AMT>
		<HEADER_DATA><%="<![CDATA[" & HEADER_DATA & "]]>"%></HEADER_DATA>
		<SUB2_CNT><%=Sub2_Cnt%></SUB2_CNT>
		<%
		i = 1
		While Not Rs1.EOF
			If i <= Limit_Cnt Then
		%>
		<DETAIL_SUBREPORT_1>
			<DONATION_TYPE><%=Rs1("Donation_Type")%></DONATION_TYPE>
			<DONATION_CODE><%=Rs1("Donation_Code")%></DONATION_CODE>
			<DONATION_YYMM><%=Rs1("Donation_Yymm")%></DONATION_YYMM>
			<DONATION_NAME><%=Rs1("Donation_Name")%></DONATION_NAME>
			<DONATION_REGI_NO><%=Rs1("Donation_Regi_No")%></DONATION_REGI_NO>
			<DONATION_AMT><%=Rs1("Donation_Amt")%></DONATION_AMT>
			<K_NAME><%=Rs1("K_NAME")%></K_NAME>
			<JUMIN_NO><%=Rs1("JUMIN_NO")%></JUMIN_NO>
			<RELATION><%=Rs1("RELATION")%></RELATION>
		</DETAIL_SUBREPORT_1>
		<%
			Else
		%>
		<DETAIL_SUBREPORT_2>
			<DONATION_TYPE><%=Rs1("Donation_Type")%></DONATION_TYPE>
			<DONATION_CODE><%=Rs1("Donation_Code")%></DONATION_CODE>
			<DONATION_YYMM><%=Rs1("Donation_Yymm")%></DONATION_YYMM>
			<DONATION_NAME><%=Rs1("Donation_Name")%></DONATION_NAME>
			<DONATION_REGI_NO><%=Rs1("Donation_Regi_No")%></DONATION_REGI_NO>
			<DONATION_AMT><%=Rs1("Donation_Amt")%></DONATION_AMT>
			<K_NAME><%=Rs1("K_NAME")%></K_NAME>
			<JUMIN_NO><%=Rs1("JUMIN_NO")%></JUMIN_NO>
			<RELATION><%=Rs1("RELATION")%></RELATION>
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
			<DONATION_TYPE></DONATION_TYPE>
			<DONATION_CODE></DONATION_CODE>
			<DONATION_YYMM></DONATION_YYMM>
			<DONATION_NAME></DONATION_NAME>
			<DONATION_REGI_NO></DONATION_REGI_NO>
			<DONATION_AMT></DONATION_AMT>
			<K_NAME></K_NAME>
			<JUMIN_NO></JUMIN_NO>
			<RELATION></RELATION>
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
