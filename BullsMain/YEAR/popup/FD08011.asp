<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>SETUP확인서</title>
<link href="basic_ASP.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<%
If LEFT(Ucase(Session("User_Id")),7) = "PAYCALL" OR LEFT(Ucase(Session("User_Id")),7) = "PAYTEMP" Then
	Response.Redirect "FD08012.asp"
End If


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

<%=BoraGetTag(Rs,"DEDU_TEXT",1)%>
<%=BoraGetTag(Rs,"TAX_TEXT",1)%>

<!--원천징수부 출력여부-->
<%=BoraGetTag(Rs,"WITHHOLD_PRINT_TYPE",1)%>
<!--추가서류접수방법-->
<%=BoraGetTag(Rs,"ADD_DOCUMENT_TYPE",1)%>
<!--단일세율적용 외국인-->
<%=BoraGetTag(Rs,"TAXRATE_FOREIGN",1)%>
<!--비닐홀더작업-->
<%=BoraGetTag(Rs,"VINYLHOLDER_WORK_TYPE",1)%>
<!--중소기업 여부-->
<%=BoraGetTag(Rs,"SMALLBUSINESSES_YN",1)%>
<!--고객사 특이사항-->
<%=BoraGetTag(Rs,"CUST_NOTE",1)%>

<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"COM_NAME",1)%>
</div>

<TABLE WIDTH="698" BORDER="0" CELLPADDING="0" CELLSPACING="0">
	<TR>
    	<TD HEIGHT=30><FONT COLOR="#000000">☞ 현재위치: 연말정산>SetUp확인서><B>SetUp확인서</B></FONT></TD>
    </TR>
</TABLE>

<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0">
	<TR>
		<TD>
        <IMG SRC=../IMAGE/TAB_IMG_LEFT.GIF BORDER=0 ALIGN=ABSMIDDLE WIDTH="6" HEIGHT="35"></TD>
		<TD BACKGROUND=../IMAGE/TAB_IMG_CENTER.GIF HEIGHT=35>
			<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0">
				<TR>
					<TD><A HREF="FD08011.ASP"><IMG SRC=../IMAGE/TAB0811_01_02.GIF BORDER=0 ALIGN=MIDDLE></A></TD>
					<TD>&nbsp;<A HREF="FD08012.ASP"><IMG SRC=../IMAGE/TAB0811_02_01.GIF BORDER=0 ALIGN=MIDDLE></A></TD>
					<TD>&nbsp;<A HREF="FD08013.ASP"><IMG SRC=../IMAGE/TAB0811_03_01.GIF BORDER=0 ALIGN=MIDDLE></A></TD>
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

<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:760" border="1">
	<TR>
		<!--중소기업 여부-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"></TD>
		<!--[신규]이월기부금내역 접수방식-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:300"><%=BoraGetLabel("DONATION_TYPE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"DONATION_TYPE",1)%></TD>
	</TR>

	<TR>
		<!--전산매체작성-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("COMPU_WRITE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"COMPU_WRITE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:440" colspan="2"><%=BoraGetTag(Rs,"COMPU_WRITE_ETC",1)%></TD>
	</TR>
	
	<TR>
		<!--지방소득세신고서-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("TAX",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"TAX",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:440" colspan="2"><%=BoraGetTag(Rs,"TAX_ETC",1)%></TD>
	</TR>
</TABLE><BR>

<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:760" border="1">

	<TR>
		<!--신고서 작성방식-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("NOTI_METHOD",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"NOTI_METHOD",1)%></TD>
		<!--개인정보 활용동의서 사용여부-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:300" colspan="2"><%=BoraGetLabel("PERSONALINFO_YN",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"PERSONALINFO_YN",1)%></TD>
	</TR>
	
	<TR>
		<!--신고서 일련번호-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:180"><%=BoraGetLabel("DECLARATION_NUM_TYPE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"DECLARATION_NUM_TYPE",1)%></TD>
		<!--로그인 ID/PW-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:160"><%=BoraGetLabel("LOGIN_ID",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"LOGIN_ID",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"LOGIN_PW",1)%></TD>
	</TR>
	
	<TR>
		<!--원천징수영수증 출력방법-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:180"><%=BoraGetLabel("WITHHOLDTAX_PRINT_TYPE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"WITHHOLDTAX_PRINT_TYPE",1)%></TD>
		<!--연말정산결과 고객사양식 통보여부-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:300" colspan="2"><%=BoraGetLabel("CUST_NOTICE_FORM_TYPE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"CUST_NOTICE_FORM_TYPE",1)%></TD>
	</TR>
	
	<TR>
		<!--중도연말정산 전산매체-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:180"><%=BoraGetLabel("MID_CALCU_TYPE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"MID_CALCU_TYPE",1)%></TD>
		<!--퇴직소득 전산매체-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:300" colspan="2"><%=BoraGetLabel("RETIRE_CALCU_TYPE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"RETIRE_CALCU_TYPE",1)%></TD>
	</TR>
	
</TABLE><BR>

<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:760" border="1">

	<TR>
		<!--급여외 소득-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180"><%=BoraGetLabel("PAY_REST_INCOME",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:580" colspan="4"><%=BoraGetTag(Rs,"PAY_REST_INCOME",1)%></TD>
	</TR>

	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180" rowspan="2"><%=BoraGetLabel("DEDU_TEXT",1)%></TD>
		<!--일괄 공제 내역-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:140"><%=BoraGetLabel("DEDU_HISTORY",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:440" colspan="3"><%=BoraGetTag(Rs,"DEDU_HISTORY",1)%></TD>
	</TR>

	<TR>
		<!--공제 배제 내역-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:140"><%=BoraGetLabel("COM_DEDU_EXCLUSION",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:440" colspan="3"><%=BoraGetTag(Rs,"COM_DEDU_EXCLUSION",1)%></TD>
	</TR>

	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180" rowspan="2"><%=BoraGetLabel("TAX_TEXT",1)%></TD>
		<!--외국인 단일세율-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:140"><%=BoraGetLabel("FRGN_SINGLERATE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"FRGN_SINGLERATE",1)%></TD>
		<!--외국인기술자 세액감면-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:160"><%=BoraGetLabel("FRGN_TAXLAW",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"FRGN_TAXLAW",1)%></TD>
	</TR>

	<TR>
		<!--외국납부 세액공제-->
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:140"><%=BoraGetLabel("FRGN_TAXDEDU",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"FRGN_TAXDEDU",1)%></TD>
		<!--중소기업 청년 세액감면-->
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:160"><%=BoraGetLabel("YOUNGMAN_TAXLAW",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"YOUNGMAN_TAXLAW",1)%></TD>
	</TR>
</TABLE>
</DIV>

<form name="form" Method="post">
   <input type = "hidden" name = "Com_Code">
</form>

<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
