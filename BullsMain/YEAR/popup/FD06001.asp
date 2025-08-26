<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->



<html>
<head>
<title>기부금등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<link rel="stylesheet" type="text/css" href="../CSS/Style.css">
<style>
	.font08 	{font-size:8pt;font-family:굴림,돋움,바탕;}
	.textboxx 	{border:1px solid #646464; text-align:right; font-size:8pt;}

	.subtable	{border-collapse: collapse; border-top: 0px; border-bottom: 0px; border-left: 0px; border-right: 0px;}

	.subtd_t	{border-top:0px;}
	.subtd_b	{border-bottom:0px;}
	.subtd_r	{border-right:0px;}
	.subtd_l	{border-left:0px;}
	
	.subtd_lt	{border-left:0px;border-top:0px;}
	.subtd_lb	{border-left:0px;border-bottom:0px;}
	.subtd_ltb	{border-left:0px;border-top:0px;border-bottom:0px;}

	.subtd_rt	{border-right:0px;border-top:0px;}
	.subtd_rb	{border-right:0px;border-bottom:0px;}
	.subtd_rtb	{border-right:0px;border-top:0px;border-bottom:0px;}

	.subtd_tb	{border-top:0px;border-bottom:0px;}

	
</style>
<script language="javascript" src="/Script/sysPubScript.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">
function afterinitializeScreen(){
	allowLowerCase = true;
}

function REMOVEHYPEN(el){
	var mod = getValue("S2_BORA_MODE");
	if(mod=="SEL" || mod=="UPD"){
		return;
	}
	var strNo = el.value;
	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}
	
	el.value = strNo;
	el.select();
}


// 사업자등록번호 체크
function Regi_Check(Regi_Num) {

	while(Regi_Num.indexOf("-")!=-1){
		Regi_Num= Regi_Num.replace("-","");
	}
	
	var cdV = Regi_Num.replace("-","");
	var cdV = cdV.replace("-","");
	var calStr1 = "13713713", biVal = 0, tmpCal;
	var calLast = cdV.substring(9,10);

	for (i=0; i < 8; i++) {
		biVal = biVal + (parseFloat(cdV.substring(i,i+1)) * parseFloat(calStr1.substring(i,i+1))) % 10;
	}

	tmpCal = parseFloat(cdV.substring(8,9)) * 5 + "0";
	chkVal = parseFloat(tmpCal.substring(0,1)) + parseFloat(tmpCal.substring(1,2));

	chkDigit = (10 - (biVal + chkVal) % 10) % 10;

	if (calLast != chkDigit) {
		return false;
	} else {
		return true;
	}
	
	return;
}


function fnChkKnd(strNo){
	var knd = 0;

	while(strNo.indexOf("-")!=-1){
		strNo= strNo.replace("-","");
	}
	
	if(getValue("S2_DONATION_TYPE")=="A020" && getValue("S2_DONATION_REGI_NO")=="*"){
			knd = 3;
	} else {
		if(strNo.length==13){
			if(Jumin_Check(strNo)){
				knd = 1;
			}
		}else if(strNo.length==10){
			if(Regi_Check(strNo)){
				knd = 2;
			}
		}
	}	
	return knd;	
}

function ADDHYPEN(el){
	var mod = getValue("S2_BORA_MODE");
	if(mod=="SEL" || mod=="UPD"){
		return;
	}
	var knd;
	var strNo = el.value;
	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}
	if(strNo.length==0){
		return;
	}
	var knd = fnChkKnd(strNo);

	if(knd==0){
		alert("사업자(주민)번호가 잘못되었습니다.");
		el.focus();
		el.select();
	}else if(knd==1){//주민번호
		strNo = strNo.substring(0,6) + "-" + strNo.substring(6,13);
	}else if(knd==2){//사업자번호
		strNo = strNo.substring(0,3) + "-" + strNo.substring(3,5) + "-" + strNo.substring(5,10);
	}else if(knd==3){
		return;
	}
	el.value = strNo;
}
function AUTOHYPEN(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 6) {
			el.value = el.value + "-";
		}
	}
	return;
}


// 정치자금
function DONATIONDEFAULT() {

		var ele = event.srcElement;
		
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);

		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

		var DONATIONTYPE = getValue("S2_DONATION_TYPE");

		if(DONATIONTYPE=="A020"){
			setFieldValue("S2_DONATION_REGI_NO", RowCnt, "*");
			setFieldValue("S2_DONATION_NAME", RowCnt, "*");		
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = "true";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").readOnly = "true";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").style.background = "#C0C0C0";
			
		} else {
			setFieldValue("S2_DONATION_REGI_NO", RowCnt, "");
			setFieldValue("S2_DONATION_NAME", RowCnt, "");		

			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#FFFFFF";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").style.background = "#FFFFFF";
		}


}

