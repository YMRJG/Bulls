<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->




<%

Dim	BASE_QURT	,FAC_CODE	,JUMIN_NO	,K_NAME		,PRODUCE_DATE	


'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")


''COM_CODE = MyRequest(Request("COM_CODE"),"x")
BASE_QURT = MyRequest(Request("BASE_QURT"),"x")
FAC_CODE = MyRequest(Request("FAC_CODE"),"x")
JUMIN_NO = MyRequest(Request("JUMIN_NO"),"x")
K_NAME = MyRequest(Request("K_NAME"),"x")
PRODUCE_DATE = MyRequest(Request("PRODUCE_DATE"),"x")




'***************************************************메인쿼리*****************************************************************

	sDef = ""
	sDef = sDef & " EXEC P_TAX_0019_XML_PERSON	 '"& COM_CODE &"'"                                 
	sDef = sDef & " 				 ,'"& BASE_QURT &"'"				   
	sDef = sDef & " 				 ,'"& FAC_CODE &"'"				   
	sDef = sDef & " 				 ,'"& JUMIN_NO &"'"				   
	sDef = sDef & " 				 ,'"& K_NAME &"'"				   
	sDef = sDef & " 				 ,'"& PRODUCE_DATE &"'"  
	
'	RESPONSE.WRITE SDEF
'	RESPONSE.END                          
	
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
		<K_NAME><%=Rs("K_NAME")%></K_NAME>                            
		<JUMIN_NO><%=Rs("JUMIN_NO")%></JUMIN_NO>                      
		<ADDRESS><%=Rs("ADDRESS")%></ADDRESS>                         
		<IN_GUBUN><%=Rs("IN_GUBUN")%></IN_GUBUN>          
		<OUT_GUBUN><%=Rs("OUT_GUBUN")%></OUT_GUBUN>    
		<BASE_YEAR><%=Rs("BASE_YEAR")%></BASE_YEAR>                   
		<BASE_QURT_1><%=Rs("BASE_QURT_1")%></BASE_QURT_1>                   
		<BASE_QURT_2><%=Rs("BASE_QURT_2")%></BASE_QURT_2>                   
		<BASE_QURT_3><%=Rs("BASE_QURT_3")%></BASE_QURT_3>                   
		<BASE_QURT_4><%=Rs("BASE_QURT_4")%></BASE_QURT_4>                   				
		<MM_1ST><%=Rs("MM_1ST")%></MM_1ST>                            
		<MM_2ND><%=Rs("MM_2ND")%></MM_2ND>                            
		<MM_3RD><%=Rs("MM_3RD")%></MM_3RD>                            
		<JIGUK_TOTAL_1ST><%=Rs("JIGUK_TOTAL_1ST")%></JIGUK_TOTAL_1ST> 
		<JIGUK_TOTAL_2ND><%=Rs("JIGUK_TOTAL_2ND")%></JIGUK_TOTAL_2ND> 
		<JIGUK_TOTAL_3RD><%=Rs("JIGUK_TOTAL_3RD")%></JIGUK_TOTAL_3RD> 
		<TAX_TF_AMT_1ST><%=Rs("TAX_TF_AMT_1ST")%></TAX_TF_AMT_1ST> 
		<TAX_TF_AMT_2ND><%=Rs("TAX_TF_AMT_2ND")%></TAX_TF_AMT_2ND> 
		<TAX_TF_AMT_3RD><%=Rs("TAX_TF_AMT_3RD")%></TAX_TF_AMT_3RD> 
		<DECI_INCOME_1ST><%=Rs("DECI_INCOME_1ST")%></DECI_INCOME_1ST> 
		<DECI_INCOME_2ND><%=Rs("DECI_INCOME_2ND")%></DECI_INCOME_2ND> 
		<DECI_INCOME_3RD><%=Rs("DECI_INCOME_3RD")%></DECI_INCOME_3RD> 
		<DECI_JUMIN_1ST><%=Rs("DECI_JUMIN_1ST")%></DECI_JUMIN_1ST>  
		<DECI_JUMIN_2ND><%=Rs("DECI_JUMIN_2ND")%></DECI_JUMIN_2ND>  
		<DECI_JUMIN_3RD><%=Rs("DECI_JUMIN_3RD")%></DECI_JUMIN_3RD> 
		<PRODUCE_DATE><%=Rs("PRODUCE_DATE")%></PRODUCE_DATE> 
		<SUB_TITLE><%=Rs("SUB_TITLE")%></SUB_TITLE>
	</Tax_Data><% Rs.MoveNext 
wEnd %></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
