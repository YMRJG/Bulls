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

%><!--#include file="../../RsToXml.asp"--><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
