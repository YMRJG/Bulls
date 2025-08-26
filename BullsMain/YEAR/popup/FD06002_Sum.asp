
<%
Option Explicit
%>
<!--#include file="../Fd09/Dbcon.asp"-->
<!--#include file="../Fd09/Common.asp"-->
<!--#include file="YearAcc_Base_Year.asp"-->
<%

Dim sDef, Rs, Rs1
Dim COM_NAME,Base_Year,Emp_No
DIM	TOTAL_COUNT ,	SEND_OK_COUNT ,SEND_YET_COUNT,BASE_COUNT,REMAIN_COUNT 


'/**** 정산 자료 구하기 ****/
COM_CODE = Request("COM_CODE")
Base_Year = Request("Base_Year")
Emp_No = Request("Emp_No")

'response.write "COM_NAME"+COM_NAME
'response.end

' 사원리스트에서 사원 선택하면 기본값 셋팅
If Com_Code <> "" Then 

	sDef = ""
	sDef = sDef & "	Select  COUNT(*)		AS 	TOTAL_COUNT		"
	sDef = sDef & "			,SUM(CASE WHEN ISNULL(SEND_YET_YN,'')='Y' AND ISNULL(SEND_OK_YN,'')='Y' THEN 1 ELSE 0	END ) "
	sDef = sDef & "				+ SUM(CASE WHEN ISNULL(SEND_YET_YN,'')='' AND ISNULL(SEND_OK_YN,'')='' THEN 1 ELSE 0	END ) "
	sDef = sDef & "				AS SEND_OK_COUNT	"
	sDef = sDef & "			,SUM(CASE WHEN ISNULL(SEND_YET_YN,'')='Y' AND ISNULL(SEND_OK_YN,'N')='N' THEN 1 ELSE 0	END ) AS SEND_YET_COUNT	"
	sDef = sDef & "			,0 AS BASE_COUNT	"
	sDef = sDef & "			,0 AS REMAIN_COUNT "
	sDef = sDef & "			,B.COM_NAME	as  COM_NAME	"
		 
	sDef = sDef & "	from TB6033 A ,COMMON.DBO.TB7001 B "
	sDef = sDef & " Where 	A.Com_Code=B.Com_Code		"
	sDef = sDef & "	And 	A.Com_Code = '" & Com_Code & "'" 
	sDef = sDef & "	 AND BASE_YEAR="  & Base_Year
	sDef = sDef & "	GROUP BY COM_NAME "

	Set Rs = Dbcon.Execute(sDef)
	
	If  Not (Rs.EOF and Rs.BOF) Then
		COM_NAME = Rs("COM_NAME")
		TOTAL_COUNT = Rs("TOTAL_COUNT")
		SEND_OK_COUNT = Rs("SEND_OK_COUNT")
		SEND_YET_COUNT = Rs("SEND_YET_COUNT")
		BASE_COUNT = Rs("BASE_COUNT")
		REMAIN_COUNT = Rs("REMAIN_COUNT")
	End IF	

	Set Rs= Nothing
End If
If COM_NAME="" Then COM_NAME=COM_CODE


%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ks_c_5601-1987">
<title>연말정산 서류제출자 집계표</title>
<link rel="stylesheet" type="text/css" href="../Style.css">
<Style Type = "Text/css">
body, select,td,table,input
{
    COLOR: black;
    FONT: 8pt/8pt "굴림";
    LIST-STYLE: upper-roman inside;
    TEXT-ALIGN: left;
    TEXT-DECORATION: none
}
H3
{
    FONT-STYLE: normal;
    FONT-WEIGHT: normal;
    TEXT-ALIGN: left
}
A:link
{
    COLOR: steelblue;
    TEXT-DECORATION: none
}
A:active
{
    COLOR: navy;
    TEXT-DECORATION: none
}
A:visited
{
    COLOR: navy;
    TEXT-DECORATION: none
}
A:hover
{
    COLOR: blue;
    TEXT-DECORATION: none
}
td
{
    FONT-SIZE: 8pt;
    LINE-HEIGHT: 11pt
}
UL
{
    LINE-HEIGHT: 10pt
}
body {
scrollbar-face-color: white;
scrollbar-shadow-color: #0000FF;
scrollbar-highlight-color: white;
scrollbar-3dlight-color: #0000FF;
scrollbar-darkshadow-color: white;
scrollbar-track-color: white;
scrollbar-arrow-color: #0000FF;
}
.textboxx {border: 1px solid #CBC8DB; text-align:right; font-size:8pt;}

</style>

<script language="javascript" src="/Script/sysPubScript.js"></script>
<script language="javascript">

//=======================================날짜형식에 맞춰 '-' 넣어주기 ===========================================
function checkDate(el) {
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
</script>
</head>
<body>
<form name="form" action="FD06002_Sum.asp" method="post">

<!--기본정보 시작-->
<br>
<!--거주구분-->
<H2>연말정산 서류제출자 집계표</H>
<br>
<br>
<br>
<table border="1" cellpadding="0" cellspacing="0" width="400" bordercolor="#64598E" style="border-collapse: collapse">
	<tr>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center">회사명</td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center"><%=COM_NAME%>&nbsp;</td>		
		<td width="100" bgcolor="#CFCBDE" height="18" align="" style="text-align: center">연말정산년도</td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center"><%=Base_year%>&nbsp;</td>
	</tr>
	<tr>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center">총대상인원</td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: right"><%=TOTAL_COUNT%>&nbsp;</td>		
		<td width="100" bgcolor="#CFCBDE" height="18" align="" style="text-align: center">제출인원</td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: right"><%=SEND_OK_COUNT%>&nbsp;</td>
	</tr>
	<tr>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center">미제출인원</td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: right"><%=SEND_YET_COUNT%>&nbsp;</td>		
		<td width="100" bgcolor="#CFCBDE" height="18" align="" style="text-align: center">기본공제인원</td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: right"><%=BASE_COUNT%>&nbsp;</td>
	</tr>
	<tr>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center">잔여인원</td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: right"><%=REMAIN_COUNT%>&nbsp;</td>		
		<td width="100" bgcolor="#CFCBDE" height="18" align="" style="text-align: center"></td>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center"></td>
	</tr>
	<tr>
		<td width="100" bgcolor="#CFCBDE" height="30" align="" style="text-align: center">비 고</td>
		<td width="" height="18" colspan="3">&nbsp;<input type="text" name="REMARK" style="border: 1px solid #CCCCCC; font-size:8pt;" value="" size="50" tabindex="0" ></td>
	</tr>
</table><br>
</form>
</body>
</html>
