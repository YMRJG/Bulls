<!--#include virtual="/UniqueInc/dbcon.asp"-->
<% 
	Session.CodePage = 65001
	Response.Charset = "utf-8"
	Response.Expires = 0 
%>
<% Response.Buffer = true %>

<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

<%
	hp = Request("hp")
	pcity= Request("pcity")

	sDef = ""
	sDef = sDef & " Select empCd "		
	sDef = sDef & " From Payroll.dbo.tbl_t_baab  "
	sDef = sDef & " Where cmpcd = 'C143' and replace(hand_phone,'-','') = '"& replace(hp,"-","") &"'"


	If (Request.ServerVariables("REMOTE_ADDR") = "121.131.232.161") or (Request.ServerVariables("REMOTE_ADDR") = "125.187.19.67")  Then
		Response.write "sDef_1 = " & sDef & "<br>"
	End if

	Set Rs = Dbcon.Execute(sDef)

	If Rs.EOF Then
%>			
		<script langauge="javascript">	
			alert('입력하신 휴대폰과 매칭되는 사번이 없습니다.');
		</script>	
		
<%	
	Else
%>			
		<script langauge="javascript">	
			alert('사번 :' + '<%=Rs("empCd")%>');
		</script>	
		
<%			
	End if
%>

<form name="Check" method="post" action="index.exp?pcity=green">
<input type="hidden" name="pcity" value="<%=pcity%>">
</form>

<script langauge="javascript">
document.Check.submit();
</script>

