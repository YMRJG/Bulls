<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>종전근무지등록</title>
<link href="/FD15/style.css" rel="stylesheet" type="text/css">
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<%
	Dim MasterPass_YN
%>
<script>
//=======================================등록버튼====================================================
function NewWrite(BASE_YEAR,EMP_NO) {
	location.href="FD14020.asp?BASE_YEAR="+BASE_YEAR+"&EMP_NO="+EMP_NO
}
</script>
<!--2014-07-19 박상준 iPayview 웹표준화 작업 디스플레이 스타일 변경-->
<style>
/*borasheet*/
	#BoraTD0,#BoraTD1,#BoraTD3,#BoraTD4,#BoraTD5,#BoraTD6,#BoraTD12,#BoraTD13  {
		display: none;
	}
/*borasheetdetail*/
	#S2_TROW1_TD_BORA_CONFIRM,#S2_TROW1_TD_BORA_MODE,#S2_TROW1_TD_SER,#S2_TROW1_TD_COM_CODE
	,#S2_TROW1_TD_BASE_YEAR,#S2_TROW1_TD_EMP_NO,#S2_TROW1_TD_OLD_ALL_TF_AMT,#S2_TROW1_TD_OLD_DATA_TYPE {
		display: none;
		
	}
/*boragettag*/
	#BoraGetTag1 {
		display: none;
	}
/*sender*/
	#sender	{
		display: none;
	}
/*meta_info_S1*/
	#meta_info_S1 {
		display: none;
	}

	iframe {
		display: none;
	}

	body {
		height: 1700px;
	}
	
