<%@ codepage="65001" language="VBScript" %>
<% 
Session.CodePage = 65001
Response.Charset = "utf-8"
Response.Expires = -1
Response.Buffer = true %>
<!--#include virtual="/Payrollinc/sysMainFunction.asp" -->
<% 
Dim Session_Basic_DB	,Connection_Session		,Dbcon			,Fso	
Dim cmpCd			,Com_Name				,empCd			,nmKrn			,Up_Dir_Gif
Dim HelloTypeDB, pcity

	'===========================================================================================================================
	'연결하기
	Set Dbcon = Server.CreateObject("ADODB.Connection")

	vConStr = "Provider=SQLOLEDB;Server=1.255.226.38;Database=Payroll_demo;UID=unique;PWD=djemals08!@;"	

	Dbcon.ConnectionString = vConStr

	Dbcon.CursorLocation = 3  'adUseClient
	Dbcon.CommandTimeout = 600	' 실제로 급/상여 프로시저와 같이 TimeOut 걸릴만한 작업에 영향을 미치는 DBConnection Property 값 << 정원식 
	Dbcon.Open
	'===========================================================================================================================

	Set DllReader = Nothing

pcity = request.cookies("site")
%>
