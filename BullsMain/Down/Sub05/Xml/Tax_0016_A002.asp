<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%

	'===================================================
	' XML 객체 생성
	'===================================================
	Set Doc = Server.CreateObject("MSXML2.DomDocument")
	
	COM_CODE = MyRequest(Request("Com_Code"),"x")
	BASE_YYMM = Mid(MyRequest(Request("Base_Yymm"),"x"),1,4)
	FAC_CODE_FROM = MyRequest(Request("Fac_Code"),"x")
	FAC_CODE_TO = MyRequest(Request("Fac_Code"),"x")


	SDEF = ""
	SDEF = SDEF & " EXEC P_TAX_0016_A002_XML							"
	SDEF = SDEF & " 				 @COM_CODE = '"& COM_CODE &"'			"
	SDEF = SDEF & " 				,@BASE_YEAR = '"& BASE_YYMM &"'			"
	SDEF = SDEF & " 				,@FAC_CODE_FROM = '"& FAC_CODE_FROM &"'		"		
	SDEF = SDEF & " 				,@FAC_CODE_TO = '"& FAC_CODE_TO &"'		"	

	
'	RESPONSE.WRITE SDEF
'	RESPONSE.END

'	Set Rs = dbcon.execute(sDef)

%>
<!--#include file="../../RsToXml.asp"-->													
