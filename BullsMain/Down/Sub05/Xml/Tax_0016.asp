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
sDef = sDef & " SELECT"
sDef = sDef & "			 A.JIGUK_DATE   											AS JIGUK_DATE 	"
SDEF = SDEF & "			,CASE WHEN ISNULL(C.FAC_FRONT_NAME,'') <>'' THEN C.FAC_FRONT_NAME "
SDEF = SDEF & "				  ELSE B.COM_NAME END 										AS COM_NAME"
sDef = sDef & "			,CASE WHEN ISNULL(C.FAC_NAME_ENG,'') <> '' THEN ISNULL(C.FAC_NAME_ENG,'')						"		
sDef = sDef & "			      ELSE ISNULL(B.COM_NAME_ENG,'') 											"
sDef = sDef & "			 END				      									AS COM_NAME_ENG	"
sDef = sDef & "    		,''	 												AS NATIONAL_NAME "
sDef = sDef & "			,CASE WHEN ISNULL(C.FAC_REGI_NO,'') <> '' THEN ISNULL(C.FAC_REGI_NO,'')							"
sDef = sDef & "			      ELSE ISNULL(B.REGI_NO,'')												"
sDef = sDef & "			 END 													AS REGI_NO 	"
sDef = sDef & "			,Case When IsNull(C.Fac_Boss_Name,'') <>'' 	Then C.Fac_Boss_Name "
sDef = sDef & "				  Else B.Boss_Name  End 										as Boss_Name "
sDef = sDef & "			,Case When IsNull(C.Address,'') <>'' 		Then C.Address "
sDef = sDef & "				  Else B.Address  End 											as Com_Addr "
sDef = sDef & "			,ISNULL(B.COM_TEL,'')		 									AS COM_TEL 	"
sDef = sDef & "			,CASE WHEN '"& Rcpt_Gubun &"' <> 'A002' THEN ISNULL(B.BUBIN_NUM,'') 							"
sDef = sDef & "			 ELSE ''														"
sDef = sDef & "			 END 													AS BUBIN_NUM 	"
sDef = sDef & "     		,A.BASE_YYMM    											AS BASE_YYMM 	"
sDef = sDef & "			,A.INOUT_GUBUN1												AS INOUT_GUBUN1 "
sDef = sDef & "			,A.INOUT_GUBUN2												AS INOUT_GUBUN2 "
sDef = sDef & "			,A.INOUT_GUBUN3												AS INOUT_GUBUN3 "
sDef = sDef & "			,ISNULL(A.K_NAME,'')											AS K_NAME 	"
sDef = sDef & "     		,CASE WHEN ISNULL(A.TRADE_PERSON_SECTION,'') = 'A100' THEN A.REGI_NO 							"
sDef = sDef & "     		      WHEN ISNULL(A.TRADE_PERSON_SECTION,'') = 'A200' THEN A.JUMIN_NO1 + '-' + A.JUMIN_NO2				"
sDef = sDef & "     		 ELSE '' END 												AS JUMIN_NO 	"
sDef = sDef & "     		,A.ADDRESS  												AS ADDRESS 	"
sDef = sDef & "     		,A.TAX_CODE  												AS TAX_CODE 	"
sDef = sDef & "     		,A.JIGUK_TOTAL  											AS JIGUK_TOTAL  "
sDef = sDef & "    		,A.REQ_AMT		   										AS REQ_AMT 	"
sDef = sDef & "    		,A.INCOME_TOTAL		   										AS INCOME_TOTAL "
sDef = sDef & "    		,A.TAX_RATE  												AS TAX_RATE 	"
sDef = sDef & "    		,A.DECI_INCOME   											AS DECI_INCOME  "
sDef = sDef & "    		,A.DECI_JUMIN    											AS DECI_JUMIN   "
sDef = sDef & "    		,A.DECI_LAW	    											AS DECI_LAW 	"
sDef = sDef & "    		,A.DECI_AFDC	    											AS DECI_AFDC 	"
sDef = sDef & "    		,A.DECI_INCOME + A.DECI_JUMIN + A.DECI_LAW + A.DECI_AFDC						AS CALCU_AMT	"
sDef = sDef & "    		,'"& Rcpt_Name &"'											AS RCPT_NAME 	"
sDef = sDef & " FROM	TB2211 A"
sDef = sDef & "			LEFT OUTER JOIN ASP_COMMON.DBO.TB7001 B "
sDef = sDef & "			ON A.COM_CODE = B.COM_CODE			"
sDef = sDef & "			LEFT OUTER JOIN ASP_COMMON.DBO.TB7002 C "
sDef = sDef & "			ON A.COM_CODE = C.COM_CODE			"
sDef = sDef & "			AND A.FAC_CODE = C.FAC_CODE			"

