<!--#include file="chkSqlString.asp"-->
<%
'URL등의 직접적인 접근 체크(Submit을 통해서만 접근허용)
Private Sub http_Referer
	Dim ref,host

	ref = LCase(Request.ServerVariables("http_Referer"))
	host = LCase(Request.ServerVariables("HTTP_HOST"))

	If (InStr(ref,host)>9) Then
		Response.Write "<script>alert('비정상적인 접근입니다.');history.back();</script>"
		Response.End
	End If
End Sub

Private Sub SearchError
	Dim msg

	msg = msg & "<BR><BR>비정상적인 접근입니다!<BR>관리자에게 문의 하십시오<BR>"
	Call SearchMsg("/",msg)
End Sub

Private Sub SearchMsg(gourl,msg)
	Response.Write "<HTML><meta http-equiv='Refresh' content='3;'><BODY><center>"
	Response.Write Msg
	Response.Write "</center></BODY></HTML>"
	Response.End
End Sub

Private Sub Search_Check(Keyword)
	Dim ErrorNum	
	
	ErrorNum = 0
	
	If InStr(Keyword,"'") > 0 Then
		Keyword = Replace(Keyword,"'","\")
		ErrorNum = ErrorNum + 1
	End If

	If InStr(Keyword,chr(34)) > 0 Then
		Keyword = Replace(Keyword,chr(34),"\chr(34)")
		ErrorNum = ErrorNum + 1
	End If
	
	If InStr(Keyword,",") > 0 Then
		Keyword = Replace(Keyword,",","\,")
		ErrorNum = ErrorNum + 1
	End If	
	
	If InStr(Keyword,"--") > 0 Then
		Keyword = Replace(Keyword,"'","\--")
		ErrorNum = ErrorNum + 1
	End If
	
	If InStr(Keyword,"/*") > 0 Then
		Keyword = Replace(Keyword,"/*","\*")
		ErrorNum = ErrorNum + 1
	End If

	If InStr(Keyword,"*/") > 0 Then
		Keyword = Replace(Keyword,"*/","*\")
		ErrorNum = ErrorNum + 1
	End If
	
	If ErrorNum > 0 Then
		'/* 비정상 접근 로그 저장 */
		sDef = ""
		sDef = sDef & " Insert into Common.dbo.TB9006 values"
		sDef = sDef & " ('"& Request("REMOTE_ADDR") &"',convert(varchar(30),getdate(),120),'"& Keyword &"')"

		Dbcon.Execute(sDef)

		'/* 비정상접금 메시지 호출 */
		Call SearchError
	End If 
End Sub
%>