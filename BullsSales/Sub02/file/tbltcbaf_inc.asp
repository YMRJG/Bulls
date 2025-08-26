<%
sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			Item_Name,Item_sqnNmb "
sDef = sDef & " From "
sDef = sDef & " 			tbl_m_habb "
sDef = sDef & " Where "
sDef = sDef & " 			cmpCd = '"&session("cmpCd")&"'"
sDef = sDef & " 		And sqnNmb = 'A001'"
sDef = sDef & " 		And manager_check = 'Y'"
'sDef = sDef & " 		And prvYymm ='2022-06'"
sDef = sDef & " Order by "
sDef = sDef & " 			Item_sqnNmb "
'Response.write sDef
Set Rs1 = Dbcon.Execute(sDef)

If Not(Rs1.eof And Rs1.bof) Then
	arrGive = Rs1.getRows()
End If 
Rs1.close
Set Rs1 = Nothing

If    IsArray(arrGive) = True Then 
Givecnt = ubound(arrGive, 2)
End If 

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			Item_Name,Item_sqnNmb "
sDef = sDef & " From "
sDef = sDef & " 			tbl_m_hacb "
sDef = sDef & " Where "
sDef = sDef & " 			cmpCd = '"&session("cmpCd")&"'"
sDef = sDef & " 		And sqnNmb = 'A001'"
sDef = sDef & " 		And 1=2"
sDef = sDef & " Order by "
sDef = sDef & " 			Item_sqnNmb "

Set Rs1 = Dbcon.Execute(sDef)

If Not(Rs1.eof And Rs1.bof) Then
	arrDedu = Rs1.getRows()
	If    IsArray(arrDedu) = True Then 
		Deducnt = ubound(arrDedu, 2)
	End If 
Else
	arrDedu=""
	Deducnt=-1
End If 
Rs1.close



%>
<body>
<table  border=1 cellpadding=0 cellspacing=0 width=320 style="display:none;" id ="testTbl">
	<tr height=18 style='height:13.5pt'>
		<td>회사코드 </td>
		<td>지급년월 </td>
		<td>급상여구분 </td>
		<td>사번 </td>
		<td>성명 </td>
<%
For i = 0 To Givecnt	

%>
		<td><%=arrGive(0,i)%></td>
<%
Next 
If    IsArray(arrDedu) = True Then 
For j = 0 To Deducnt	

%>
		<td><%=arrDedu(0,j)%></td>
<%
Next 
End if
%>

		<td>작업자</td>
	</tr>
	<tr height=18 style='height:13.5pt'>
		<td>cmpCd</td>
		<td>prvYymm</td>
		<td>sqnNmb</td>
		<td>empCd</td>
		<td>nmKrn</td>
<%
If    IsArray(arrGive) = True Then 
For i = 0 To Givecnt	

%>
		<td>prvAmt<%=arrGive(1,i)%></td>
<%
Next 
End If 
%>
<%
If    IsArray(arrDedu) = True Then 
For j = 0 To Deducnt	

%>
		<td>deduAmt<%=arrDedu(1,j)%></td>
<%
Next 
End If 
%>
		<td>wrker</td>
	</tr>
<%
sDef=""
sDef=sDef&" select * "
sDef=sDef&" from tbl_t_baab a"
sDef=sDef&" where a.cmpCd='"&session("cmpCd")&"' "
sDef=sDef&" and a.dprCd='"&session("dprCd")&"' "
sDef=sDef&" and (a.work_state='A001' or isnull(a.retire_date,'') >= '"&Date()&"')"

Set Rs = dbcon.execute(sDef)
If Not(Rs.eof And Rs.bof) Then
Do Until Rs.eof
%>



	<tr height=18 style='height:13.5pt'>
		<td><%=session("cmpCd")%></td>
		<td><%=prvYymm%></td>
		<td>A001</td>
		<td><%=Rs("empCd")%></td>
		<td><%=Rs("nmKrn")%></td>
<%
If    IsArray(arrGive) = True Then 
For i = 0 To Givecnt	

%>
		<td></td>
<%
Next 
End If 
%>
<%
If    IsArray(arrDedu) = True Then 
For j = 0 To Deducnt	

%>
		<td></td>
<%
Next 
End If 
%>
		<td>wrker</td>
	</tr>
	<%
Rs.movenext
Loop
End if
	%>
<!--#include virtual="/include/dbClose.html" -->
</table>
</body>