</style>
</head>
<%	
	DIM COM_CODE,	EMP_NO,	BASE_YEAR,	CHECK, Input_Limit_Date

	'20141212 HR1 SERV_TYPE 별 위에 선택 사항 변경을 위해추가
	Dim SERV_TYPE

	'=============================회사코드가져오기===========================	
	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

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
		BASE_YEAR = "2015"
	END IF

	' 아이페이뷰 오픈일자 체크
	DIM Year_Ipayview_Open_Date
	
	sDef = ""
	sDef = sDef & " Select"
	sDef = sDef & " 	 		Case When IsNull(A.Year_Ipayview_Open_Date,'') = '' or Convert(Varchar(10),GetDate(),120) >= IsNull(A.Year_Ipayview_Open_Date,'') Then 'YES'  Else 'NO' End	As Year_Ipayview_Open_Date"
	sDef = sDef & "				,ISNULL(SERV_TYPE,'')	AS	SERV_TYPE		"
	sDef = sDef & " From"
	sDef = sDef & "			ASP_Common.dbo.TB7001 A"
	sDef = sDef & " Where	1=1"
	sDef = sDef & "	And		A.Com_Code = '" & Com_Code & "' "
	
	Set Rs = DbCon.Execute(sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then	
		Year_Ipayview_Open_Date = Rs("Year_Ipayview_Open_Date")		
		SERV_TYPE = Rs("SERV_TYPE")
	Else	
		Year_Ipayview_Open_Date = "NO"	
	End If

	'=============================입력가능여부가져오기=======================	
	CHECK = Request("CHECK")
	
	'================== 타입 가져오기 ======================================
	SDEF = ""
	SDEF = SDEF & " SELECT"
	SDEF = SDEF & " 			 ISNULL(A.YEAR_CALCU_TYPE,'A030')					AS	YearAcc_Type	"
	SDEF = SDEF & " FROM		TB2001 A"
	SDEF = SDEF & " WHERE		1=1"
	SDEF = SDEF & " AND 		A.COM_CODE = '"& COM_CODE &"' "
	SDEF = SDEF & " AND			A.EMP_NO = '"& EMP_NO &"' "
	
	Set TypeRs = Dbcon.Execute(sDef)
	
	If Not TypeRs.BOF or Not TypeRs.EOF Then	
		YearAcc_Type = TypeRs("YearAcc_Type")	
	Else	
		YearAcc_Type = "" 	
	End if 
		
	TypeRs.Close

	Set TypeRs = Nothing
		
	If YearAcc_Type = "A010"  Then	
		YearAcc_Type = "A_Type"	
	ElseIf YearAcc_Type = "A030"  Then 	
		YearAcc_Type = "C_Type"	
	Else 	
		YearAcc_Type = "B_Type"	
	End If 
		
	If YearAcc_Type = "A_Type" or YearAcc_Type = "C_Type" Then
		Img_Type = "Sub_1"
	Else
		Img_Type = "Sub_2"
	End If
	
	'/* 회사 연말정산 진행 타입 */
	SDEF = ""
	SDEF = SDEF & " SELECT"
	SDEF = SDEF & " 			 ISNULL(A.YearAcc_Type,'A030')	AS	ComYearAcc_Type"
	SDEF = SDEF & " FROM		ASP_COMMON.dbo.TB7001 A"
	SDEF = SDEF & " WHERE		1=1"
	SDEF = SDEF & " AND 		A.COM_CODE = '"& COM_CODE &"' "
	
	Set ComTypeRs = Dbcon.Execute(sDef)
	
	If Not ComTypeRs.BOF or Not ComTypeRs.EOF Then
		ComYearAcc_Type = ComTypeRs("ComYearAcc_Type")
	Else
		ComYearAcc_Type = "" 
	End if 
		
	ComTypeRs.Close
	Set ComTypeRs = Nothing
	
	'================================================================================
	' 서류마감기한에는 종전 근무지 등록할 수 없도록
	'================================================================================
	Dim Submit_Term

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			IsNull(A.Submit_Term,'') 				as Submit_Term "	'서류제출기한
	sDef = sDef & " From "
	sDef = sDef & "			ASP_Common.dbo.TB7001 A"
	sDef = sDef & "			Left Outer Join Common.dbo.TB7101 C On A.Com_Code = C.Com_Code And Main_Yn = 'Y'"
	sDef = sDef & "			Left Outer Join Common.dbo.TB7100 B On C.Admin_ID = B.Admin_ID"
	sDef = sDef & " Where "
	sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"

	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		Submit_Term = Rs("Submit_Term")
	Else
		Submit_Term = ""	
	End If
	
	Rs.Close
	
	sDef = ""
	sDef = sDef & " SELECT 	IsNull(Input_Limit_Date,'')			as	Input_Limit_Date	"
	sDef = sDef & " FROM 	TB6033"
	sDef = sDef & " WHERE 	1=1"
	sDef = sDef & "	AND		COM_CODE = '" & Com_Code & "' "
	sDef = sDef & "	AND 	BASE_YEAR = '" & Base_Year & "' "
	sDef = sDef & "	AND 	EMP_NO = '" & Emp_No & "' "

	Set Rs = Dbcon.Execute (sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		Input_Limit_Date = Rs("Input_Limit_Date")
	End If

	Rs.Close

'	If Input_Limit_Date <> "" Then
	If isDate(Input_Limit_Date) = true Then
		Submit_Term = Input_Limit_Date
	Else
		Submit_Term = Submit_Term
	End If
	
	'=============================데이타가져오기(1번시트)====================	
	sDef = ""                              
	sDef = sDef & "SELECT	"
	sDef = sDef & "	''					AS 'BORA_CONFIRM' "
	sDef = sDef & "	,'SEL'			AS 'BORA_MODE' "
	sDef = sDef & "	,1					AS 'BORA_SER' "
	sDef = sDef & "	,'"& BASE_YEAR &"'	AS 'BASE_YEAR'		"
	sDef = sDef & "	,'"& COM_CODE &"'	AS 'COM_CODE'		"
	sDef = sDef & "	,'"& CHECK &"'			AS 'CHECK'			"
	sDef = sDef & "	,'"& EMP_NO &"'		AS 'EMP_NO'			"	
	sDef = sDef & "	,DBO.F_GETKNAME('"& COM_CODE &"','"& EMP_NO &"') AS 'K_NAME'"	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
%>
<body>
<div id="wrap01">
<div ID="BoraGetTag1" style="display:NONE;">
	<%= BoraGetTag(Rs, "BORA_CONFIRM",1) %>
	<%= BoraGetTag(Rs, "BORA_MODE",1) %>
	<%= BoraGetTag(Rs, "BORA_SER",1) %>	
	<%= BoraGetTag(Rs, "COM_CODE",1) %>	
	<%= BoraGetTag(Rs, "BASE_YEAR",1) %>
</div>
<form name="sform" method="post">
<table width="100%" border=0 cellpadding="0" cellspacing="0" height="79" style="border-collapse: collapse" bordercolor="#111111">
	<tr>
		<td bgcolor ="#FFFFFF" valign="middle" width="100%" height="59" align="right" style="padding-right:10px;">
			<table border="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" cellpadding="0" id="AutoNumber5" height="31" width=100%>

				<tr>
					<td height="19"><%' If (YearAcc_Type = "A_Type" or  YearAcc_Type = "C_Type") and (ComYearAcc_Type = "A_Type" or  ComYearAcc_Type = "C_Type") Then %><a href="/FD11/FD11_YearBasicDataF.asp">기초자료등록</a><%' End If %></td>
					<td height="19"><%' If (YearAcc_Type = "A_Type" or  YearAcc_Type = "C_Type") and (ComYearAcc_Type = "A_Type" or  ComYearAcc_Type = "C_Type") Then %><a href="/FD11/FD14019.asp?BASE_YEAR=<%=BASE_YEAR%>&EMP_NO=<%=EMP_NO%>">종전근무지</a><%' End If %></td>
					<td height="19"><a href="/FD11/FD11_YearAddDocument.asp">추가서류접수</a></td>
					<td height="19"><a href="/FD11/FD11_YearBasicNote.asp">정정내역</a></td>
					<td height="19"><a href="/FD11/FD11_YearBasicDataFB.asp">최종기초자료</a></td>
					<td height="19"><a href="/FD11/FD11_Year_content.asp">연말정산결과</a></td>
				</tr>
			</table>
		</td>
	</tr>
</table>
</form>

<%
	' 세류제출 기한이 비어 있으면 현재 연말정산 기간이 아닙니다 라는 이미지를 보여준다.
	If Year_Ipayview_Open_Date  = "NO" Then
%>
<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#DEDEDE" width="100%" id="AutoNumber1" height="352">
	<tr>
		<td height="450" align="center" width="100%"><img src="../images/img_Error6.gif"></td>
	</tr>
</table>
<%
		Response.End
	End If
%>
<br>
<table align=left width="100%">
	<TR>
		<TD align="left" colspan="8">	<font color="#FF0000">※상세내용을 확인하시려면 해당내역을 더블클릭 하여주십시오!</font><br></td>
	</TR>
</table>
<br><br>
<table width="100%" align=left>
	<tr>
		<td>
			<div align="left" ID="S1" class="BORABUTTONTABLE">
			<table CLASS="BORAWRITETABLE">
				<tr> 
					<td CLASS="BORAWRITELABEL" width="80"><%= BoraGetLabel("EMP_NO",1) %></td>
					<td CLASS="BORAWRITEDETAIL" width="132"><%= BoraGetTag(Rs, "EMP_NO",1) %></td>
					<td CLASS="BORAWRITELABEL" width="80"><%= BoraGetLabel("K_NAME",1) %></td>
					<td CLASS="BORAWRITEDETAIL" width="132"><%= BoraGetTag(Rs, "K_NAME",1) %></td>
					<td CLASS="BORABUTTONTABLE" width="104">

					<% If (Left(Now(),10) <= Submit_Term and Submit_Term <> "") Then %>
						<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="등록" id=SAVE_BTN	class="SAVE_BTN"	name=SAVE_BTN	ACCESSKEY="S"	Onclick="javascript:NewWrite('<%=BASE_YEAR%>','<%=EMP_NO%>');">
						<!--<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="닫기" id=CLOSE_BTN	class="CLOSE_BTN"	name=CLOSE_BTN	ACCESSKEY="C"	Onclick='javascript:self.close();' > -->
					<% End If %>
					</td>
				</tr>	
			</table>
			</div>
		</td>
	</tr>
	<tr>
		<td width="100%">
			<div align='left' ID="S2" style="width:100%;">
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
				sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','172',A.OLD_DATA_TYPE) AS OLD_DATA_TYPE"
				sDef = sDef & " 	,(ISNULL(A.OLD_TAX_FREE,0)"
				sDef = sDef & " 		+ISNULL(A.OLD_WRK_TF_AMT,0)"
				sDef = sDef & " 		+ISNULL(A.OLD_FRGN_TF_AMT,0)"
				sDef = sDef & " 		+ISNULL(A.OLD_RD_TF_AMT,0)"
				sDef = sDef & " 		+ISNULL(A.OLD_UPBRING_TF_AMT,0)"
				sDef = sDef & " 		+ISNULL(A.OLD_SCHOOL_TF_AMT,0)"
				sDef = sDef & " 		+ISNULL(A.OLD_FRGN_WRK_TF_AMT,0)) AS OLD_ALL_TF_AMT"
				sDef = sDef & " FROM"
				sDef = sDef & " 	TB6037 A"
				sDef = sDef & " WHERE"
				sDef = sDef & " 	1 = 1"
				sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'	"
				sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'		"
				sDef = sDef & " 		AND A.BASE_YEAR = '"& BASE_YEAR &"'	"
				
	'			call BoraLISTSheet(sDef, BoraInit, 10, 2)
				call BoraListSheetLine(sDef, BoraInit, 10, 2)
			%>
			</div>	
		</td>
	</tr>
</table>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</div>
</body>
</html>
