<%

Private Function ChkSqlString(Args)
		dim Errors

		Errors = 0
		
		If inStr(Ucase(Args),"CREATE") <> 0 Then
				Errors = 1
		ElseIf inStr(Ucase(Args),"DROP") <> 0 Then		
				Errors = 2
		ElseIf inStr(Ucase(Args),"ALTER") <> 0 Then
				Errors = 3
		ElseIf inStr(Ucase(Args),"UPDATE") <> 0 Then		
				Errors = 4
		ElseIf inStr(Ucase(Args),"INSERT") <> 0 Then		
				Errors = 5
		ElseIf inStr(Ucase(Args),"DELETE") <> 0 Then		
				Errors = 6
		ElseIf inStr(Ucase(Args),"SCRIPT") <> 0 Then		
				Errors = 7
		ElseIf inStr(Ucase(Args),"SELECT") <> 0 Then		
				Errors = 8
		ElseIf inStr(Ucase(Args),"DECLARE") <> 0 Then		
				Errors = 9
		ElseIf inStr(Ucase(Args),"CURSOR") <> 0 Then		
				Errors = 10
		ElseIf inStr(Ucase(Args),"SYSOBJECTS") <> 0 Then		
				Errors = 11
		ElseIf inStr(Ucase(Args),"FROM") <> 0 Then		
				Errors = 12
		ElseIf inStr(Ucase(Args),"UNION") <> 0 Then
				Errors = 13
		ElseIf inStr(Ucase(Args),"EXEC") <> 0 Then
				Errors = 14
		ElseIf inStr(Ucase(Args),"EXECUTE") <> 0 Then
				Errors = 15
		ElseIf inStr(Ucase(Args),"GROUP BY") <> 0 Then
				Errors = 16
		ElseIf inStr(Ucase(Args),"HAVING") <> 0 Then
				Errors = 17
		ElseIf inStr(Ucase(Args),"SYSOBJECTS") <> 0 Then
				Errors = 18
		ElseIf inStr(Ucase(Args),"SYSCOLUMNS") <> 0 Then
				Errors = 19
		ElseIf inStr(Ucase(Args),"SYSTYPES") <> 0 Then
				Errors = 20
		ElseIf inStr(Ucase(Args),"SYSDATABASES") <> 0 Then
				Errors = 21
		ElseIf inStr(Ucase(Args),"SYSSERVERS") <> 0 Then
				Errors = 22
		ElseIf inStr(Ucase(Args),"SP_ADDLOGIN") <> 0 Then
				Errors = 23
		ElseIf inStr(Ucase(Args),"BULK INSERT") <> 0 Then
				Errors = 24
		ElseIf inStr(Ucase(Args),"XP_CMDSHELL") <> 0 Then
				Errors = 25
		ElseIf inStr(Ucase(Args),"CMD.EXE") <> 0 Then
				Errors = 26
		ElseIf inStr(Ucase(Args),"CAST") <> 0 Then
				Errors = 27
		ElseIf inStr(Ucase(Args),"CONVERT") <> 0 Then
				Errors = 28
		ElseIf inStr(Ucase(Args),"SP_EXECUTESQL") <> 0 Then
				Errors = 29
		ElseIf inStr(Ucase(Args),"VARCHAR") <> 0 Then
				Errors = 30
		ElseIf inStr(Ucase(Args)," AND ") <> 0 Then
				Errors = 31				
		''여기서부터는 XSS 취약점 공격에 대비한 정의어 세팅		
		ElseIf inStr(Ucase(Args),"<SCRIPT") <> 0 Then
				Errors = 32
		ElseIf inStr(Ucase(Args),"<OBJECT") <> 0 Then
				Errors = 33
		ElseIf inStr(Ucase(Args),"<APPLET") <> 0 Then
				Errors = 34
		ElseIf inStr(Ucase(Args),"<EMBED") <> 0 Then
				Errors = 35
		ElseIf inStr(Ucase(Args),"<FORM") <> 0 Then
				Errors = 36
		ElseIf inStr(Ucase(Args),"<IFRAME") <> 0 Then
				Errors = 37
		ElseIf inStr(Ucase(Args),"<DIV") <> 0 Then
				Errors = 38
		ElseIf inStr(Ucase(Args),"<META") <> 0 Then
				Errors = 39
		ElseIf inStr(Ucase(Args),"<IMG") <> 0 Then
				Errors = 40
		ElseIf inStr(Ucase(Args),"<LINK") <> 0 Then
				Errors = 41
		ElseIf inStr(Ucase(Args),"<BODY") <> 0 Then
				Errors = 42
		ElseIf inStr(Ucase(Args),"<BGSOUND") <> 0 Then
				Errors = 43
		End If

		ChkSqlString = Errors
End Function

'##################################### 업로드파일 확장자 체크 함수 ###########################################
Private Function ChkFileName(Args)
	dim Errors
	Errors = 0
	
	If inStr(Ucase(Args),".EXE") <> 0 Then
			Errors = 501
	ElseIf inStr(Ucase(Args),".BAT") <> 0 Then
			Errors = 501
	ElseIf inStr(Ucase(Args),".COM") <> 0 Then
			Errors = 501
	ElseIf inStr(Ucase(Args),".ASP") <> 0 Then
			Errors = 501
	ElseIf inStr(Ucase(Args),".ASA") <> 0 Then
			Errors = 501		
	ElseIf inStr(Ucase(Args),".ASPX") <> 0 Then
			Errors = 501								
	ElseIf inStr(Ucase(Args),".HTML") <> 0 Then
			Errors = 501		
	ElseIf inStr(Ucase(Args),".HTM") <> 0 Then
			Errors = 501		
	ElseIf inStr(Ucase(Args),".HTA") <> 0 Then
			Errors = 501		
	ElseIf inStr(Ucase(Args),".HTR") <> 0 Then
			Errors = 501		
	ElseIf inStr(Ucase(Args),".CDX") <> 0 Then
			Errors = 501						
	ElseIf inStr(Ucase(Args),".CER") <> 0 Then
			Errors = 501																	
	ElseIf inStr(Ucase(Args),".JSP") <> 0 Then
			Errors = 501	
	ElseIf inStr(Ucase(Args),".PHP") <> 0 Then
			Errors = 501
	ElseIf inStr(Ucase(Args),";") <> 0 Then
			Errors = 501	
	ElseIf inStr(Ucase(Args),"..") <> 0 Then
			Errors = 501							
	End If
	
	If Errors <> 0 Then 
%>
<script language="javascript">
	alert("파일형식을 확인하여주시기 바랍니다.");
	history.back();
</script>	
<%	
		'필터에서 걸릴시 중단되도록 
		Response.End
	End If 
End Function
'#############################################################################################################

%>

