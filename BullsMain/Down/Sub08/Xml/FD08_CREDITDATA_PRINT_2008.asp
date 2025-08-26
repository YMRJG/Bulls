<%

Com_Code = Request("Com_Code")

%>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Dim Limit_Cnt

Limit_Cnt = 4
Base_Year = Request("Base_Year")
Emp_No_From = Request("Emp_No_From")
Emp_No_To = Request("Emp_No_To")

sDef = ""
sDef = sDef & " SELECT																									"
sDef = sDef & " 	"& Base_Year &"	AS BASE_YEAR																		"
sDef = sDef & " 	,A.EMP_NO																							"
sDef = sDef & " 	,A.K_NAME AS K_NAME																					"
sDef = sDef & " 	,A.JUMIN_NO1 AS JUMIN_NO														"
sDef = sDef & " 	,A.ADDRESS AS ADDRESS																				"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_FRONT_NAME,'') <> '' THEN B.FAC_FRONT_NAME ELSE C.COM_NAME END  AS COM_NAME	"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_FRONT_NAME,'') <> '' THEN B.FAC_FRONT_NAME ELSE C.COM_NAME END +SPACE(1)+'귀하' AS COM_NAME_1	"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_BOSS_NAME,'') <> '' THEN B.FAC_BOSS_NAME ELSE C.BOSS_NAME END AS BOSS_NAME	"
sDef = sDef & " 	,CASE WHEN ISNULL(B.FAC_REGI_NO,'') <> '' THEN B.FAC_REGI_NO ELSE C.REGI_NO END AS REGI_NO 		"
sDef = sDef & " 	,CASE WHEN ISNULL(B.ADDRESS,'') <> '' THEN B.ADDRESS ELSE C.ADDRESS END AS COM_ADDR			"
sDef = sDef & " 	,CONVERT(VARCHAR,YEAR(GETDATE())) + '년 ' + CONVERT(VARCHAR, MONTH(GETDATE())) + '월 ' + CONVERT(VARCHAR,DAY(GETDATE())) + '일 ' AS PRINT_DATE"
sDef = sDef & " 	,ISNULL(D.SUB2_CNT,0) AS SUB2_CNT						"
sDef = sDef & " 	,ISNULL(D.TOT_ETC_CREDIT_CARD,0)		AS	TOT_ETC_CREDIT_CARD	"
sDef = sDef & " 	,ISNULL(D.TOT_NTS_CREDIT_CARD,0)	        AS	TOT_NTS_CREDIT_CARD	"
sDef = sDef & " 	,ISNULL(D.TOT_ETC_MEDI_CARD,0)	        	AS	TOT_ETC_MEDI_CARD	"
sDef = sDef & " 	,ISNULL(D.TOT_NTS_MEDI_CARD,0)	        	AS	TOT_NTS_MEDI_CARD	"
sDef = sDef & " 	,ISNULL(D.ETC_CREDIT_CARD1,0)	        	AS	ETC_CREDIT_CARD1	"
sDef = sDef & " 	,ISNULL(D.NTS_CREDIT_CARD1,0)	        	AS	NTS_CREDIT_CARD1	"
sDef = sDef & " 	,ISNULL(D.NTS_CREDIT_CARD2,0)	        	AS	NTS_CREDIT_CARD2	"
sDef = sDef & " 	,ISNULL(D.ETC_CREDIT_CARD3,0)	        	AS	ETC_CREDIT_CARD3	"
sDef = sDef & " 	,ISNULL(D.NTS_CREDIT_CARD3,0)	        	AS	NTS_CREDIT_CARD3	"
sDef = sDef & " 	,ISNULL(D.ETC_CREDIT_CARD4,0)	        	AS	ETC_CREDIT_CARD4	"
sDef = sDef & " 	,ISNULL(D.NTS_CREDIT_CARD4,0)	        	AS	NTS_CREDIT_CARD4	"
sDef = sDef & " 	,ISNULL(D.NTS_CREDIT_CARD5,0)	        	AS	NTS_CREDIT_CARD5	"
sDef = sDef & " 	,ISNULL(D.CREDIT_CARD6,0)	        	AS	TOT_CREDIT_CARD6		"
sDef = sDef & " 	,'사번 : '+ISNULL(A.EMP_NO,'')										"
sDef = sDef & " 	+' 입사일 : '+ISNULL(A.ENTER_DATE,'')								"
sDef = sDef & " 	+' 퇴사일 : ' +ISNULL(A.RETIRE_DATE,'') 	AS HEADER_DATA			"
'sDef = sDef & " 	+' 부서명 : ' +ISNULL(dbo.F_DEPT_NAME(A.Com_Code,A.Emp_No),'') AS HEADER_DATA						"
sDef = sDef & " FROM																									"
sDef = sDef & " 	TB1001 A																							"
sDef = sDef & " 	LEFT OUTER JOIN ASP_COMMON.DBO.TB7002 B											"
sDef = sDef & " 	ON A.COM_CODE = B.COM_CODE												"
sDef = sDef & " 	AND A.FAC_CODE = B.FAC_CODE												"
sDef = sDef & " 	LEFT OUTER JOIN ASP_COMMON.DBO.TB7001 C											"
sDef = sDef & " 	ON B.COM_CODE = C.COM_CODE												"
sDef = sDef & " 	LEFT OUTER JOIN (													"
sDef = sDef & " 		SELECT 														"
sDef = sDef & " 			ISNULL(COUNT(A.EMP_NO),0) - "& Limit_Cnt &" AS SUB2_CNT							"
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END 		"
sDef = sDef & " 			+CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)		AS TOT_ETC_CREDIT_CARD	"	'-- 병원외 사용액 기타자료 합계
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END                              "	
sDef = sDef & " 			+ISNULL(A.CREDIT_CARD2,0)                                                                                              	"        
sDef = sDef & " 			+CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)		AS TOT_NTS_CREDIT_CARD	"	'-- 병원외 사용액 국세청자료 합계
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END)	AS TOT_ETC_MEDI_CARD	"	'-- 병원 사용액 기타자료 합계
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END                              "	
sDef = sDef & " 			+ISNULL(A.CREDIT_CARD5,0))									AS TOT_NTS_MEDI_CARD	"	'-- 병원 사용액 국세청자료 합계
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END)	AS ETC_CREDIT_CARD1	"	'-- 직불/신용카드 기타자료
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END)	AS NTS_CREDIT_CARD1	"	'-- 직불/신용카드 국세청자료
sDef = sDef & " 			,SUM(ISNULL(A.CREDIT_CARD2,0))									AS NTS_CREDIT_CARD2	"	'-- 현금영수증 국세청
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)	AS ETC_CREDIT_CARD3	"	'-- 학원비지로 기타자료
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)	AS NTS_CREDIT_CARD3	"	'-- 학원비지로 국세청자료
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END)	AS ETC_CREDIT_CARD4	"	'-- (의료기관)직불/신용카드 기타자료
sDef = sDef & " 			,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END)	AS NTS_CREDIT_CARD4	"	'-- (의료기관)직불/신용카드 국세청자료
sDef = sDef & " 			,SUM(ISNULL(A.CREDIT_CARD5,0))									AS NTS_CREDIT_CARD5	"	'-- (의료기관)현금영수증 국세청자료
sDef = sDef & " 			,SUM(ISNULL(A.CREDIT_CARD6,0))									AS CREDIT_CARD6		"	' 적용제외분	
sDef = sDef & " 			,A.COM_CODE												"
sDef = sDef & " 			,A.EMP_NO												"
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


	While Not Rs.EOF


		Base_Year = Rs("Base_Year")
		Emp_No = Rs("Emp_No")
		K_Name = Rs("K_Name")
		Jumin_No = Rs("Jumin_No")
		Address = Rs("Address")
		Com_Name = Rs("Com_Name")
		Com_Name_1 = Rs("Com_Name_1")		
		Print_Date = Rs("Print_Date")
		Boss_Name = Rs("Boss_Name")
		Regi_No = Rs("Regi_No")
		Com_Addr = Rs("Com_Addr")
		Sub2_Cnt = Rs("Sub2_Cnt")
		TOT_ETC_CREDIT_CARD	=	Rs("TOT_ETC_CREDIT_CARD")	
		TOT_NTS_CREDIT_CARD	=	Rs("TOT_NTS_CREDIT_CARD")	
		TOT_ETC_MEDI_CARD	=	Rs("TOT_ETC_MEDI_CARD")
		TOT_NTS_MEDI_CARD	=	Rs("TOT_NTS_MEDI_CARD")
		ETC_CREDIT_CARD1	=	Rs("ETC_CREDIT_CARD1")
		NTS_CREDIT_CARD1	=	Rs("NTS_CREDIT_CARD1")
		NTS_CREDIT_CARD2	=	Rs("NTS_CREDIT_CARD2")
		ETC_CREDIT_CARD3	=	Rs("ETC_CREDIT_CARD3")
		NTS_CREDIT_CARD3	=	Rs("NTS_CREDIT_CARD3")
		ETC_CREDIT_CARD4	=	Rs("ETC_CREDIT_CARD4")
		NTS_CREDIT_CARD4	=	Rs("NTS_CREDIT_CARD4")
		NTS_CREDIT_CARD5	=	Rs("NTS_CREDIT_CARD5")
		TOT_CREDIT_CARD6	=	Rs("TOT_CREDIT_CARD6")
		TOT_MEDI_TOTAL_AMT	=	CDBL(TOT_ETC_MEDI_CARD)+CDBL(TOT_NTS_MEDI_CARD)

		HEADER_DATA = Rs("HEADER_DATA")

		'서브리포트

		SDEF1 = ""
		SDEF1 = SDEF1 & " SELECT 															"	'			
		SDEF1 = SDEF1 & " 		 CASE WHEN B.FOREIGNER = 'Y' THEN '9' ELSE '1' END 						AS IN_OUT_GUBUN		"	'-- 내외국인구분
		SDEF1 = SDEF1 & " 		,C.REF_KEY1 											AS REL_CODE		"	'-- 부양가족코드
		SDEF1 = SDEF1 & " 		,B.K_NAME 											AS CREDIT_NAME		"	'-- 부양가족명
		SDEF1 = SDEF1 & " 		,SUBSTRING(B.JUMIN_NO,1,6) 											AS CREDIT_JUMIN_NO	"	'-- 부양가족 주민번호
		SDEF1 = SDEF1 & "		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END                              "	'
		SDEF1 = SDEF1 & "	 	+CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)		AS TOT_ETC_CREDIT_CARD	"	'-- 병원외 사용액 기타자료 합계
		SDEF1 = SDEF1 & "		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END                              "	'
		SDEF1 = SDEF1 & "        	+ISNULL(A.CREDIT_CARD2,0)                                                                                              "	'
		SDEF1 = SDEF1 & "		+CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)		AS TOT_NTS_CREDIT_CARD	"	'-- 병원외 사용액 국세청자료 합계
		SDEF1 = SDEF1 & " 		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END)	AS TOT_ETC_MEDI_CARD	"	'-- 병원 사용액 기타자료 합계
		SDEF1 = SDEF1 & "		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END                              "	'
		SDEF1 = SDEF1 & "		+ISNULL(A.CREDIT_CARD5,0))									AS TOT_NTS_MEDI_CARD	"	'-- 병원 사용액 국세청자료 합계
		SDEF1 = SDEF1 & " 		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END)	AS ETC_CREDIT_CARD1	"	'-- 직불/신용카드 기타자료
		SDEF1 = SDEF1 & "		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD1,0) ELSE 0 END)	AS NTS_CREDIT_CARD1	"	'-- 직불/신용카드 국세청자료
		SDEF1 = SDEF1 & " 		,SUM(ISNULL(A.CREDIT_CARD2,0))									AS NTS_CREDIT_CARD2	"	'-- 현금영수증 국세청
		SDEF1 = SDEF1 & " 		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)	AS ETC_CREDIT_CARD3	"	'-- 학원비지로 기타자료
		SDEF1 = SDEF1 & "		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD3,0) ELSE 0 END)	AS NTS_CREDIT_CARD3	"	'-- 학원비지로 국세청자료
		SDEF1 = SDEF1 & " 		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A010' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END)	AS ETC_CREDIT_CARD4	"	'-- (의료기관)직불/신용카드 기타자료
		SDEF1 = SDEF1 & "		,SUM(CASE WHEN ISNULL(NTS_DATA_GUBUN,'') = 'A020' THEN ISNULL(A.CREDIT_CARD4,0) ELSE 0 END)	AS NTS_CREDIT_CARD4	"	'-- (의료기관)직불/신용카드 국세청자료
		SDEF1 = SDEF1 & "		,SUM(ISNULL(A.CREDIT_CARD5,0))									AS NTS_CREDIT_CARD5	"	'-- (의료기관)현금영수증 국세청자료
		SDEF1 = SDEF1 & " FROM 																"	
		SDEF1 = SDEF1 & " 		TB6023 A														"	
		SDEF1 = SDEF1 & " 		LEFT OUTER JOIN TB6008 B												"	
		SDEF1 = SDEF1 & " 		ON A.COM_CODE = B.COM_CODE												"	
		SDEF1 = SDEF1 & " 		AND A.EMP_NO = B.EMP_NO													"	
		SDEF1 = SDEF1 & " 		AND A.TAX_DEDU_NUM = B.NUM												"	
		SDEF1 = SDEF1 & " 		AND A.BASE_YEAR = B.BASE_YEAR										                "	
		SDEF1 = SDEF1 & " 		LEFT OUTER JOIN COMMON.DBO.TB7030 C											"	
		SDEF1 = SDEF1 & " 		ON B.RELATION = C.SMALL_CODE												"	
		SDEF1 = SDEF1 & " 		AND C.COM_CODE = 'AAAA'													"	
		SDEF1 = SDEF1 & " 		AND C.LARGE_CODE = '06'													"	
		SDEF1 = SDEF1 & " WHERE 																"	
		SDEF1 = SDEF1 & "  		A.COM_CODE = '"& Com_Code &"'											        "	
		SDEF1 = SDEF1 & " 		AND A.BASE_YEAR = '"& Base_Year &"'									                "	
		SDEF1 = SDEF1 & " 		AND A.EMP_NO = '"& Emp_No &"'	                                                                                        "	
		SDEF1 = SDEF1 & " GROUP BY 	 CASE WHEN B.FOREIGNER = 'Y' THEN '9' ELSE '1' END                                                                     "	
		SDEF1 = SDEF1 & " 		,C.REF_KEY1                                                                                                             "	
		SDEF1 = SDEF1 & " 		,B.K_NAME                                                                                                               "	
		SDEF1 = SDEF1 & " 		,B.JUMIN_NO                                                                                                             "																							
		
		Set Rs1 = Dbcon.Execute(sDef1)
		
		Medi_Detail_Cnt = Rs1.RecordCount
		
		'RESPONSE.WRITE "<sDef>" & sDef2 & "</sDef>" '--------------------------------지울것
				
