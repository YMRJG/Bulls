<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="YearAcc_Base_Year.asp"-->
<html>
<head>
<title>종전근무지등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script>
//=======================================등록버튼====================================================
function NewWrite(BASE_YEAR,EMP_NO) {
	location.href="FD11309.asp?BASE_YEAR="+BASE_YEAR+"&EMP_NO="+EMP_NO
}
</script>
</head>
<%	
	DIM COM_CODE,	EMP_NO,	BASE_YEAR,	CHECK,	YEARACC_TYPE
	DIM AP_RECV_DATE
	
	YEARACC_TYPE = Request("YEARACC_TYPE")

'=============================회사코드가져오기===========================	
	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END If
	
'=============================사번가져오기===============================
	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 
	
	IF EMP_NO = "" Then
		EMP_NO = Request("EMP_NO") 
	END IF

'=============================기준년도가져오기===========================		
	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	

	IF BASE_YEAR = "" THEN
		BASE_YEAR = Request("BASE_YEAR")
	END IF
	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = YearAcc_Base_Year
	END IF	

'=============================입력가능여부가져오기=======================	
	CHECK = Request("CHECK")
	
	'=== 추가서류 검토일이 끝나면 아르바이트 수정 제한 ===
	sDef = ""
	sDef = sDef & " SELECT AP_RECV_DATE "
	sDef = sDef & " FROM 	COMMON.DBO.TB7001 "
	sDef = sDef & "	WHERE 	COM_CODE = '"& Com_Code &"'"

	Set Rs = Dbcon.Execute(sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then
		AP_RECV_DATE = Rs("AP_RECV_DATE")
	End If
	
	Rs.Close

'=============================데이타가져오기(1번시트)====================	
	sDef = ""                              
	sDef = sDef & "SELECT	"
	sDef = sDef & "	''					AS 'BORA_CONFIRM' "
	sDef = sDef & "	,'SEL'			AS 'BORA_MODE' "
	sDef = sDef & "	,1					AS 'BORA_SER' "
	sDef = sDef & "	,'"& BASE_YEAR &"'	AS 'BASE_YEAR' "
	sDef = sDef & "	,'"& COM_CODE &"'	AS 'COM_CODE' "
	sDef = sDef & "	,'"& CHECK &"'			AS 'CHECK' "
	sDef = sDef & "	,'"& EMP_NO &"'		AS 'EMP_NO' "	
	sDef = sDef & "	,DBO.F_GETKNAME('"& COM_CODE &"','"& EMP_NO &"') AS 'K_NAME'"	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly 	
%>
<body onLoad="initializeScreen();">
<div style="display:NONE;">
	<%= BoraGetTag(Rs, "BORA_CONFIRM",1) %>
	<%= BoraGetTag(Rs, "BORA_MODE",1) %>
	<%= BoraGetTag(Rs, "BORA_SER",1) %>	
	<%= BoraGetTag(Rs, "COM_CODE",1) %>	
	<%= BoraGetTag(Rs, "BASE_YEAR",1) %>
</div>
<br>
<table align=center>
	<tr>
		<td>
			<div align="left" ID="S1" class="BUTTON_DIV">
			<table CLASS="BORAWRITETABLE" STYLE="WIDTH:100%">
				<tr> 
					<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%= BoraGetLabel("EMP_NO",1) %></td>
					<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%"><%= BoraGetTag(Rs, "EMP_NO",1) %></td>
					<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%= BoraGetLabel("K_NAME",1) %></td>
					<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%"><%= BoraGetTag(Rs, "K_NAME",1) %></td>
					<td CLASS="BORABUTTONTABLE" STYLE="WIDTH:20%">
					<% If Check <> "N" Then %>
						<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
						<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="닫기" id=CLOSE_BTN	class="CLOSE_BTN"	name=CLOSE_BTN	ACCESSKEY="C"	Onclick='javascript:self.close();' >
						<% Else %>
						<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="등록" id=SAVE_BTN	class="SAVE_BTN"	name=SAVE_BTN	ACCESSKEY="S"	Onclick="javascript:NewWrite('<%=BASE_YEAR%>','<%=EMP_NO%>');">
						<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="닫기" id=CLOSE_BTN	class="CLOSE_BTN"	name=CLOSE_BTN	ACCESSKEY="C"	Onclick='javascript:self.close();' >
						<% End If %>
					<% End If %>
					</td>
				</tr>
			</table>
			</div>
		</td>
	</tr>
	<tr>
		<td>
		<div align='center' ID="S2">
		<%		
'=============================데이타가져오기(2번시트)====================		
			sDef = ""                              
			sDef = sDef & " SELECT"
			sDef = sDef & " 	 A.COM_CODE"
			sDef = sDef & " 	,A.BASE_YEAR"
			sDef = sDef & " 	,A.EMP_NO"
			sDef = sDef & " 	,A.SER"
			sDef = sDef & " 	,A.OLD_CUST_CODE"
			sDef = sDef & " 	,A.OLD_CUST_NAME"
			sDef = sDef & " 	,A.OLD_START_DATE"
			sDef = sDef & " 	,A.OLD_END_DATE"
			sDef = sDef & " 	,A.OLD_ALL_AMT"
			sDef = sDef & "	,COMMON.DBO.F_FINDCODE('AAAA','172',A.OLD_DATA_TYPE) AS OLD_DATA_TYPE"
			sDef = sDef & " 	,(ISNULL(A.OLD_TAX_FREE,0)"
			sDef = sDef & " 		+ISNULL(A.OLD_WRK_TF_AMT,0)"
			sDef = sDef & " 		+ISNULL(A.OLD_FRGN_TF_AMT,0)"
			sDef = sDef & " 		+ISNULL(A.OLD_RD_TF_AMT,0)"
			sDef = sDef & " 		+ISNULL(A.OLD_UPBRING_TF_AMT,0)"
			sDef = sDef & " 		+ISNULL(A.OLD_SCHOOL_TF_AMT,0)"
			sDef = sDef & " 		+ISNULL(A.OLD_FRGN_WRK_TF_AMT,0)) AS OLD_ALL_TF_AMT"
			sDef = sDef & " FROM"
			sDef = sDef & " 	TB6035 A"
			sDef = sDef & " WHERE"
			sDef = sDef & " 	1 = 1"
			sDef = sDef & "	AND A.COM_CODE = '"& COM_CODE &"'	"
			sDef = sDef & "	AND A.EMP_NO = '"& EMP_NO &"'		"
			'If Len(base_year)="7" then
			sDef = sDef & " 	AND A.BASE_YEAR like '"& Left(BASE_YEAR,4) &"%'	"
			'elseIf Len(base_year)="4" then
			'sDef = sDef & " 	AND left(A.BASE_YEAR,4) = '"& BASE_YEAR &"'	"
			'End if
			If UCase(SESSION("uSER_ID")) = "YONG2RI" Then
				'Response.WRITE sDef
				'Response.end
			End IF
'			call BoraLISTSheet(sDef, BoraInit, 10, 2)
			call BoraListSheetLine(sDef, BoraInit, 10, 2)
		%>
		</div>	
		</td>
	</tr>
</table>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</body>
</html>
