<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="YearAcc_BSYR.asp"-->
<html>
<head>
<title>종전근무지등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script>
//=======================================등록버튼====================================================
function NewWrite(BSYR,EMPCD) {
	location.href="FD11449.asp?BSYR="+BSYR+"&EMPCD="+EMPCD
}
</script>
</head>
<%	
	DIM CMPCD,	EMPCD,	BSYR,	CHECK,	YEARACC_TYPE
	DIM AP_RECV_DATE
	
	YEARACC_TYPE = Request("YEARACC_TYPE")

'=============================회사코드가져오기===========================	
	CMPCD = BORACOMCODE

	IF CMPCD = "" THEN 
		CMPCD = BoraGetValue(BoraInit, "CMPCD")
	END If
	
'=============================사번가져오기===============================
	EMPCD =BoraGetValue(BoraInit, "EMPCD") 
	
	IF EMPCD = "" Then
		EMPCD = Request("EMPCD") 
	END IF

'=============================기준년도가져오기===========================		
	BSYR =BoraGetValue(BoraInit, "BSYR") 	

	IF BSYR = "" THEN
		BSYR = Request("BSYR")
	END IF
	
	IF BSYR = "" THEN
		BSYR = "2013"
	END IF	

'=============================입력가능여부가져오기=======================	
	CHECK = Request("CHECK")
	
	'=== 추가서류 검토일이 끝나면 아르바이트 수정 제한 ===
	sDef = ""
	sDef = sDef & " SELECT AP_RECV_DATE "
	sDef = sDef & " FROM 	TBL_M_HAAB "
	sDef = sDef & "	WHERE 	CMPCD = '"& CMPCD &"'"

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
	sDef = sDef & "	,'"& BSYR &"'	AS 'BSYR' "
	sDef = sDef & "	,'"& CMPCD &"'	AS 'CMPCD' "
	sDef = sDef & "	,'"& CHECK &"'			AS 'CHECK' "
	sDef = sDef & "	,'"& EMPCD &"'		AS 'EMPCD' "	
	sDef = sDef & "	,DBO.F_GETKNAME('"& CMPCD &"','"& EMPCD &"') AS 'NMKRN'"	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly 	
%>
<body onLoad="initializeScreen();">
<div style="display:NONE;">
	<%= BoraGetTag(Rs, "BORA_CONFIRM",1) %>
	<%= BoraGetTag(Rs, "BORA_MODE",1) %>
	<%= BoraGetTag(Rs, "BORA_SER",1) %>	
	<%= BoraGetTag(Rs, "CMPCD",1) %>	
	<%= BoraGetTag(Rs, "BSYR",1) %>
</div>
<br>
<table align=center>
	<tr>
		<td>
			<div align="left" ID="S1" class="BUTTON_DIV">
			<table CLASS="BORAWRITETABLE" STYLE="WIDTH:100%">
				<tr> 
					<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%= BoraGetLabel("EMPCD",1) %></td>
					<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%"><%= BoraGetTag(Rs, "EMPCD",1) %></td>
					<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%= BoraGetLabel("NMKRN",1) %></td>
					<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%"><%= BoraGetTag(Rs, "NMKRN",1) %></td>
					<td CLASS="BORABUTTONTABLE" STYLE="WIDTH:20%">
					<% If Check <> "N" Then %>
						<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
						<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="닫기" id=CLOSE_BTN	class="CLOSE_BTN"	name=CLOSE_BTN	ACCESSKEY="C"	Onclick='javascript:self.close();' >
						<% Else %>
						<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="등록" id=SAVE_BTN	class="SAVE_BTN"	name=SAVE_BTN	ACCESSKEY="S"	Onclick="javascript:NewWrite('<%=BSYR%>','<%=EMPCD%>');">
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
			sDef = sDef & " 	 A.CMPCD"
			sDef = sDef & " 	,A.BSYR"
			sDef = sDef & " 	,A.EMPCD"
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
			sDef = sDef & "	AND A.CMPCD = '"& CMPCD &"'	"
			sDef = sDef & "	AND A.EMPCD = '"& EMPCD &"'		"
			sDef = sDef & " 	AND left(A.BSYR,4) = '"& Left(BSYR,4) &"'	"
			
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