%>
	<DETAIL>
		<K_NAME><%=K_Name%></K_NAME>
		<JUMIN_NO><%=Jumin_No%></JUMIN_NO>
		<ADDRESS><%="<![CDATA[" & ADDRESS & "]]>"%></ADDRESS>
		<COM_NAME><%="<![CDATA[" & COM_NAME & "]]>"%></COM_NAME>
		<COM_NAME_1><%="<![CDATA[" & COM_NAME_1 & "]]>"%></COM_NAME_1>		
		<BOSS_NAME><%=Boss_Name%></BOSS_NAME>
		<REGI_NO><%=REGI_NO%></REGI_NO>
		<COM_ADDR><%=COM_ADDR%></COM_ADDR>
		<TOT_ETC_CREDIT_CARD>	<%=TOT_ETC_CREDIT_CARD%>	</TOT_ETC_CREDIT_CARD>	
		<TOT_NTS_CREDIT_CARD>	<%=TOT_NTS_CREDIT_CARD%>        </TOT_NTS_CREDIT_CARD>	
		<TOT_ETC_MEDI_CARD>	<%=TOT_ETC_MEDI_CARD%>          </TOT_ETC_MEDI_CARD>	
		<TOT_NTS_MEDI_CARD>	<%=TOT_NTS_MEDI_CARD%>          </TOT_NTS_MEDI_CARD>	
		<ETC_CREDIT_CARD1>	<%=ETC_CREDIT_CARD1%>           </ETC_CREDIT_CARD1>	
		<NTS_CREDIT_CARD1>	<%=NTS_CREDIT_CARD1%>           </NTS_CREDIT_CARD1>	
		<NTS_CREDIT_CARD2>	<%=NTS_CREDIT_CARD2%>           </NTS_CREDIT_CARD2>	
		<ETC_CREDIT_CARD3>	<%=ETC_CREDIT_CARD3%>           </ETC_CREDIT_CARD3>	
		<NTS_CREDIT_CARD3>	<%=NTS_CREDIT_CARD3%>           </NTS_CREDIT_CARD3>	
		<ETC_CREDIT_CARD4>	<%=ETC_CREDIT_CARD4%>           </ETC_CREDIT_CARD4>	
		<NTS_CREDIT_CARD4>	<%=NTS_CREDIT_CARD4%>           </NTS_CREDIT_CARD4>	
		<NTS_CREDIT_CARD5>	<%=NTS_CREDIT_CARD5%>           </NTS_CREDIT_CARD5>
		<TOT_CREDIT_CARD6>	<%=TOT_CREDIT_CARD6%>		</TOT_CREDIT_CARD6>
		<TOT_MEDI_TOTAL_AMT>	<%=TOT_MEDI_TOTAL_AMT%>		</TOT_MEDI_TOTAL_AMT>
		<PRINT_DATE><%=Print_Date%></PRINT_DATE>
		<CALCU_AMT1></CALCU_AMT1>
		<CALCU_AMT2></CALCU_AMT2>
		<CALCU_AMT3></CALCU_AMT3>
		<CALCU_AMT4></CALCU_AMT4>
		<CALCU_AMT5></CALCU_AMT5>
		<CALCU_AMT6></CALCU_AMT6>
		<HEADER_DATA><%="<![CDATA[" & HEADER_DATA & "]]>"%></HEADER_DATA>
		<SUB2_CNT><%=Sub2_Cnt%></SUB2_CNT>
		<%
		i = 1
		While Not Rs1.EOF
			If i <= Limit_Cnt Then
		%>
		<DETAIL_SUBREPORT_1>
			<IN_OUT_GUBUN>		<%=Rs1("IN_OUT_GUBUN")%>		</IN_OUT_GUBUN>			
			<REL_CODE>              <%=Rs1("REL_CODE")%>                    </REL_CODE>              
			<CREDIT_NAME>           <%=Rs1("CREDIT_NAME")%>                 </CREDIT_NAME>           
			<CREDIT_JUMIN_NO>       <%=Rs1("CREDIT_JUMIN_NO")%>             </CREDIT_JUMIN_NO>       
			<TOT_ETC_CREDIT_CARD>   <%=Rs1("TOT_ETC_CREDIT_CARD")%>         </TOT_ETC_CREDIT_CARD>   
			<TOT_NTS_CREDIT_CARD>   <%=Rs1("TOT_NTS_CREDIT_CARD")%>         </TOT_NTS_CREDIT_CARD>   
			<TOT_NTS_MEDI_CARD>     <%=Rs1("TOT_NTS_MEDI_CARD")%>           </TOT_NTS_MEDI_CARD>     
			<TOT_ETC_MEDI_CARD>     <%=Rs1("TOT_ETC_MEDI_CARD")%>           </TOT_ETC_MEDI_CARD>     
			<ETC_CREDIT_CARD1>      <%=Rs1("ETC_CREDIT_CARD1")%>            </ETC_CREDIT_CARD1>      
			<NTS_CREDIT_CARD1>      <%=Rs1("NTS_CREDIT_CARD1")%>            </NTS_CREDIT_CARD1>      
			<NTS_CREDIT_CARD2>      <%=Rs1("NTS_CREDIT_CARD2")%>            </NTS_CREDIT_CARD2>      
			<ETC_CREDIT_CARD3>      <%=Rs1("ETC_CREDIT_CARD3")%>            </ETC_CREDIT_CARD3>      
			<NTS_CREDIT_CARD3>      <%=Rs1("NTS_CREDIT_CARD3")%>            </NTS_CREDIT_CARD3>      
			<ETC_CREDIT_CARD4>      <%=Rs1("ETC_CREDIT_CARD4")%>            </ETC_CREDIT_CARD4>      
			<NTS_CREDIT_CARD4>      <%=Rs1("NTS_CREDIT_CARD4")%>            </NTS_CREDIT_CARD4>      
			<NTS_CREDIT_CARD5>      <%=Rs1("NTS_CREDIT_CARD5")%>            </NTS_CREDIT_CARD5>      
		</DETAIL_SUBREPORT_1>
		<%
			Else
		%>
		<DETAIL_SUBREPORT_2>
			<IN_OUT_GUBUN>		<%=Rs1("IN_OUT_GUBUN")%>		</IN_OUT_GUBUN>			
			<REL_CODE>              <%=Rs1("REL_CODE")%>                    </REL_CODE>              
			<CREDIT_NAME>           <%=Rs1("CREDIT_NAME")%>                 </CREDIT_NAME>           
			<CREDIT_JUMIN_NO>       <%=Rs1("CREDIT_JUMIN_NO")%>             </CREDIT_JUMIN_NO>       
			<TOT_ETC_CREDIT_CARD>   <%=Rs1("TOT_ETC_CREDIT_CARD")%>         </TOT_ETC_CREDIT_CARD>   
			<TOT_NTS_CREDIT_CARD>   <%=Rs1("TOT_NTS_CREDIT_CARD")%>         </TOT_NTS_CREDIT_CARD>   
			<TOT_NTS_MEDI_CARD>     <%=Rs1("TOT_NTS_MEDI_CARD")%>           </TOT_NTS_MEDI_CARD>     
			<TOT_ETC_MEDI_CARD>     <%=Rs1("TOT_ETC_MEDI_CARD")%>           </TOT_ETC_MEDI_CARD>     
			<ETC_CREDIT_CARD1>      <%=Rs1("ETC_CREDIT_CARD1")%>            </ETC_CREDIT_CARD1>      
			<NTS_CREDIT_CARD1>      <%=Rs1("NTS_CREDIT_CARD1")%>            </NTS_CREDIT_CARD1>      
			<NTS_CREDIT_CARD2>      <%=Rs1("NTS_CREDIT_CARD2")%>            </NTS_CREDIT_CARD2>      
			<ETC_CREDIT_CARD3>      <%=Rs1("ETC_CREDIT_CARD3")%>            </ETC_CREDIT_CARD3>      
			<NTS_CREDIT_CARD3>      <%=Rs1("NTS_CREDIT_CARD3")%>            </NTS_CREDIT_CARD3>      
			<ETC_CREDIT_CARD4>      <%=Rs1("ETC_CREDIT_CARD4")%>            </ETC_CREDIT_CARD4>      
			<NTS_CREDIT_CARD4>      <%=Rs1("NTS_CREDIT_CARD4")%>            </NTS_CREDIT_CARD4>      
			<NTS_CREDIT_CARD5>      <%=Rs1("NTS_CREDIT_CARD5")%>            </NTS_CREDIT_CARD5>      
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
			<IN_OUT_GUBUN>		</IN_OUT_GUBUN>		
			<REL_CODE>             </REL_CODE>             
			<CREDIT_NAME>          </CREDIT_NAME>          
			<CREDIT_JUMIN_NO>      </CREDIT_JUMIN_NO>      
			<TOT_ETC_CREDIT_CARD>  </TOT_ETC_CREDIT_CARD>  
			<TOT_NTS_CREDIT_CARD>  </TOT_NTS_CREDIT_CARD>  
			<TOT_NTS_MEDI_CARD>    </TOT_NTS_MEDI_CARD>    
			<TOT_ETC_MEDI_CARD>    </TOT_ETC_MEDI_CARD>    
			<ETC_CREDIT_CARD1>     </ETC_CREDIT_CARD1>     
			<NTS_CREDIT_CARD1>     </NTS_CREDIT_CARD1>     
			<NTS_CREDIT_CARD2>     </NTS_CREDIT_CARD2>     
			<ETC_CREDIT_CARD3>     </ETC_CREDIT_CARD3>     
			<NTS_CREDIT_CARD3>     </NTS_CREDIT_CARD3>     
			<ETC_CREDIT_CARD4>     </ETC_CREDIT_CARD4>     
			<NTS_CREDIT_CARD4>     </NTS_CREDIT_CARD4>     
			<NTS_CREDIT_CARD5>     </NTS_CREDIT_CARD5>     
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
