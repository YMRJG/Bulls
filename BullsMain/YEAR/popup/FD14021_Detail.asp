<!--#include file="../dbCon/Dbcon.asp"-->
<!--#include virtual="/Helloinc/HelloGlobal.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<%

Dim sDef,	Rs,	Base_Year,	Num
Dim Docu_Type,	Docu_Send_Date,	Docu_Send_Type
Dim Receipt_Yn,	Submit_Yn,	Process


Com_Code = Request("Com_Code")
Base_Year = Request("Base_Year")
Emp_No = Request("Emp_No")
Num = Request("Num")

If Num = "" Then
	Num = "0"	
End If
	
%>
<html>
<head>
<meta http-equiv="Content-Language" content="ko">
<title>연말정산 추가서류</title>
<link href="../FD15/style.css" type=text/css rel=stylesheet>
<script language="javascript">

function isDate(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 4) {
			el.value = el.value + "-";
		} else if (el.value.length == 7) {
			el.value = el.value + "-";
		}
	}
	return;
}

function Row_Save() {

	var Receipt_Yn = sform.Receipt_Yn.value;
	var Submit_Yn = sform.Submit_Yn.value;
	
	if ((Receipt_Yn == "")&&(Submit_Yn=="")){
		if(confirm("저장 하시겠습니까?")) {
			sform.action = "FD14021_Proc.asp";
			sform.submit();
		}
	}else{
		alert("접수 또는 처리 된 내역은 수정할 수 없습니다!")
	}
	return;
}

function Row_Delete() {

	var Receipt_Yn = sform.Receipt_Yn.value;
	var Submit_Yn = sform.Submit_Yn.value;
	
	if ((Receipt_Yn == "")&&(Submit_Yn=="")){
		if(confirm("삭제 하시겠습니까?")) {
			sform.Process.value = "Delete";
			sform.action = "FD14021_Proc.asp";
			sform.submit();
		}
	}else{
		alert("접수 또는 처리 된 내역은 삭제할 수 없습니다!")
	}
	return;
	
}

</script>

</head>
<body oncontextmenu='return false' ondragstart='return false' leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">
<form name="sform" action="FD14021_Detail.asp">
<!-- 위치 시작 -->
<br>
<table border="0" cellspacing="0" style="border-collapse: collapse" id="AutoNumber2" width="850" align="center">
	<tr>
        <td width="15" align="center" height="28"><img border="0" src="../images/Arrow_01.gif"></td>
        <td width="835" height="28"><font color="#000000"><b>연말정산 &gt; 정정내역 &gt; 추가서류접수</b></font></td>
    </tr>