sDef = sDef & " WHERE		1 = 1"
sDef = sDef & " AND		A.COM_CODE = '"& COM_CODE &"'"
If Base_Yymm <> "" Then 
		sDef = sDef & "	AND BASE_YYMM = '"& Base_Yymm &"'"
End If
If idx <> "" Then
		sDef = sDef & "	And A.idx = '"& idx &"'"
End If
If Fac_Code <> ""  Then
		sDef = sDef & "	AND A.FAC_CODE = '"& Fac_Code &"'	"
End If
sDef = sDef & "	AND 		ISNULL(A.INOUT_GUBUN1,'') = 'A002'	"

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
		<Com_Name_Eng><%="<![CDATA[" & Rs("Com_Name_eNG") & "]]>"%></Com_Name_Eng>
		<National_Name><%="<![CDATA[" & Rs("National_Name") & "]]>"%></National_Name>
		<Regi_No><%=Rs("Regi_No")%></Regi_No>
		<Bubin_Num><%=Rs("Bubin_Num")%></Bubin_Num>
		<Boss_Name><%="<![CDATA[" & Rs("Boss_Name") & "]]>"%></Boss_Name>
		<Com_Addr><%="<![CDATA[" & Rs("Com_Addr") & "]]>"%></Com_Addr>
		<Com_Tel><%=Rs("Com_Tel")%></Com_Tel>
		<Inout_Gubun1><%=Rs("Inout_Gubun1")%></Inout_Gubun1>
		<Inout_Gubun2><%=Rs("Inout_Gubun2")%></Inout_Gubun2>
		<Inout_Gubun3><%=Rs("Inout_Gubun3")%></Inout_Gubun3>
		<Jiguk_Date><%=Rs("Jiguk_Date")%></Jiguk_Date>
		<Rcpt_Name><%=Rs("Rcpt_Name")%></Rcpt_Name>
		
		<RCPT_GUBUN><%=RCPT_GUBUN%></RCPT_GUBUN>	
		
		<Base_Yymm><%=Rs("Base_Yymm")%></Base_Yymm>
		<K_Name><%=Rs("K_Name")%></K_Name>
		<Jumin_No><%=Rs("Jumin_No")%></Jumin_No>
		<Address><%="<![CDATA[" & Rs("Address") & "]]>"%></Address>
		<Tax_Code><%=Rs("Tax_Code")%></Tax_Code>
		<Jiguk_Total><%=Rs("Jiguk_Total")%></Jiguk_Total>
		<Req_Amt><%=Rs("Req_Amt")%></Req_Amt>
		<Income_Total><%=Rs("Income_Total")%></Income_Total>
		<Tax_Rate><%=Rs("Tax_Rate")%></Tax_Rate>
		<Deci_Income><%=Rs("Deci_Income")%></Deci_Income>
		<Deci_Jumin><%=Rs("Deci_Jumin")%></Deci_Jumin>
		<Deci_Law><%=Rs("Deci_Law")%></Deci_Law>
		<Deci_Afdc><%=Rs("Deci_Afdc")%></Deci_Afdc>
		<Calcu_Amt><%=Rs("Calcu_Amt")%></Calcu_Amt>
		<Com_Print><%="<![CDATA[" & Rs("Boss_Name") & "]]>"%> (서명 또는 인)</Com_Print>
		<KName_Print><%="<![CDATA[" & Rs("K_Name") & "]]>"%>  귀하</KName_Print>
		<Print_Date> <%=Print_Date%></Print_Date><Jik_In><%=Jik_In%></Jik_In></Tax_Data><% Rs.MoveNext 
wEnd %></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