//function beforeSendData(){

//	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
//	for(var i=1;i<=rcnt;i++){
//		var conf = getFieldValue("S2_BORA_CONFIRM",i);
//		var mode = getFieldValue("S2_BORA_MODE",i);
//		if(conf=="Y"){
//			var rno = getFieldValue("S2_DONATION_REGI_NO",i);
//		}
//	}
//	return true;
//}
/******* 자료사전 *******/
function dataViewerSet(fieldName)
{
		/**** 사원번호자료사전 *****/
		if(fieldName == "S1_SEARCH_EMP_NO"){

			var BoraData = new DataDictionary("D_TB1001_9");
			
			BoraData.addMapping("S1_SEARCH_EMP_NO", "EMP_NO");
			BoraData.addMapping("S1_SEARCH_K_NAME", "K_NAME");

			BoraData.addCurrentField("A.EMP_NO");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("600");
			BoraData.addSheetHeight("700");
			return BoraData;
		}
		
		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_EMP_NO"){
			var BoraData = new DataDictionary("D_TB1001_9");

			BoraData.addMapping("S2_EMP_NO", "EMP_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");

			BoraData.addCurrentField("A.EMP_NO");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("600");
			BoraData.addSheetHeight("700");
			return BoraData;
		}		
}
</script>

<script language="javascript">
function Data_Upload(){
	ur = "http://<%=Request.ServerVariables("HTTP_HOST")%>/Fd11/Upload_TB6014_Data.asp"
	open(ur,"d","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=no,resizable=no,width=580,height=300");
}
</script>

<%	
	DIM COM_CODE	,BASE_YEAR		,EMP_NO		,SEARCH_EMP_NO

	Dim Year_005, Year_009

Year_005		= Request("Year_005")
Year_009		= Request("Year_009")

	COM_CODE = BORACOMCODE

	
	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	
	EMP_NO = BoraGetValue(BoraInit, "EMP_NO") 	
	SEARCH_EMP_NO = BoraGetValue(BoraInit, "SEARCH_EMP_NO") 	
	
	IF BASE_YEAR = ""  THEN 
		If Month(Now) = "1" or Month(Now) = "2" Then 
			BASE_YEAR= Year(Now) - 1
		Else
			BASE_YEAR= Year(Now) 
		End If
		
	END IF 

	sDef = ""                              
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM "
	sDef = sDef & "			,'SEL'				AS BORA_MODE "
	sDef = sDef & "			,1					AS BORA_SER "
	sDef = sDef & "			,A.COM_CODE			AS COM_CODE "
	sDef = sDef & "			,A.BASE_YEAR		AS BASE_YEAR "
	sDef = sDef & "			,'"& SEARCH_EMP_NO &"'	AS SEARCH_EMP_NO "
	sDef = sDef & "			,DBO.F_KNAME('"& COM_CODE &"','"& SEARCH_EMP_NO &"')	AS SEARCH_K_NAME "
	sDef = sDef & "	FROM	TB6014 A"
	sDef = sDef & "	WHERE	1=1 "
	sDef = sDef & "		AND	COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "		AND	BASE_YEAR = '"& BASE_YEAR &"'"
	
	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
	
	IF (Rs.EOF and Rs.BOF) Then 
	
		Rs.Close
		
		sDef = ""                              
		sDef = sDef & " SELECT	 ''							AS BORA_CONFIRM "
		sDef = sDef & "			,'SEL'						AS BORA_MODE "
		sDef = sDef & "			,1							AS BORA_SER "
		sDef = sDef & "			,'"& COM_CODE &"'			AS COM_CODE "
		sDef = sDef & "			,'"& BASE_YEAR &"'			AS BASE_YEAR "
		sDef = sDef & "			,'"& SEARCH_EMP_NO &"'		AS SEARCH_EMP_NO "
		sDef = sDef & "			,DBO.F_KNAME('"& COM_CODE &"','"& SEARCH_EMP_NO &"')	AS SEARCH_K_NAME "

		Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
	
	End If	

%>

<body BGCOLOR="#FFFFFF" onload="initializeScreen();">
<div id="wrap">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
회사<%=BoraGetTag(Rs,"COM_CODE",1)%>
</div>

<table width="100%" border="0" cellpadding="0" cellspacing="0">
				<tr>
		        	<td height=30> 연말정산 > 전산자료제출 <b>&gt; 기부금 등록</b></td>
		        </tr>
