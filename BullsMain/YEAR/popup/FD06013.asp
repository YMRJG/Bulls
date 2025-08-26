<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>정정내역등록[주택자금공제]</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">

function BatchProcess(Gubun) {

	if ( Gubun == "Delete" && confirm("정정내역을 삭제하시겠습니까?") == true) {

			var BoraData = new DataDictionary("G_FD06010_A001");

			BoraData.sheet = "1";
			BoraData.controltype = "F";

			BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
			BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addPara("PROGRAM_NAME","FD06013");
			BoraData.addPara("WORKER","<%=BORAUSERID%>");

			var DataValue = SelectData(BoraData);

			var ReturnMessage = SelectValue(DataValue,"RETURNMESSAGE");

			alert(ReturnMessage);
			SearchData();

	}

}

function CHANGE_WORKER(){

	var fieldName = event.srcElement.name;
	var fieldLen = fieldName.length;
	var changeField = "S1_WORKER_" + fieldName.substring(8,fieldLen);

	setValue(changeField, "<%=SESSION("USER_ID")%>");

}

function afterSendData(){

	var BoraData = new DataDictionary("G_FD06010_A001");

	BoraData.sheet = "1";
	BoraData.controltype = "F";

	BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
	BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	BoraData.addPara("PROGRAM_NAME","");
	BoraData.addPara("WORKER","<%=BORAUSERID%>");

	var DataValue = SelectData(BoraData);

	SearchData();
}
</script>

<%
	DIM COM_CODE	,BASE_YEAR	,EMP_NO

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

	EMP_NO =BoraGetValue(BoraInit, "EMP_NO")

	If Emp_No = "" Then
		EMP_NO =REQUEST("EMP_NO")
	End If

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR")
	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF
	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2012"
	END IF

	SDEF = ""
	SDEF = SDEF & " EXEC P_FD06010_A002 					"
	SDEF = SDEF & " 		 @COM_CODE = '"& COM_CODE &"'	"
	SDEF = SDEF & " 		,@BASE_YEAR = '"& BASE_YEAR &"'	"
	SDEF = SDEF & " 		,@EMP_NO = '"& EMP_NO &"'		"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<DIV STYLE=DISPLAY:NONE>
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT5",1)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT4",1)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT3",1)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT2",1)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT1",1)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT6",1)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT7",1)%>

<%=BoraGetTag(Rs,"HOUSE_DETAIL2",1)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_DETAIL2",1)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_DETAIL2",1)%>

<%=BoraGetTag(Rs,"HOUSE_DETAIL3",1)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_DETAIL3",1)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_DETAIL3",1)%>

<%=BoraGetTag(Rs,"HOUSE_DETAIL4",1)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_DETAIL4",1)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_DETAIL4",1)%>
<%=BoraGetTag(Rs,"WORKER",1)%>
<%=BoraGetTag(Rs,"ADDDOCU_HOUSE_AMT",1)%>
</div>
<div CLASS="BUTTON_DIV" align='center'>
<table STYLE="WIDTH:90%">
	<TR>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick="javascript:SendData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
	</TR>
</TABLE>
</div>
<DIV class="MASTER_DIV" align='center' id="S1">
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:90%">
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"  STYLE="WIDTH:20%"><%=BoraGetLabel("BASE_YEAR",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:30%"><%=BoraGetTag(Rs,"BASE_YEAR",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"  STYLE="WIDTH:20%"><%=BoraGetLabel("EMP_NO",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:30%"><%=BoraGetTag(Rs,"EMP_NO",1)%><%=BoraGetTag(Rs,"K_NAME",1)%></TD>
	</TR>
<TABLE>
<br>
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:90%" border="1" bordercolor="#C3C3C3">
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:16%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경전금액</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경후금액</TD>
		<TD STYLE="WIDTH:22%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정정사유</TD>
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">입력자</TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="7">주택자금공제</TD>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">임차(취득)<br>
		차입원리금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT3",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT3",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT3",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT3",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">월세액</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT5",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT5",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT5",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT5",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">저당차입금<br>이자상환(10년)</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT2",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT2",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT2",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT2",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">저당차입금<br>이자상환(15년)</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT1",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT1",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT1",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT1",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">저당차입금<br>이자상환(30년)</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT4",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT4",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT4",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT4",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">고정금리·비거치식</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT6",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT6",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT6",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT6",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">기타대출</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT7",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT7",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT7",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT7",1)%></TD>
	</TR>
</TABLE>
</DIV>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
