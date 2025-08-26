<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>추가서류접수</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">

function beforeSendData(){
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var r_date = getFieldValue("S2_RECEIPT_DATE",i);
		var s_date = getFieldValue("S2_SUBMIT_DATE",i);

		if( (conf=="Y")&&((r_date != "")||(s_date != "")) ){
			alert("접수 및 처리된 데이타는 수정/삭제 하실 수 없습니다!");
			return false;
		}
	
	}
	return true;
}

function beforeDeleteData(){
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var r_date = getFieldValue("S2_RECEIPT_DATE",i);
		var s_date = getFieldValue("S2_SUBMIT_DATE",i);

		if( (conf=="Y")&&((r_date != "")||(s_date != "")) ){
			alert("접수 및 처리된 데이타는 수정/삭제 하실 수 없습니다!");
			return false;
		}
	
	}
	return true;
}

function afterDeleteData(){
	SearchData();
	opener.form.submit();
	return true;
}
function afterSendData(){
	SearchData();
	opener.form.submit();
	return true;
}

</script>

<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END If
	
	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 

	If Emp_No = "" Then
		Emp_No = Request("EMP_NO") 
	End If
		
	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	

	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END If
	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2009"
	END IF	

	DIM DISPLAY_OFFTYPE

	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(IsNull(Submit_Term,''),' ' ,'') = '' THEN '"& DISPLAY_OFFTYPE &"' "
	sDef = sDef & "				  Else  (CASE WHEN IsNull(Submit_Term,'') < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & " FROM 	COMMON.DBO.TB7001"
	sDef = sDef & " WHERE 	1=1"
	sDef = sDef & "	AND		COM_CODE = '" & Com_Code & "' "
	
	Set Rs = Dbcon.Execute (sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
	End If 

	Rs.Close 

	'================================================================================		
	sDef = ""                              
	sDef = sDef & " SELECT"
	sDef = sDef & "			 ''										AS BORA_CONFIRM"
	sDef = sDef & "			,''										AS BORA_MODE"
	sDef = sDef & "			,1										AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'			AS COM_CODE"
	sDef = sDef & "			,'"& BASE_YEAR &"'			AS BASE_YEAR"
	sDef = sDef & "			,'"& EMP_NO &"'				AS EMP_NO"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<body oncontextmenu='return false' ondragstart='return false' BGCOLOR="#FFFFFF" onload="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"DISPLAY_OFFTYPE",1)%>
</div>
<div CLASS="BUTTON_DIV">
	<table class="BORABUTTONTABLE">
		<TR>
			<TD align="left"><b>* 연말정산 > 정정내역 > 추가서류접수</b></TD>
		</TR>				
	</TABLE>
<%	If Display_OffType = "N" Then  %>
	<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right">
				<!-- Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="test" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:Jumin_Check('721327-2830512');" -->
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
		</TR>				
	</TABLE>
<%	End if %>
</div><br>
<div align="center" ID="S2">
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
		sDef = sDef & "		,CASE WHEN RECEIPT_DATE <> '' THEN '○' ELSE '' END AS RECEIPT_DATE "
		sDef = sDef & "		,CASE WHEN SUBMIT_DATE <> '' THEN '○' ELSE '' END AS SUBMIT_DATE "		
		sDef = sDef & " FROM	COMMON.DBO.TB7901 A	"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE 	= '"& COM_CODE &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.EMP_NO 	= '"& EMP_NO &"'"
		sDef = sDef & "	ORDER BY A.NUM"	

		If Display_OffType = "N" Then
			call BoraDetailSheetGen	(sDef, BoraInit, 10, 2)    
		ELSE
			call BoraLISTSheet(sDef, BoraInit, 10, 2)
		END IF
	%>
</div>

<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>


