<%
'Response.CharSet="utf-8"
'Session.CodePage="65001"
'Response.codepage="65001"

'@CODEPAGE="65001" 
'language="vbscript" 
session.CodePage = "65001" 
Response.CharSet = "utf-8" 
Response.buffer=true 
Response.Expires = 0 

'ContentType 를 선언합니다.
Response.ContentType="application/unknown;charset=utf-8"

'파일 이름
cmpCd = request("cmpCd")
empCd = request("empCd")
file = request("file")
vDate = request("vDate")

'Response.write cmpCd & "^" & "F:\New_App\NewMain\upload\C143\"&vDate&"\"& file
'Response.end

		Response.AddHeader "Content-Disposition","attachment; filename=" & Server.URLPathEncode(file)

		'헤더값이 첨부파일을 선언합니다.

		Set objStream = Server.CreateObject("ADODB.Stream")
		'Stream 을 이용합니다.

		objStream.Open
		'무엇이든 Set 으로 정의했으면 열어야 겠지요^^

		objStream.Type = 1

	'    objStream.LoadFromFile Server.MapPath("./data/")&"\"& file

	    objStream.LoadFromFile Server.MapPath("/upload/bogo")&"\"&empCd&"\"& file

		'objStream.LoadFromFile file
		'절대경로 입니다. 

		download = objStream.Read
		Response.BinaryWrite download 
		'이게 보통 Response.Redirect 로 파일로 연결시켜주는 부분을 대신하여 사용된 것입니다.

		Set objstream = nothing 
		'초기화시키구요.
%>
