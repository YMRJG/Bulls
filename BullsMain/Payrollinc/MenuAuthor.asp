<%
Dim	PayView001	,PayView002	,PayView003		,PayView004		,PayView005	
Dim PayView006	,PayView007	,PayView008		,PayView009		,PayView010	
Dim PayView011	,PayView012	,PayView013		,PayView014		,RsAuthor
Dim sAuthor		,sAuthor_Ch	,sAuthor_Ch_Pri

sAuthor_Ch = Split(Request.ServerVariables("Url"),"/")

If UBOUND(sAuthor_Ch) > 1 Then

'	sAuthor_Ch_Pri = Mid(sAuthor_Ch(1),3,2)

'	sAuthor = ""
'	sAuthor = sAuthor & " Select "
'	sAuthor = sAuthor & " 			PayView0"& sAuthor_Ch_Pri 
'	sAuthor = sAuthor & " From "
'	sAuthor = sAuthor & " 			ASP_Common.dbo.TB9003 "
'	sAuthor = sAuthor & " Where "
'	sAuthor = sAuthor & " 			Com_Code = '"& Com_Code &"'"

'	Set RsAuthor = Dbcon.Execute(sAuthor)

'	If Not (RsAuthor.EOF and RsAuthor.BOF) Then
'		If Left(RsAuthor(0),1) = "N" Then
'			Response.Redirect "/logout.asp"
'		End If
'	
'	End If

'	Set RsAuthor = Nothing
End If

'------------- 화면권한 테이블 가져오기
sAuthor = ""
sAuthor = sAuthor & " Select "
sAuthor = sAuthor & "			Case When PayView001 Is Null Then '' Else PayView001 End 	as PayView001,"
sAuthor = sAuthor & "			Case When PayView002 Is Null Then '' Else PayView002 End	as PayView002,"
sAuthor = sAuthor & "			Case When PayView003 Is Null Then '' Else PayView003 End 	as PayView003,"
sAuthor = sAuthor & "			Case When PayView004 Is Null Then '' Else PayView004 End 	as PayView004,"
sAuthor = sAuthor & "			Case When PayView005 Is Null Then '' Else PayView005 End 	as PayView005,"
sAuthor = sAuthor & "			Case When PayView006 Is Null Then '' Else PayView006 End 	as PayView006,"
sAuthor = sAuthor & "			Case When PayView007 Is Null Then '' Else PayView007 End 	as PayView007,"
sAuthor = sAuthor & "			Case When PayView008 Is Null Then '' Else PayView008 End 	as PayView008,"
sAuthor = sAuthor & "			Case When PayView009 Is Null Then '' Else PayView009 End 	as PayView009,"
sAuthor = sAuthor & "			Case When PayView010 Is Null Then '' Else PayView010 End 	as PayView010,"
sAuthor = sAuthor & "			Case When PayView011 Is Null Then '' Else PayView011 End 	as PayView011,"
sAuthor = sAuthor & "			Case When PayView012 Is Null Then '' Else PayView012 End 	as PayView012,"
sAuthor = sAuthor & "			Case When PayView013 Is Null Then '' Else PayView013 End 	as PayView013,"
sAuthor = sAuthor & "			Case When PayView014 Is Null Then '' Else PayView014 End 	as PayView014"
sAuthor = sAuthor & "	From "
sAuthor = sAuthor & "			ASP_Common.dbo.TB9003 "
sAuthor = sAuthor & "	Where "
sAuthor = sAuthor & "			Com_Code = '"& Com_Code &"'"

'Response.Write sAuthor
'Response.End

Set RsAuthor = Dbcon.Execute(sAuthor)

If Not (RsAuthor.EOF and RsAuthor.BOF) Then
	PayView001 = RsAuthor("PayView001")
	PayView002 = RsAuthor("PayView002")
	PayView003 = RsAuthor("PayView003")
	PayView004 = RsAuthor("PayView004")
	PayView005 = RsAuthor("PayView005")
	PayView006 = RsAuthor("PayView006")
	PayView007 = RsAuthor("PayView007")
	PayView008 = RsAuthor("PayView008")
	PayView009 = RsAuthor("PayView009")
	PayView010 = RsAuthor("PayView010")
	PayView011 = RsAuthor("PayView011")
	PayView012 = RsAuthor("PayView012")
	PayView013 = RsAuthor("PayView013")
	PayView014 = RsAuthor("PayView014")
End If

Set RsAuthor = Nothing

%>