</table>
<!-- 위치 끝 -->
<!-- 컨텐츠 시작 -->
<img src="../Image/blank.gif" border="0" width="1" height="6"> 
<table border="0" cellspacing="1" cellpadding="2" bgcolor="64598e" width="850" align="center">
	<tr align="center" bgcolor="CFCBDE"> 
		<td width="250" height="40" bgcolor="#C6D9ED">서류종류</td>
		<td width="70" height="40" bgcolor="#C6D9ED">발송일</td>
		<td width="370" height="40" bgcolor="#C6D9ED">발송방법</td>
		<td width="80" height="40" bgcolor="#C6D9ED">접수여부</td>
		<td width="80" height="40" bgcolor="#C6D9ED">처리여부</td>  
	</tr>
	<%
		sDef = ""
		sDef = sDef & " SELECT"		
		sDef = sDef & "		COM_CODE AS COM_CODE "
		sDef = sDef & "		,EMP_NO AS EMP_NO "
		sDef = sDef & "		,BASE_YEAR AS BASE_YEAR "
		sDef = sDef & "		,NUM AS NUM "
		sDef = sDef & "		,DOCU_TYPE AS DOCU_TYPE "
		sDef = sDef & "		,DOCU_SEND_DATE AS DOCU_SEND_DATE "
		sDef = sDef & "		,DOCU_SEND_TYPE AS DOCU_SEND_TYPE "
		sDef = sDef & "		,CASE WHEN RECEIPT_DATE <> '' THEN '○' ELSE '' END AS RECEIPT_YN "
		sDef = sDef & "		,CASE WHEN SUBMIT_DATE <> '' THEN '○' ELSE '' END AS SUBMIT_YN "		
		sDef = sDef & " FROM	COMMON.DBO.TB7901 A	"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE 	= '"& COM_CODE &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.EMP_NO 	= '"& EMP_NO &"'"
		sDef = sDef & "		AND A.NUM 		= '"& NUM &"'"
	
		Set Rs = Dbcon.Execute (sDef)
	
	If Not(Rs.EOF or Rs.BOF) Then
		Num 			= Rs("Num")
		Docu_Type 		= Rs("Docu_Type")
		Docu_Send_Date 	= Rs("Docu_Send_Date")
		Docu_Send_Type 	= Rs("Docu_Send_Type")
		Receipt_Yn 		= Rs("Receipt_Yn")
		Submit_Yn 		= Rs("Submit_Yn")
		Process 		= "Save"
	Else
		Num = ""
		Docu_Type = ""
		Docu_Send_Date = ""
		Docu_Send_Type = ""
		Receipt_Yn = ""
		Submit_Yn = ""
		Process = "Insert"
	End If
	
	%>
	<tr align="center">
		<td bgcolor="ffffff" align="center" width="250"><input type="text" class="textboxx" name="Docu_Type" size="40" value="<%=Docu_Type%>"></td>
		<td bgcolor="ffffff" align="center" width="70"><input type="text" class="textboxx" name="Docu_Send_Date" size="10" maxlength="10" value="<%=Docu_Send_Date%>" onkeyup="javascript:return isDate(this)"></td>
		<td bgcolor="ffffff" align="center" width="370"><input type="text" class="textboxx" name="Docu_Send_Type" size="60" value="<%=Docu_Send_Type%>"></td>
		<td bgcolor="ffffff" align="center" width="80"><input type="text" class="textboxx" name="Receipt_Yn" size="10" value="<%=Receipt_Yn%>" readOnly style="border-style:none;text-align:center;"></td>
		<td bgcolor="ffffff" align="center" width="80"><input type="text" class="textboxx" name="Submit_Yn" size="10" value="<%=Submit_Yn%>" readOnly style="border-style:none;text-align:center;"></td>
	</tr>
</table><br>
<table width="850" border="0" cellspacing="0" cellpadding="0" height="35" align="center">
	<tr>
		<td align="left" height="18" width="425"><% If Process = "Insert" Then %>&nbsp;<% Else %>&nbsp;&nbsp;<font color="#FF0000">* 접수 또는 처리된 내역은 수정/삭제 하실 수 없습니다!</font><% End If %></td>
		<td align="right" height="18" width="425">
			<a href="javascript:Row_Save()"><% If Process = "Insert" Then %><img border="0" style="cursor:hand" src="../images/Btn_Save.gif"><% Else %><img border="0" style="cursor:hand" src="../images/Btn_Modify.gif"><% End If %></a>
			<% If Process = "Save" Then %>
			<a href="javascript:Row_Delete()"><img border="0" style="cursor:hand" src="../images/btn_Del.gif"></a>
			<% End If %>
			<a href="javascript:window.close()"><img border="0" style="cursor:hand" src="../images/btn_Self_Close.gif"></a>
			<input type="hidden" name="Com_Code" value="<%=Com_Code%>">
			<input type="hidden" name="Emp_No" value="<%=Emp_No%>">
			<input type="hidden" name="Base_Year" value="<%=Base_Year%>">
			<input type="hidden" name="Num" value="<%=Num%>">
			<input type="hidden" name="Process" value="<%=Process%>">
		</td>
	</tr>
</table>
<!-- 내용 끝 -->
</form>
</body>
</html>
<%
	Rs.Close
	Set Rs = Nothing
%>
