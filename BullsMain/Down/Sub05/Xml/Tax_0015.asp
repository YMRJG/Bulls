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
sDef = sDef & " Select"
sDef = sDef & "			 A.Jiguk_Date   													as Jiguk_Date "
sDef = sDef & "			,Case When IsNull(C.Fac_Front_Name,'') <>'' Then C.Fac_Front_Name "
sDef = sDef & "				  Else B.Com_Name End 											as Com_Name "
sDef = sDef & "			,Case When IsNull(C.Fac_Regi_No,'') <>'' 	Then C.Fac_Regi_No "
sDef = sDef & "				  Else B.Regi_No  End 											as Regi_No "
sDef = sDef & "			,Case When IsNull(C.Fac_Boss_Name,'') <>'' 	Then C.Fac_Boss_Name "
sDef = sDef & "				  Else B.Boss_Name  End 										as Boss_Name "
sDef = sDef & "			,Case When IsNull(C.Address,'') <>'' 		Then C.Address "
sDef = sDef & "				  Else B.Address  End 											as Com_Addr "
sDef = sDef & "			,B.Com_Tel															as Com_Tel "
sDef = sDef & "			,B.Bubin_Num														as Bubin_Num "
sDef = sDef & "     		,A.BASE_YYMM    													AS BASE_YYMM "
sDef = sDef & "			,A.INOUT_GUBUN1														AS INOUT_GUBUN1 "
sDef = sDef & "			,A.INOUT_GUBUN2														AS INOUT_GUBUN2 "
sDef = sDef & "			,A.INOUT_GUBUN3														AS INOUT_GUBUN3 "
sDef = sDef & "			,ISNULL(A.COM_NAME,'')												AS CORP_NAME "
sDef = sDef & "			,ISNULL(A.REGI_NO,'')												AS CORP_REGI_NO "
sDef = sDef & "			,A.COM_ADDR		   													AS CORP_ADDR "
sDef = sDef & "			,ISNULL(A.K_NAME,'')												AS K_NAME "
sDef = sDef & "     		,A.JUMIN_NO1 + '-' + A.JUMIN_NO2 									AS JUMIN_NO "
sDef = sDef & "     		,A.ADDRESS  														AS ADDRESS "
sDef = sDef & "     		,A.UPJONG_CODE  													AS UPJONG_CODE "
sDef = sDef & "     		,A.JIGUK_TOTAL  													AS JIGUK_TOTAL "
sDef = sDef & "    		,A.TAX_RATE  														AS TAX_RATE "
sDef = sDef & "    		,A.DECI_INCOME   													AS DECI_INCOME "
sDef = sDef & "    		,A.DECI_JUMIN    													AS DECI_JUMIN "
sDef = sDef & "    		,A.DECI_INCOME + DECI_JUMIN  										AS CALCU_AMT"
sDef = sDef & " 		FROM"
sDef = sDef & "     		TB2212 A"
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7001 B"
sDef = sDef & "			On  A.Com_Code = B.Com_Code "
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7002 C"
sDef = sDef & "			On  A.Com_Code = C.Com_Code "
sDef = sDef & "			And A.Fac_Code = C.Fac_Code"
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
sDef = sDef & "	AND 		ISNULL(INOUT_GUBUN1,'') = 'A001'	"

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
<%
 While Not Rs.EOF 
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
		<Rcpt_Name><%=Rcpt_Name%></Rcpt_Name>

		<RCPT_GUBUN><%=RCPT_GUBUN%></RCPT_GUBUN>
		
		<Jiguk_Date><%=Rs("Jiguk_Date")%></Jiguk_Date>
		<Base_Yymm><%=Rs("Base_Yymm")%></Base_Yymm>
		<Corp_Name><%=Rs("Corp_Name")%></Corp_Name>
		<Corp_Regi><%=Rs("Corp_Regi_No")%></Corp_Regi>
		<Corp_Addr><%=Rs("Corp_Addr")%></Corp_Addr>
		<K_Name><%=Rs("K_Name")%></K_Name>
		<Jumin_No><%=Rs("Jumin_No")%></Jumin_No>
		<Address><%="<![CDATA[" & Rs("Address") & "]]>"%></Address>
		<Upjong_Code><%=Rs("Upjong_Code")%></Upjong_Code>
		<Jiguk_Total><%=Rs("Jiguk_Total")%></Jiguk_Total>
		<Tax_Rate><%=Rs("Tax_Rate")%></Tax_Rate>
		<Deci_Income><%=Rs("Deci_Income")%></Deci_Income>
		<Deci_Jumin><%=Rs("Deci_Jumin")%></Deci_Jumin>
		<Calcu_Amt><%=Rs("Calcu_Amt")%></Calcu_Amt>
		<Com_Print>징수(보고)의무자  <%="<![CDATA[" & Rs("Boss_Name") & "]]>"%> (서명 또는 인)</Com_Print>
		<Corp_Print><% 	If Rs("Corp_Name") = "" Then  %>
							<%="<![CDATA[" & Rs("K_Name") & "]]>"%>
					<%	Else %>
							<%="<![CDATA[" & Rs("Corp_Name") & "]]>"%>
					<%	End If %> 귀하</Corp_Print>
		<Print_Date> <%=Print_Date%></Print_Date><Jik_In><%=Jik_In%></Jik_In></Tax_Data><% Rs.MoveNext 
wEnd %></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
