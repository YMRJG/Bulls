<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>연말정산 일정</title>
<link href="basic_ASP.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<%

	DIM COM_CODE, BASE_YEAR, SER, CHARGE_NAME
	DIM CHECK_TERM_DATE1, RESULT_OPEN_DATE1, AP_RECV_DATE

	COM_CODE = BORACOMCODE
	

	BASE_YEAR = BoraGetValue(BoraInit, "BASE_YEAR")
	

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF
	

	IF BASE_YEAR = "" THEN
			BASE_YEAR = REQUEST("BASE_YEAR")
	END IF
	
	IF BASE_YEAR = "" THEN
			BASE_YEAR = "2012"
	END IF
	

	sDef = ""
	sDef = sDef & " EXEC 	P_FD08011_A001					"
	sDef = sDef & " 		@COM_CODE = '"& COM_CODE &"'	"
	sDef = sDef & " 		,@BASE_YEAR = '"& BASE_YEAR &"'	"
	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
	
	IF RS.BOF OR RS.EOF THEN
		RS.CLOSE
		
		sDef = ""
		sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM	"
		sDef = sDef & "			,''					AS BORA_MODE	"
		sDef = sDef & "			,1					AS BORA_SER		"
		sDef = sDef & "			,'"& COM_CODE &"' AS COM_CODE		"
		sDef = sDef & "			,ASP_COMMON.DBO.F_COMNAME('" & COM_CODE & "') AS COM_NAME "
		sDef = sDef & "			,'"& BASE_YEAR &"' AS BASE_YEAR "
		
		Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
		
	END IF

%>
<BODY BGCOLOR="#F6F5EF" onload="initializeScreen();">
<DIV STYLE="DISPLAY:NONE" id="S1">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>

<%=BoraGetTag(Rs,"EXPECTED_DATE",1)%>
<%=BoraGetTag(Rs,"PROCESSING_DATE",1)%>

<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"COM_NAME",1)%>

<!--담당자 안내문 배포-->
<%=BoraGetTag(Rs,"CP_SIGN_DIST_DATE2",1)%>
<!--임직원 안내문 배포-->
<%=BoraGetTag(Rs,"EMPL_SIGN_DIST_DATE2",1)%>
<!--인사자료 접수-->
<%=BoraGetTag(Rs,"INSADATA_RECEIPT_DATE2",1)%>
<!--인사자료 업로드-->
<%=BoraGetTag(Rs,"INSADATA_UPLOAD_DATE1",1)%>
<%=BoraGetTag(Rs,"INSADATA_UPLOAD_DATE2",1)%>
<!--급여자료 접수-->
<%=BoraGetTag(Rs,"PAYDATA_UPLOAD_DATE1",1)%>
<%=BoraGetTag(Rs,"PAYDATA_RECEIPT_DATE2",1)%>
<!--급여자료 업로드-->
<%=BoraGetTag(Rs,"PAYDATA_UPLOAD_DATE2",1)%>
<!--신고서 및 증빙서류 접수-->
<%=BoraGetTag(Rs,"RECEIPT_DATE2",1)%>
<!--서류검토완료-->
<%=BoraGetTag(Rs,"CHECK_TERM",1)%>
<!--정정내역 및 결과내역 오픈-->
<%=BoraGetTag(Rs,"RESULT_OPEN",1)%>
<!--최종마감-->
<%=BoraGetTag(Rs,"LAST_FINAL_DATE2",1)%>
<!--결과자료 통보-->
<%=BoraGetTag(Rs,"DATA_TRANSFER_DATE2",1)%>
<!--고객사요청LAYOUT통보-->
<%=BoraGetTag(Rs,"CUST_LAYOUT_DATE1",1)%>
<%=BoraGetTag(Rs,"CUST_LAYOUT_DATE2",1)%>

</div>
<TABLE WIDTH="698" BORDER="0" CELLPADDING="0" CELLSPACING="0">
	<TR>
    	<TD HEIGHT=30><FONT COLOR="#000000">☞ 현재위치: 연말정산>SetUp확인서><B>연말정산 일정</B></FONT></TD>
    </TR>
</TABLE>

