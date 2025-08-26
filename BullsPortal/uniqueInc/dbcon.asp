<%@ codepage="65001" language="VBScript" %>
<% 
Session.CodePage = 65001
Response.Charset = "utf-8"
Response.Expires = -1
Response.Buffer = true %>
<!--#include file="sysMainFunction.asp" -->
<%
	Dim vProvider,vServer,vDatabase,vUID,vPWD,vConStr
	Dim IniFileName,DllReader
	Dim vGubunMsg
	
	'===========================================================================================================================
	'연결하기
	Set Dbcon = Server.CreateObject("ADODB.Connection")

	vConStr = "Provider=SQLOLEDB;Server=1.255.226.223,41434;Database=Payroll;UID=altoma1;PWD=dkfxhak5800!@;"	
	'vConStr = "Provider=SQLOLEDB;Server=1.234.63.226;Database=Payroll;UID=altoma1;PWD=dkfxhak5800!@;"	

	Dbcon.ConnectionString = vConStr

	Dbcon.CursorLocation = 3  'adUseClient
	Dbcon.CommandTimeout = 600	' 실제로 급/상여 프로시저와 같이 TimeOut 걸릴만한 작업에 영향을 미치는 DBConnection Property 값 << 정원식 
	Dbcon.Open
	'===========================================================================================================================

	Set DllReader = Nothing

	
'	vConStr = "" 
'	vConStr = vConStr & " USE common "
'	DBCon.execute(vConStr)

'	vConStr = " 			OPEN SYMMETRIC KEY Sym_KEY "
'	vConStr = vConStr & " 				DECRYPTION BY CERTIFICATE Cert_JUMIN "
'	vConStr = vConStr & " 				WITH PASSWORD = 'helloinsa!@#$'	"

'	DBCon.execute(vConStr)

'	vConStr = "" 
'	vConStr = vConStr & " USE " & TypeDB
'	DBCon.execute(vConStr)

%>
