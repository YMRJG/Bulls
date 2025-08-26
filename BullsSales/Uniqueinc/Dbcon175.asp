<%
	'===========================================================================================================================
	'연결하기
	Set Dbcon175 = Server.CreateObject("ADODB.Connection")

	vConStr211 = "Provider=SQLOLEDB;Server=1.255.226.223,41434;Database=ASP1;UID=altoma;PWD=dkfxhak5800!@;"	

	Dbcon175.ConnectionString = vConStr211

	Dbcon175.CursorLocation = 3  'adUseClient
	Dbcon175.CommandTimeout = 600	' 실제로 급/상여 프로시저와 같이 TimeOut 걸릴만한 작업에 영향을 미치는 DBConnection Property 값 << 정원식 
	Dbcon175.Open
	'===========================================================================================================================

%>
