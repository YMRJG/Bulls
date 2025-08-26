<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

idx = MyRequest(Request("idx"),"x")
Rcpt_Gubun = MyRequest(Request("Rcpt_Gubun"),"x")
Base_Yymm = MyRequest(Request("Base_Yymm"),"x")
Fac_Code = MyRequest(Request("Fac_Code"),"x")

If Rcpt_Gubun = "" Then
	Rcpt_Gubun = "A003"
End If 

If Rcpt_Gubun = "A001" Then 
	Rcpt_Name = "(발행자보고용)"
ElseIf Rcpt_Gubun = "A002" Then
	Rcpt_Name = "(소득자보관용)"
ElseIf Rcpt_Gubun = "A003" Then
	Rcpt_Name = "(발행자보관용)"
End If


'***************************************************메인쿼리*****************************************************************
sDef = ""
SDEF = SDEF & " SELECT"
SDEF = SDEF & "			 A.JIGUK_DATE   											AS JIGUK_DATE "
SDEF = SDEF & "			,CASE WHEN ISNULL(C.FAC_FRONT_NAME,'') <>'' THEN C.FAC_FRONT_NAME "
SDEF = SDEF & "				  ELSE B.COM_NAME END 										AS COM_NAME"

If Rcpt_Gubun <> "A002" Then 
	SDEF = SDEF & "			,CASE WHEN ISNULL(C.FAC_REGI_NO,'') <>'' 	THEN C.FAC_REGI_NO "
	SDEF = SDEF & "				  ELSE B.REGI_NO  END 										AS REGI_NO "
Else

	SDEF = SDEF & "			,''AS REGI_NO "
End If 
SDEF = SDEF & "			,CASE WHEN ISNULL(C.FAC_REGI_NO,'') <>'' 	THEN C.FAC_REGI_NO "
SDEF = SDEF & "				  ELSE B.REGI_NO  END 										AS REGI_NO "
SDEF = SDEF & "			,CASE WHEN ISNULL(C.FAC_BOSS_NAME,'') <>'' 	THEN C.FAC_BOSS_NAME "
SDEF = SDEF & "				  ELSE B.BOSS_NAME  END 									AS BOSS_NAME"
SDEF = SDEF & "			,CASE WHEN ISNULL(C.ADDRESS,'') <>'' 		THEN C.ADDRESS "
SDEF = SDEF & "				  ELSE B.ADDRESS  END 										AS COM_ADDR"
SDEF = SDEF & "			,B.COM_TEL												AS COM_TEL "
SDEF = SDEF & "			,B.BUBIN_NUM												AS BUBIN_NUM"
sDef = sDef & "     		,A.BASE_YYMM    											AS BASE_YYMM "
sDef = sDef & "			,A.INOUT_GUBUN1												AS INOUT_GUBUN1 "
sDef = sDef & "			,A.INOUT_GUBUN2												AS INOUT_GUBUN2 "
sDef = sDef & "			,A.INOUT_GUBUN3												AS INOUT_GUBUN3 "
sDef = sDef & "			,ISNULL(A.K_NAME,'')											AS K_NAME "
sDef = sDef & "     		,CASE WHEN ISNULL(A.TRADE_PERSON_SECTION,'') = 'A100' THEN A.REGI_NO 					"
sDef = sDef & "     		      WHEN ISNULL(A.TRADE_PERSON_SECTION,'') = 'A200' THEN A.JUMIN_NO1 + '-' + A.JUMIN_NO2		"
sDef = sDef & "     		 ELSE '' END 												AS JUMIN_NO "
sDef = sDef & "     		,A.ADDRESS  												AS ADDRESS "
'sDef = sDef & "     		,A.TAX_CODE  												AS TAX_CODE "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('60') THEN 'ν' ELSE '' END				 				AS TAX_CODE_1 		"
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('62') THEN 'ν' ELSE '' END 							AS TAX_CODE_2 		"
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('63') THEN 'ν' ELSE '' END 							AS TAX_CODE_3 		"
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('68') THEN 'ν' ELSE '' END 							AS TAX_CODE_4     "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('69') THEN 'ν' ELSE '' END 							AS TAX_CODE_5     "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('71') THEN 'ν' ELSE '' END 							AS TAX_CODE_6     "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('72') THEN 'ν' ELSE '' END 							AS TAX_CODE_7     "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('73') THEN 'ν' ELSE '' END 							AS TAX_CODE_8     "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('74') THEN 'ν' ELSE '' END 							AS TAX_CODE_9     "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('75') THEN 'ν' ELSE '' END 							AS TAX_CODE_10     "
sDef = sDef & "     ,CASE WHEN ISNULL(A.TAX_CODE,'') IN ('76') THEN 'ν' ELSE '' END 							AS TAX_CODE_11     "
sDef = sDef & "     		,A.JIGUK_TOTAL  											AS JIGUK_TOTAL "
sDef = sDef & "    		,A.REQ_AMT		   										AS REQ_AMT "
sDef = sDef & "    		,A.INCOME_TOTAL		   										AS INCOME_TOTAL "
sDef = sDef & "    		,A.TAX_RATE  												AS TAX_RATE "
sDef = sDef & "    		,A.DECI_INCOME   											AS DECI_INCOME "
sDef = sDef & "    		,A.DECI_JUMIN    											AS DECI_JUMIN "
sDef = sDef & "    		,A.DECI_LAW	    											AS DECI_LAW "
sDef = sDef & "    		,A.DECI_AFDC	    											AS DECI_AFDC "
sDef = sDef & "    		,A.DECI_INCOME + A.DECI_JUMIN + A.DECI_LAW + A.DECI_AFDC						AS CALCU_AMT"
sDef = sDef & " FROM		TB2211 A"
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7001 B"
sDef = sDef & "			On  A.Com_Code = B.Com_Code "
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7002 C"
sDef = sDef & "			On  A.Com_Code = C.Com_Code "
sDef = sDef & "			And A.Fac_Code = C.Fac_Code"
sDef = sDef & " WHERE	1 = 1"
sDef = sDef & " 	AND	A.COM_CODE = '"& Com_Code &"'"

