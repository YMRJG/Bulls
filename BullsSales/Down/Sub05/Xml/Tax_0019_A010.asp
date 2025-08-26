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

%><!--#include file="../../RsToXml.asp"--><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