<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0">
	<TR>
		<TD>
        <IMG SRC=../IMAGE/TAB_IMG_LEFT.GIF BORDER=0 ALIGN=ABSMIDDLE WIDTH="6" HEIGHT="35"></TD>
		<TD BACKGROUND=../IMAGE/TAB_IMG_CENTER.GIF HEIGHT=35>
			<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0">
				<TR>
					<% If LEFT(Ucase(Session("User_Id")),7) <> "PAYCALL" Then %><TD><A HREF="FD08011.ASP"><IMG SRC=../IMAGE/TAB0811_01_01.GIF BORDER=0 ALIGN=MIDDLE></A></TD><% End If %>
					<TD>&nbsp;<A HREF="FD08012.ASP"><IMG SRC=../IMAGE/TAB0811_02_01.GIF BORDER=0 ALIGN=MIDDLE></A></TD>
					<TD>&nbsp;<A HREF="FD08013.ASP"><IMG SRC=../IMAGE/TAB0811_03_02.GIF BORDER=0 ALIGN=MIDDLE></A></TD>
				</TR>
			</TABLE>
		</TD>
		<TD>
        <IMG SRC=../IMAGE/TAB_IMG_RIGHT.GIF BORDER=0 ALIGN=ABSMIDDLE WIDTH="6" HEIGHT="35"></TD>
	</TR>
</TABLE><BR>

<TABLE BORDER="0" CELLSPACING="0" CELLPADDING="0" BGCOLOR="E1E1D1">
	<TR>
		<TD ALIGN=LEFT><IMG SRC=../IMAGE/SEARCH_LEFT.GIF BORDER=0 WIDTH="14" HEIGHT="28"></TD>
		<TD><IMG SRC=../IMAGE/SEARCH_ICON.GIF BORDER=0 WIDTH="8" HEIGHT="9"> 귀속년도&nbsp;&nbsp;</TD>
		<TD><%=BoraGetTag(Rs, "BASE_YEAR",1)%>&nbsp;&nbsp;</TD>
		<TD><INPUT TYPE="BUTTON" HIDEFOCUS="TRUE" TABINDEX=9999 VALUE="조회" ID=SEARCH_BTN	CLASS="SEARCH_BTN" NAME=SEARCH_BTN ACCESSKEY="Q" ONCLICK="javascript:SearchData();"></TD>
		<TD ALIGN=RIGHT><IMG SRC=../IMAGE/SEARCH_RIGHT.GIF BORDER=0 WIDTH="14" HEIGHT="28"></TD>
	</TR>
</TABLE>


<DIV class="MASTER_DIV" align='LEFT' id="S1">

<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:330" border="1">

	<TR>
		<TD BGCOLOR="#E3E2DC" ALIGN="CENTER" STYLE="WIDTH:180;HEIGHT:30"><b>항목</b></TD>
		<TD BGCOLOR="#E3E2DC" ALIGN="CENTER" STYLE="WIDTH:150;HEIGHT:30"><b>일정</b></TD>
	</TR>
	
	<!--담당자 안내문 배포-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("CP_SIGN_DIST_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"CP_SIGN_DIST_DATE1",1)%></TD>
	</TR>

	<!--임직원 안내문 배포-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("EMPL_SIGN_DIST_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"EMPL_SIGN_DIST_DATE1",1)%></TD>
	</TR>

	<!--인사자료 접수-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("INSADATA_RECEIPT_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"INSADATA_RECEIPT_DATE1",1)%></TD>
	</TR>

	<!--급여자료 접수-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("PAYDATA_RECEIPT_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"PAYDATA_RECEIPT_DATE1",1)%></TD>
	</TR>
	
	<!--신고서 입력화면 오픈-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("YEAR_IPAYVIEW_OPEN_DATE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"YEAR_IPAYVIEW_OPEN_DATE",1)%></TD>
	</TR>

	<!--신고서입력 마감-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("SUBMIT_TERM",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"SUBMIT_TERM",1)%></TD>
	</TR>

	<!--신고서 및 증빙서류 접수-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("RECEIPT_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"RECEIPT_DATE1",1)%></TD>
	</TR>

	<!--서류검토완료-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("CHECK_TERM_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"CHECK_TERM_DATE1",1)%></TD>
	</TR>

	<!--정정내역 및 결과내역 오픈-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("RESULT_OPEN_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"RESULT_OPEN_DATE1",1)%></TD>
	</TR>
	
	<!--추가서류반영-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("AP_RECV_DATE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"AP_RECV_DATE",1)%></TD>
	</TR>

	<!--최종마감-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("LAST_FINAL_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"LAST_FINAL_DATE1",1)%></TD>
	</TR>

	<!--결과자료 통보-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("DATA_TRANSFER_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"DATA_TRANSFER_DATE1",1)%></TD>
	</TR>

	<!--정산내역 지급-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("PAY_DATE1",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetTag(Rs,"PAY_DATE1",1)%></TD>
	</TR>

</TABLE>
</DIV>

<form name="form" Method="post">
   <input type = "hidden" name = "Com_Code">
</form>

<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
