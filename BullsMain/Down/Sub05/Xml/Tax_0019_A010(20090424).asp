<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%

Dim	BASE_QURT	,FAC_CODE	,PRODUCE_DATE		,PRINT_GUBUN	


'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")


'COM_CODE = MyRequest(Request("COM_CODE"),"x")
BASE_QURT = MyRequest(Request("BASE_QURT"),"x")
FAC_CODE = MyRequest(Request("FAC_CODE"),"x")
PRODUCE_DATE = MyRequest(Request("PRODUCE_DATE"),"x")
PRINT_GUBUN = MyRequest(Request("PRINT_GUBUN"),"x")


'***************************************************메인쿼리*****************************************************************

	sDef = ""
	sDef = sDef & " EXEC P_TAX_0019_XML_SUM		 '"& COM_CODE &"'"                                 
	sDef = sDef & " 				 ,'"& BASE_QURT &"'"				   
	sDef = sDef & " 				 ,'"& FAC_CODE &"'"				   
	sDef = sDef & " 				 ,'"& PRODUCE_DATE &"'"                            
	sDef = sDef & " 				 ,'"& PRINT_GUBUN &"'"      
	
	
	'RESPONSE.WRITE SDEF
	'RESPONSE.END                      
	
	Set Rs = dbcon.execute(sDef)
