<%@ codepage="65001" language="VBScript" %>
<% 
Session.CodePage = 65001
Response.Charset = "utf-8"
Response.Expires = -1
Response.Buffer = true %>
<!--#include file="sysMainFunction.asp" -->

<% 
Dim Session_Basic_DB	,Connection_Session		,Dbcon			,Fso	
Dim cmpCd			,Com_Name				,empCd			,nmKrn			,Up_Dir_Gif
Dim HelloTypeDB, pcity
'Dim Dbcon,cmpCd
HelloTypeDB = Session("Session_Basic_DB") 
HelloTypeDB="DWO1"



	Dim vProvider,vServer,vDatabase,vUID,vPWD,vConStr
	Dim IniFileName,DllReader
	Dim vGubunMsg
	
	if HelloTypeDB="" then
		HelloTypeDB = "Payroll"
	end If
	'=========================================
	'물리적경로를 설정함
	IniFileName = "F:\INIFILES_211\"& HelloTypeDB &".ini"

	'=========================================
	'==================================================================================
	'설정값 읽어오기
	'Set DllReader = Server.CreateObject("HelloDLL.helloini")

	'vProvider = DllReader.Readini("DBCONSTRSEC", "Provider", IniFileName)
	'vServer = DllReader.Readini("DBCONSTRSEC", "Server", IniFileName)
	'vDatabase = DllReader.Readini("DBCONSTRSEC", "Database", IniFileName)
	'vUID = DllReader.Readini("DBCONSTRSEC", "UID", IniFileName)
	'vPWD = DllReader.Readini("DBCONSTRSEC", "PWD", IniFileName)

	'===========================================================================================================================
	'연결하기
	Set Dbcon = Server.CreateObject("ADODB.Connection")

	vConStr = "Provider=SQLOLEDB;Server=1.255.226.223,41434;Database=Payroll;UID=altoma1;PWD=dkfxhak5800!@;"	
	'vConStr = "Provider=SQLOLEDB;Server=1.234.63.226;Database=Payroll;UID=altoma1;PWD=dkfxhak5800!@;"	
'Response.write vConStr
'Response.end
	Dbcon.ConnectionString = vConStr

	Dbcon.CursorLocation = 3  'adUseClient
	Dbcon.CommandTimeout = 600	' 실제로 급/상여 프로시저와 같이 TimeOut 걸릴만한 작업에 영향을 미치는 DBConnection Property 값 << 정원식 
	Dbcon.Open
	'===========================================================================================================================

	Set DllReader = Nothing



If Session("empCd") = "" Then

%>
	<script language="javascript">
	alert("자동 로그아웃 되었습니다.\n\n다시 로그인하여 주십시요..1");
	location.href="/"
	</script>
<%
End if

If Session("cmpCd") = "" Then
%>
	<script language="javascript">
	alert("자동 로그아웃 되었습니다..\n\n다시 로그인하여 주십시요.2");
	parent.location="/"
	</script> 
<%
End if

' Request객체로 넘어온 사원번호값이 존재하는데 세션에 등록된 사원번호가 동일하지 않는 경우 
' 강제로 로그아웃 처리를 한다. 
'Response.write "aa" & Session("empCd") & "<br>"
'Response.write "bb" & request("empCd") & "<br>"
'IF Request("empCd") <> "" AND Session("empCd") <> Request("empCd")  THEN
%>
	<script language="javascript">
//	alert("자동 로그아웃 되었습니다.\n\n다시 로그인하여 주십시요4");
//	parent.location="/"
	</script>
<%	
'END IF
cmpCd = UCase(Session("cmpCd"))
empCd = Session("empCd")
nmKrn = Session("nmKrn")
%>

