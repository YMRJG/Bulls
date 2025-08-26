<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>서류검토기준서</title>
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


<!--장애인공제-->
<%=BoraGetTag(Rs,"DISABLED_PERSON",1)%>
<%=BoraGetTag(Rs,"DISABLED_PERSON_ETC",1)%>
<!--주택자금공제-->
<%=BoraGetTag(Rs,"HOUSE_PAY",1)%>
<%=BoraGetTag(Rs,"HOUSE_PAY_ETC",1)%>
<!--서류검토시 특이사항-->

<% IF (UCase(Session("USER_GUBUN")) <> "A001" AND LEFT(Ucase(Session("User_Id")),7) <> "PAYCALL") THEN %>
<%=BoraGetTag(Rs,"REVIEW_NOTE",1)%>
<%=BoraGetTag(Rs,"CALLCENTER_NOTE",1)%>
<% END IF %>

<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"COM_NAME",1)%>
</div>

<TABLE WIDTH="698" BORDER="0" CELLPADDING="0" CELLSPACING="0">
	<TR>
    	<TD HEIGHT=30><FONT COLOR="#000000">☞ 현재위치: 연말정산>SetUp확인서><B>서류검토기준서</B></FONT></TD>
    </TR>
</TABLE>

<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0">
	<TR>
		<TD>
        <IMG SRC=../IMAGE/TAB_IMG_LEFT.GIF BORDER=0 ALIGN=ABSMIDDLE WIDTH="6" HEIGHT="35"></TD>
		<TD BACKGROUND=../IMAGE/TAB_IMG_CENTER.GIF HEIGHT=35>
			<TABLE BORDER="0" CELLPADDING="0" CELLSPACING="0">
				<TR>
					<% If LEFT(Ucase(Session("User_Id")),7) <> "PAYCALL" AND LEFT(Ucase(Session("User_Id")),7) <> "PAYTEMP" Then %><TD><A HREF="FD08011.ASP"><IMG SRC=../IMAGE/TAB0811_01_01.GIF BORDER=0 ALIGN=MIDDLE></A></TD><% End If %>
					<TD>&nbsp;<A HREF="FD08012.ASP"><IMG SRC=../IMAGE/TAB0811_02_02.GIF BORDER=0 ALIGN=MIDDLE></A></TD>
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
	<!--세대주-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180" rowspan="3"><%=BoraGetLabel("HOUSEHOLDER_ETC",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("HOUSEHOLDER",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"HOUSEHOLDER",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"HOUSEHOLDER_ETC",1)%></TD>
	</TR>
	
	<!--부녀자-->
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("WOMEN",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"WOMEN",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"WOMEN_ETC",1)%></TD>
	</TR>
	
	<!--주택자금 공제요건-->
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("HOUSEDEDU",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"HOUSEDEDU",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"HOUSEDEDU_ETC",1)%></TD>
	</TR>
</TABLE>

<TABLE STYLE="WIDTH:760" border="0">
	<TR>
		<TD><u>1) 세대주 : 입력(체크) 인정인 경우</u></TD>
	</TR> 
	<TR>
		<TD>&nbsp;&nbsp;☞ 주민등록표등본을 제출해야 하나, 소득공제 신고서 입력시 세대주여부에 "Y" 체크 한 경우 입력내용으로 인정</TD>
	</TR> 
	<TR>
		<TD><u>2) 부녀자 : 입력(체크) 인정인 경우</u></TD>
	</TR> 
	<TR>
		<TD>&nbsp;&nbsp;☞ 주민등록표등본 또는 가족관계증명서 등을 제출해야 하나, 소득공제 신고서 입력시 결혼여부에 "Y" 체크 한 경우 입력내용으로 인정</TD>
	</TR>
	<TR>
		<TD><u>3) 주택자금 공제요건 : 입력(체크) 인정인 경우</u></TD>
	</TR> 
	<TR>
		<TD>&nbsp;&nbsp;☞ 주민등록표등본, 등기부등본, 주택가격확인서를 제출해야 하나, 소득공제 신고서 입력시 문진 입력내용으로 인정</TD>
	</TR> 
</TABLE><BR>
	
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:760" border="1">
	<!--사본인정-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180" rowspan="6"><%=BoraGetLabel("COPY_ACCEPT_ETC",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("COPY_ACCEPT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"COPY_ACCEPT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"COPY_ACCEPT_ETC",1)%></TD>
	</TR>

	<!--법정외서식-->
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("COURT_REST_FORM",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"COURT_REST_FORM",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"COURT_REST_FORM_ETC",1)%></TD>
	</TR>

	<!--인적공제 변동자-->
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("VARIABLE_PERSON",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"VARIABLE_PERSON",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"VARIABLE_PERSON_ETC",1)%></TD>
	</TR>

	<!--미근로기간 금액제외-->
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("EXCTERM_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"EXCTERM_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"EXCTERM_AMT_ETC",1)%></TD>
	</TR>

	<!--당해년도 신규입사자-->
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("EMPLOYED",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"EMPLOYED",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"EMPLOYED_ETC",1)%></TD>
	</TR>

	<!--특이사항-->
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:150"><%=BoraGetLabel("SUBMISSION_NOTE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:430" colspan="2"><%=BoraGetTag(Rs,"SUBMISSION_NOTE",1)%></TD>
	</TR>
</TABLE><BR>
	
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:760" border="1">
	<!--인적공제 및 장애인공제-->
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180" rowspan="2"><%=BoraGetLabel("DEDUCTION_ETC",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetLabel("DEDUCTION",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:140"><%=BoraGetTag(Rs,"DEDUCTION",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:290"><%=BoraGetTag(Rs,"DEDUCTION_ETC",1)%></TD>
	</TR>

	<!--특이사항-->
	<TR>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:150"><%=BoraGetLabel("ADD_CUST_NOTE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:430" colspan="2"><%=BoraGetTag(Rs,"ADD_CUST_NOTE",1)%></TD>
	</TR>
</TABLE><BR>
	
<% IF (UCase(Session("USER_GUBUN")) = "A001" OR LEFT(Ucase(Session("User_Id")),7) = "PAYCALL") THEN %>
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:760" border="1">
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180" rowspan="2"><%=BoraGetLabel("CALLCENTER_NOTE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:430" colspan="2"><%=BoraGetTag(Rs,"CALLCENTER_NOTE",1)%></TD>
	</TR>
</TABLE><BR>

<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:760" border="1">
	<TR>
		<TD CLASS="BORAWRITELABEL"  STYLE="WIDTH:180" rowspan="2"><%=BoraGetLabel("REVIEW_NOTE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:430" colspan="2"><%=BoraGetTag(Rs,"REVIEW_NOTE",1)%></TD>
	</TR>
</TABLE><BR>
<% END IF %>	
</DIV>

<form name="form" Method="post">
   <input type = "hidden" name = "Com_Code">
</form>

<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
