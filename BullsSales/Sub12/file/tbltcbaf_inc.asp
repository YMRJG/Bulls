<%
sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			Item_Name,Item_sqnNmb "
sDef = sDef & " From "
sDef = sDef & " 			tbl_m_habb "
sDef = sDef & " Where "
sDef = sDef & " 			cmpCd = '"&session("cmpCd")&"'"
sDef = sDef & " 		And sqnNmb = 'A001'"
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
'sDef = sDef & " 		And prvYymm ='2022-06'"
sDef = sDef & " Order by "
sDef = sDef & " 			Item_sqnNmb "

Set Rs1 = Dbcon.Execute(sDef)

If Not(Rs1.eof And Rs1.bof) Then
	arrDedu = Rs1.getRows()
End If 
Rs1.close

If    IsArray(arrDedu) = True Then 
Deducnt = ubound(arrDedu, 2)
End If 


%>
<body>
<table  border=1 cellpadding=0 cellspacing=0 width=320 style="display:none;"id ="testTbl">
	<tr height=18 style='height:13.5pt'>
		<td>회사코드 </td>
		<td>지급년월 </td>
		<td>급상여구분 </td>
		<td>사번 </td>
<%
For i = 0 To Givecnt	

%>
		<td><%=arrGive(0,i)%></td>
<%
Next 

For j = 0 To Deducnt	

%>
		<td><%=arrDedu(0,j)%></td>
<%
Next 
%>
		<td>기타비과세 </td>
		<td>생산직비과세 </td>
		<td>국외근로 </td>
		<td>비급여 </td>
		<td>소득세미반영 </td>
		<td>미신고비과세 </td>
		<td>육아보육수당 </td>
		<td>연구활동비 </td>
		<td>학자금비과세 </td>
		<td>작업자</td>
	</tr>
	<tr height=18 style='height:13.5pt'>
		<td>cmpCd</td>
		<td>prvYymm</td>
		<td>sqnNmb</td>
		<td>empCd</td>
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
		<td>Etc_Tf_Amt </td>
		<td>Ngt_Wrk_Tf_Amt </td>
		<td>Frgn_Tf_Amt </td>
		<td>No_Pay_Amt </td>
		<td>No_Stan_Amt </td>
		<td>NO_RETURN_TF_AMT </td>
		<td>UpBring_Tf_Amt </td>
		<td>RD_Tf_Amt </td>
		<td>School_TF_Amt </td>
		<td>wrker</td>
	</tr>
	<tr height=18 style='height:13.5pt'>
		<td><%=session("cmpCd")%></td>
		<td>2023-01</td>
		<td>A001</td>
		<td>0012345</td>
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
		<td></td>
		<td></td>
		<td></td>
		<td></td>
		<td></td>
		<td></td>
		<td></td>
		<td></td>
		<td></td>
		<td>wrker</td>
	</tr>
<!--#include virtual="/include/dbClose.html" -->
</table>
</body>