If Fac_Code <> ""  Then
	sDef = sDef & "	AND A.FAC_CODE = '"& Fac_Code &"'	"
End If

If Base_Yymm <> "" Then 
	sDef = sDef & "	AND BASE_YYMM = '"& Base_Yymm &"'"
End If

sDef = sDef & "	AND ISNULL(INOUT_GUBUN1,'') = 'A001'	"

If idx <> "" Then
	sDef = sDef & "	And A.idx = '"& idx &"'"
End If


sDef = sDef & "	ORDER BY "
sDef = sDef & "				A.BASE_YYMM,A.JIGUK_DATE,A.K_NAME "


'***************************************************메인쿼리끝***************************************************************
Set Rs = Dbcon.Execute(sDef) 


Rs.Save Doc, 1 'adPersistXML

'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
<% While Not Rs.EOF 
	Print_Date = Rs("Jiguk_Date")
%>
	<Tax_Data>
		<Com_Name><%="<![CDATA[" & Rs("Com_Name") & "]]>"%></Com_Name>
		<Regi_No><%=Rs("Regi_No")%></Regi_No>
		<Bubin_Num><%=Rs("Bubin_Num")%></Bubin_Num>
		<Boss_Name><%="<![CDATA[" & Rs("Boss_Name") & "]]>"%></Boss_Name>
		<Com_Addr><%="<![CDATA[" & Rs("Com_Addr") & "]]>"%></Com_Addr>
		<Com_Tel><%=Rs("Com_Tel")%></Com_Tel>
		<Inout_Gubun1><%=Rs("Inout_Gubun1")%></Inout_Gubun1>
		<Inout_Gubun2><%=Rs("Inout_Gubun2")%></Inout_Gubun2>
		<Inout_Gubun3><%=Rs("Inout_Gubun3")%></Inout_Gubun3>
		<Jiguk_Date><%=Rs("Jiguk_Date")%></Jiguk_Date>
		<Base_Yymm><%=Rs("Base_Yymm")%></Base_Yymm>
		<K_Name><%=Rs("K_Name")%></K_Name>
		<Jumin_No><%=Rs("Jumin_No")%></Jumin_No>
		<Address><%="<![CDATA[" & Rs("Address") & "]]>"%></Address>
		<TAX_CODE_1><%=RS("TAX_CODE_1")%></TAX_CODE_1>
		<TAX_CODE_2><%=RS("TAX_CODE_2")%></TAX_CODE_2>
		<TAX_CODE_3><%=RS("TAX_CODE_3")%></TAX_CODE_3>				
		<TAX_CODE_4><%=RS("TAX_CODE_4")%></TAX_CODE_4>				
		<TAX_CODE_5><%=RS("TAX_CODE_5")%></TAX_CODE_5>				
		<TAX_CODE_6><%=RS("TAX_CODE_6")%></TAX_CODE_6>										
		
		<TAX_CODE_7><%=RS("TAX_CODE_7")%></TAX_CODE_7>										
		<TAX_CODE_8><%=RS("TAX_CODE_8")%></TAX_CODE_8>										
		<TAX_CODE_9><%=RS("TAX_CODE_9")%></TAX_CODE_9>										
		<TAX_CODE_10><%=RS("TAX_CODE_10")%></TAX_CODE_10>	
		<TAX_CODE_11><%=RS("TAX_CODE_11")%></TAX_CODE_11>				
		<Jiguk_Total><%=Rs("Jiguk_Total")%></Jiguk_Total>
		<Req_Amt><%=Rs("Req_Amt")%></Req_Amt>
		<Income_Total><%=Rs("Income_Total")%></Income_Total>
		<Tax_Rate><%=Rs("Tax_Rate")%></Tax_Rate>
		<Deci_Income><%=Rs("Deci_Income")%></Deci_Income>
		<Deci_Jumin><%=Rs("Deci_Jumin")%></Deci_Jumin>
		<Deci_Law><%=Rs("Deci_Law")%></Deci_Law>
		<Deci_Afdc><%=Rs("Deci_Afdc")%></Deci_Afdc>
		<Calcu_Amt><%=Rs("Calcu_Amt")%></Calcu_Amt>
		<Rcpt_Name><%=Rcpt_Name%></Rcpt_Name>
		
		<RCPT_GUBUN><%=Rcpt_Gubun%></RCPT_GUBUN>
				
		<Com_Print>징수(보고)의무자  <%="<![CDATA[" & Rs("Boss_Name") & "]]>"%> (서명 또는 인)</Com_Print>
		<KName_Print><%="<![CDATA[" & Rs("K_Name") & "]]>"%>  귀하</KName_Print>
		<Print_Date> <%=Print_Date%></Print_Date></Tax_Data><% Rs.MoveNext 
wEnd %></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