'***************************************************메인쿼리끝***************************************************************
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

 %>

	<Tax_Data>
	
			<COM_NAME><%="<![CDATA[" & Rs("COM_NAME") & "]]>"%></COM_NAME>
			<BOSS_NAME><%=Rs("BOSS_NAME")%></BOSS_NAME>
			<COM_REGI_NO><%=Rs("COM_REGI_NO")%></COM_REGI_NO>
			<COM_BUBIN_NUM><%=Rs("COM_BUBIN_NUM")%></COM_BUBIN_NUM>
			<COM_ADDR><%=Rs("COM_ADDR")%></COM_ADDR>
			<BASE_YEAR><%=Rs("BASE_YEAR")%></BASE_YEAR>
			<BASE_QURT_1><%=Rs("BASE_QURT_1")%></BASE_QURT_1>
			<BASE_QURT_2><%=Rs("BASE_QURT_2")%></BASE_QURT_2>
			<BASE_QURT_3><%=Rs("BASE_QURT_3")%></BASE_QURT_3>
			<BASE_QURT_4><%=Rs("BASE_QURT_4")%></BASE_QURT_4>
			<TOT_CNT><%=Rs("TOT_CNT")%></TOT_CNT>
			<EMP_CNT><%=Rs("EMP_CNT")%></EMP_CNT>
			<JIGUK_TOTAL><%=Rs("JIGUK_TOTAL")%></JIGUK_TOTAL>
			<ETC_TF_AMT><%=Rs("ETC_TF_AMT")%></ETC_TF_AMT>
			<DECI_INCOME><%=Rs("DECI_INCOME")%></DECI_INCOME>
			<DECI_JUMIN><%=Rs("DECI_JUMIN")%></DECI_JUMIN>
			<IDX><%=Rs("IDX")%></IDX>
			<K_NAME><%=Rs("K_NAME")%></K_NAME>
			<INOUT_GUBUN3><%=Rs("INOUT_GUBUN3")%></INOUT_GUBUN3>
			<JUMIN_NO><%=Rs("JUMIN_NO")%></JUMIN_NO>
			<JUMIN_NO1><%=Rs("JUMIN_NO1")%></JUMIN_NO1>
			<JUMIN_NO2><%=Rs("JUMIN_NO2")%></JUMIN_NO2>
			<JUMIN_NO3><%=Rs("JUMIN_NO3")%></JUMIN_NO3>
			<JUMIN_NO4><%=Rs("JUMIN_NO4")%></JUMIN_NO4>
			<JUMIN_NO5><%=Rs("JUMIN_NO5")%></JUMIN_NO5>
			<JUMIN_NO6><%=Rs("JUMIN_NO6")%></JUMIN_NO6>
			<JUMIN_NO7><%=Rs("JUMIN_NO7")%></JUMIN_NO7>
			<JUMIN_NO8><%=Rs("JUMIN_NO8")%></JUMIN_NO8>
			<JUMIN_NO9><%=Rs("JUMIN_NO9")%></JUMIN_NO9>
			<JUMIN_NO10><%=Rs("JUMIN_NO10")%></JUMIN_NO10>
			<JUMIN_NO11><%=Rs("JUMIN_NO11")%></JUMIN_NO11>
			<JUMIN_NO12><%=Rs("JUMIN_NO12")%></JUMIN_NO12>
			<JUMIN_NO13><%=Rs("JUMIN_NO13")%></JUMIN_NO13>
			<LAST_MM><%=Rs("LAST_MM")%></LAST_MM>
			<JIGUK_TOTAL1><%=Rs("JIGUK_TOTAL1")%></JIGUK_TOTAL1>
			<JIGUK_TOTAL2><%=Rs("JIGUK_TOTAL2")%></JIGUK_TOTAL2>
			<JIGUK_TOTAL3><%=Rs("JIGUK_TOTAL3")%></JIGUK_TOTAL3>
			<JIGUK_TOTAL4><%=Rs("JIGUK_TOTAL4")%></JIGUK_TOTAL4>
			<JIGUK_TOTAL5><%=Rs("JIGUK_TOTAL5")%></JIGUK_TOTAL5>
			<JIGUK_TOTAL6><%=Rs("JIGUK_TOTAL6")%></JIGUK_TOTAL6>
			<JIGUK_TOTAL7><%=Rs("JIGUK_TOTAL7")%></JIGUK_TOTAL7>
			<JIGUK_TOTAL8><%=Rs("JIGUK_TOTAL8")%></JIGUK_TOTAL8>
			<ETC_TF_AMT1><%=Rs("ETC_TF_AMT1")%></ETC_TF_AMT1>
			<ETC_TF_AMT2><%=Rs("ETC_TF_AMT2")%></ETC_TF_AMT2>
			<ETC_TF_AMT3><%=Rs("ETC_TF_AMT3")%></ETC_TF_AMT3>
			<ETC_TF_AMT4><%=Rs("ETC_TF_AMT4")%></ETC_TF_AMT4>
			<ETC_TF_AMT5><%=Rs("ETC_TF_AMT5")%></ETC_TF_AMT5>
			<ETC_TF_AMT6><%=Rs("ETC_TF_AMT6")%></ETC_TF_AMT6>
			<ETC_TF_AMT7><%=Rs("ETC_TF_AMT7")%></ETC_TF_AMT7>
			<ETC_TF_AMT8><%=Rs("ETC_TF_AMT8")%></ETC_TF_AMT8>			
			<DECI_INCOME1><%=Rs("DECI_INCOME1")%></DECI_INCOME1>
			<DECI_INCOME2><%=Rs("DECI_INCOME2")%></DECI_INCOME2>
			<DECI_INCOME3><%=Rs("DECI_INCOME3")%></DECI_INCOME3>
			<DECI_INCOME4><%=Rs("DECI_INCOME4")%></DECI_INCOME4>
			<DECI_INCOME5><%=Rs("DECI_INCOME5")%></DECI_INCOME5>
			<DECI_INCOME6><%=Rs("DECI_INCOME6")%></DECI_INCOME6>
			<DECI_INCOME7><%=Rs("DECI_INCOME7")%></DECI_INCOME7>
			<DECI_JUMIN1><%=Rs("DECI_JUMIN1")%></DECI_JUMIN1>
			<DECI_JUMIN2><%=Rs("DECI_JUMIN2")%></DECI_JUMIN2>
			<DECI_JUMIN3><%=Rs("DECI_JUMIN3")%></DECI_JUMIN3>
			<DECI_JUMIN4><%=Rs("DECI_JUMIN4")%></DECI_JUMIN4>
			<DECI_JUMIN5><%=Rs("DECI_JUMIN5")%></DECI_JUMIN5>
			<DECI_JUMIN6><%=Rs("DECI_JUMIN6")%></DECI_JUMIN6>	
			<PRODUCE_DATE><%=Rs("PRODUCE_DATE")%></PRODUCE_DATE>

	</Tax_Data><% Rs.MoveNext 
wEnd %></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
