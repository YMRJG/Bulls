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
<table  border=1 cellpadding=0 cellspacing=0 width=320 style='display:none;' id ="testTbl">
	<tr height=18 style='height:13.5pt'>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >회사코드 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >지급년월 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >급상여구분 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >사번 </td>
<%
For i = 0 To Givecnt	

%>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;'><%=arrGive(0,i)%></td>
<%
Next 

For j = 0 To Deducnt	

%>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;'><%=arrDedu(0,j)%></td>
<%
Next 
%>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >기타비과세 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >생산직비과세 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >국외근로 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >비급여 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >소득세미반영 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >미신고비과세 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >육아보육수당 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >연구활동비 </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >학자금비과세 </td>
		<td class='xl25' width=80 style='width:60pt' >작업자</td>
	</tr>
	<tr height=18 style='height:13.5pt'>
		<td class='xl25' width=80 style='width:60pt' >cmpCd</td>
		<td class='xl25' width=80 style='width:60pt' >prvYymm</td>
		<td class='xl25' width=80 style='width:60pt' >sqnNmb</td>
		<td class='xl25' width=80 style='width:60pt' >empCd</td>
<%
If    IsArray(arrGive) = True Then 
For i = 0 To Givecnt	

%>
		<td class='xl25' width=80 style='width:60pt' >prvAmt<%=arrGive(1,i)%></td>
<%
Next 
End If 
%>
<%
If    IsArray(arrDedu) = True Then 
For j = 0 To Deducnt	

%>
		<td class='xl25' width=80 style='width:60pt' >deduAmt<%=arrDedu(1,j)%></td>
<%
Next 
End If 
%>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >Etc_Tf_Amt </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >Ngt_Wrk_Tf_Amt </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >Frgn_Tf_Amt </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >No_Pay_Amt </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >No_Stan_Amt </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >NO_RETURN_TF_AMT </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >UpBring_Tf_Amt </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >RD_Tf_Amt </td>
		<td class='xl25' width=80 style='width:60pt;font-size:9pt;font-weight:bolder;' >School_TF_Amt </td>
		<td class='xl25' width=80 style='width:60pt' >wrker</td>
	</tr>
	<tr height=18 style='height:13.5pt'>
		<td class='xl25' width=80 style='width:60pt' ><%=session("cmpCd")%></td>
		<td class='xl25' width=80 style='width:60pt' >2023-01</td>
		<td class='xl25' width=80 style='width:60pt' >A001</td>
		<td class='xl25' width=80 style='width:60pt' >12345678</td>
<%
If    IsArray(arrGive) = True Then 
For i = 0 To Givecnt	

%>
		<td class='xl25' width=80 style='width:60pt' >0</td>
<%
Next 
End If 
%>
<%
If    IsArray(arrDedu) = True Then 
For j = 0 To Deducnt	

%>
		<td class='xl25' width=80 style='width:60pt' >0</td>
<%
Next 
End If 
%>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >0</td>
		<td class='xl25' width=80 style='width:60pt' >wrker</td>
	</tr>
<!--#include virtual="/include/dbClose.html" -->
</table>
</body>
