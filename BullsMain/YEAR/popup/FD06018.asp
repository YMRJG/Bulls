<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>정정내역등록[신용카드]</title>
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
		BoraData.addPara("PROGRAM_NAME","FD06018");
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
	END If
	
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
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD1",1)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD2",1)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD3",1)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD4",1)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD5",1)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD8",1)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD9",1)%>
<%=BoraGetTag(Rs,"WORKER",1)%>
<%=BoraGetTag(Rs,"CREDIT_CARD4",1)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD4",1)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD4",1)%>
<%=BoraGetTag(Rs,"ADDDOCU_CREDIT_CARD",1)%>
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
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경전금액</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경후금액</TD>
		<TD STYLE="WIDTH:32%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정정사유</TD>	
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">입력자</TD>
	</TR>	
	<TR>
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="6">신용카드공제</TD>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">신용카드</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"CREDIT_CARD1",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_CREDIT_CARD1",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:32%"><%=BoraGetTag(Rs,"NOTE_CREDIT_CARD1",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD1",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">직불카드</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"CREDIT_CARD5",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_CREDIT_CARD5",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:32%"><%=BoraGetTag(Rs,"NOTE_CREDIT_CARD5",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD5",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">현금영수증</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"CREDIT_CARD2",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_CREDIT_CARD2",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:32%"><%=BoraGetTag(Rs,"NOTE_CREDIT_CARD2",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD2",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">학원<BR>지로납부</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"CREDIT_CARD3",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_CREDIT_CARD3",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:32%"><%=BoraGetTag(Rs,"NOTE_CREDIT_CARD3",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD3",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">전통시장 사용분</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"CREDIT_CARD8",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_CREDIT_CARD8",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:32%"><%=BoraGetTag(Rs,"NOTE_CREDIT_CARD8",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD8",1)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대중교통 사용분</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"CREDIT_CARD9",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_CREDIT_CARD9",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:32%"><%=BoraGetTag(Rs,"NOTE_CREDIT_CARD9",1)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD9",1)%></TD>
	</TR>
</TABLE>
</DIV>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