</table>
<br>
<!-- 탭메뉴 시작 -->
<table width="100%" border="0" cellpadding="0" cellspacing="0">
	<tr>
		<td>
<!--#include file="include/tab_menu3.asp"-->
		</td>
	</tr>
</table>
<br>
<!-- 탭메뉴 끝 -->


<!--tab 메뉴 들어가는 부분 -->
<!--<table cellpadding="0" cellspacing="0" border="0">
	<tr>
		<td><a href="E_Submit.asp"><img border="0" src="../images/Label_641_OFF.gif"></a></td>
		<td><a href="Mid_Reg.asp"><img border="0" src="../images/Label_642_OFF.gif"></a></td>
		<td><a href="Mid_Reg_Retire.asp"><img border="0" src="../images/Label_643_OFF.gif"></td>
		<td><a href="Mid_Reg_MRetire.asp"><img border="0" src="../images/Label_644_off.gif" width="110" height="27"></a></td>
		<td><a href="Mid_Reg_Retire_2010_list.asp"><img border="0" src="../images/Label_646_OFF.gif"></a></td>		
		<td><a href="FD06001.asp"><img border="0" src="../images/Label_645_ON.gif"></a></td>
		<td><a href="Mid_Yearcal_Cehck.asp"><img border="0" src="../images/Label_647_OFF.gif"></a></td>				
	</tr>
</table>-->
<!--tab 메뉴 끝-->

<div class="MASTER_DIV" ID="S1" style="padding-top:0px;">
<table CLASS="BORAWRITETABLE" STYLE="WIDTH:100%">
	<tr>
		<td ALIGN="CENTER" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("BASE_YEAR",1)%></td>
		<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"BASE_YEAR",1)%></td>
		<td ALIGN="CENTER" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("SEARCH_EMP_NO",1)%></td>
		<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"SEARCH_EMP_NO",1)%><%=BoraGetTag(Rs,"SEARCH_K_NAME",1)%></td>
		<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:50%;TEXT-ALIGN:RIGHT;">
		<!--<a href="javascript:Data_Upload()"><img src="../images/btn_dataup.gif" border="0"></a>-->
			<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="조회" id="SEARCH_BTN" class="SEARCH_BTN" name="SEARCH_BTN" ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<input type="button" HIDEFOCUS="true" tabindex="9999" value="행추가" id="ADDROW_BTN" class="ADDROW_BTN" name="ADDROW_BTN" ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<input type="button" HIDEFOCUS="true" tabindex="9999" value="초기화" id="RESET_BTN" class="RESET_BTN" name="RESET_BTN" ACCESSKEY="Z" Onclick="javascript:OpNew();">
			<input type="button" HIDEFOCUS="true" tabindex="9999" value="저장" id="SAVE_BTN" class="SAVE_BTN" name="SAVE_BTN" ACCESSKEY="S" Onclick="javascript:SendData();">
			<input type="button" HIDEFOCUS="true" tabindex="9999" value="삭제" id="DEL_BTN" class="DEL_BTN" name="DEL_BTN" ACCESSKEY="D" Onclick="javascript:DeleteData();">
		
		</td>
	</tr>
		<tr>
			<td ALIGN="CENTER" STYLE="WIDTH:10%"></td>
			<td  STYLE="WIDTH:10%"></td>
			<td ALIGN="CENTER"STYLE="WIDTH:10%"></td>
			<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"></td>
			<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:50%;TEXT-ALIGN:RIGHT;"><input type="button" HIDEFOCUS="true" TABINDEX="9999" value="데이터 업로드" class="SAVE_BTN" Onclick="javascript:Data_Upload();">
			</td>
		</tr>

</table>
</div>
<div align="center" ID="S2">
	<%	
		sDef = ""
		sDef = sDef & " SELECT	 A.EMP_NO	 "
		sDef = sDef & "			,DBO.F_KNAME(A.COM_CODE,A.EMP_NO) AS K_NAME"
		sDef = sDef & "			,A.DONATION_REGI_NO "
		sDef = sDef & "			,A.DONATION_NAME "
		sDef = sDef & "			,A.DONATION_TYPE  "
		sDef = sDef & "			,A.DONATION_AMT  "
		sDef = sDef & " FROM	TB6014 A	"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND	A.BASE_YEAR = '"& BASE_YEAR &"'"
		
		IF SEARCH_EMP_NO <> "" THEN 
			sDef = sDef & "		AND	A.EMP_NO = '"& SEARCH_EMP_NO &"'"
		END IF
		
		
		


		call BoraDetailSheetGen	(sDef, BoraInit, 20, 2)    

	%>
</div>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</div>
</body>
</html>


