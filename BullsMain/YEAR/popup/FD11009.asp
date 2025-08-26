<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->

<html>
<head>
<title>부양가족등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">

function beforeSearchData(){
	return true;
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
function chkJumin(){
/*
주민번호 중복체크
*/
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	var Jumin1;
	var Jumin2;

	var MyJumin = getValue("S1_RECOG_CODE");
	for(var i=1;i<=rcnt;i++){
		Jumin1 = getFieldValue("S2_JUMIN_NO",i);

		for(var j=1;j<=rcnt;j++){
			Jumin2 = getFieldValue("S2_JUMIN_NO",j);
			if(i!=j && Jumin1==Jumin2){
				document.getElementById("S2_TROW" + j + "_JUMIN_NO").focus();	
				return false;
			}
				
		}
	}
	return true;	
}
function beforeSendData(){

	if(!chkJumin()){
		alert("주민번호가 중복되었습니다.!!");
		return false;
	}

	if (getValue("S1_BORA_CONFIRM") == "Y" && getValue("S1_BORA_MODE")=="INS"){
		UpdateMaster();
		meUnload();
	} 
	

	var upcnt = 0;
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);


		if(conf=="Y"){
			var jno = getFieldValue("S2_JUMIN_NO",i);

			if(getFieldValue("S2_BORA_MODE",i) == "INS"||getFieldValue("S2_BORA_MODE",i) == "UPD"){
				upcnt = upcnt + 1
			}	

			if(Jumin_Check(jno)){
			}else{
				alert("주민번호가 잘못되었습니다");		
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
				return false;			
			}
		}
	}	
	
	if (upcnt == 0){
		return false;
	}	
	
	return true;
	
}
function afterDeleteData(){
	SearchData();
	meUnload();
	return true;
}
function afterSendData(){
	SearchData();
	meUnload();
	return true;
}

   
//주민번호 체크
function Jumin_Check(Jumin_No){

	while(Jumin_No.indexOf("-")!=-1){
		Jumin_No= Jumin_No.replace("-","");
	}
	if (Jumin_No.charAt(6) >= 5) {
		return true;
	}	
	//주민번호 체크 알고리즘으로 체크하기 
	var val = 0; 
	var jno = Jumin_No;
	for ( var i = 0; i <=11 ; i++){ 
		val = val + ((i%8+2) * parseInt(jno.substring(i,i+1))) 
	} 
	val = 11 - (val % 11) 
	val = val % 10 
	
	if (val != jno.substring(12,13)) { 
		return false; 
	} 
	return true; 
}
// 관계가 본인이 아니면 부녀자 공제 체크 불가 
function CHK_RELATION(){

		var ele = event.srcElement;
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);
		var RELATION = getFieldValue("S2_RELATION",RowCnt);
		var JUMIN_NO = getFieldValue("S2_JUMIN_NO",RowCnt);		

		if(RELATION !="0"){
			setFieldValue("S2_WOMAN", RowCnt, "");		
			document.getElementById("S2_TROW" + RowCnt + "_WOMAN").disabled = true;
		} else if (RELATION =="0"){ 
			document.getElementById("S2_TROW" + RowCnt + "_WOMAN").disabled = false;	
		}
}

// 부녀자 공제 체크시 관계코드가 본인이 아니면 부녀자 공제 필드 초기화 후 입력 못하게..
// 여자가 아니면 
function CHK_WOMAN(){

		var ele = event.srcElement;
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);
		var RELATION = getFieldValue("S2_RELATION",RowCnt);
		var JUMIN_NO = getFieldValue("S2_JUMIN_NO",RowCnt);				
		JUMIN_NO = JUMIN_NO.replace("-","");
		var SPLIT_JUMIN_NO = JUMIN_NO.substring(6,7);

		if ((SPLIT_JUMIN_NO !="2")&&(SPLIT_JUMIN_NO !="4")) {

			alert("부녀자 공제 체크는 여성인 경우에만 가능 합니다.\n주민등록 번호를 확인하세요");
			setFieldValue("S2_WOMAN", RowCnt, "");		
		}

		if(RELATION !="0"){
			alert("부녀자 공제 체크는 본인인 경우에만 가능 합니다.");
			setFieldValue("S2_WOMAN", RowCnt, "");		
			document.getElementById("S2_TROW" + RowCnt + "_WOMAN").disabled = true;
		} 
}

function meUnload(){

		var openerPage = opener.location;
		var openerPageStr = openerPage.toString();
		var openerPageDim = openerPageStr.split("/");
		var openerPageName = openerPageDim[openerPageDim.length-1].split("?");
		
		var ActionUrl = openerPageName[0].toUpperCase();	
		
		
		ActionUrl = ActionUrl + "?Open_Ref=human"
		
		opener.sform.action=ActionUrl;
		opener.sform.submit();
}
</script>

<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,CALCU_YN		,Mid_Calcu_YN,	RECOG_CODE

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

	RECOG_CODE =BoraGetValue(BoraInit,"RECOG_CODE") 	

	If RECOG_CODE = "" Then 
		RECOG_CODE = Request("RECOG_CODE") 	
	End If 

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF

'	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 	
'	IF EMP_NO = "" THEN
'		EMP_NO = REQUEST("EMP_NO")
'	END IF

	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2011"
	END IF	
	
	Mid_Calcu_YN =BoraGetValue(BoraInit, "Mid_Calcu_YN") 	
	IF Mid_Calcu_YN = "" THEN
		Mid_Calcu_YN = Request("Mid_Calcu_YN")
	End If 
	
	Dim K_NAME,JUMIN_NO
	
	K_NAME =BoraGetValue(BoraInit, "SELF_KNAME") 	
	
	IF K_NAME="" then
		K_NAME = Request("K_NAME")
	END IF 
	
	JUMIN_NO = replace(BoraGetValue(BoraInit, "RECOG_CODE"),"-","")
	
	IF JUMIN_NO = "" then
		JUMIN_NO = replace(Request("JUMIN_NO"),"-","")
	END IF

	sDef = ""                              
	sDef = sDef & " SELECT	''										AS BORA_CONFIRM"
	sDef = sDef & "			,''										AS BORA_MODE"
	sDef = sDef & "			,1										AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'						AS COM_CODE"
	sDef = sDef & "			,'"& RECOG_CODE &"'						AS RECOG_CODE "
	sDef = sDef & "			,'"& BASE_YEAR &"'						AS BASE_YEAR"
	sDef = sDef & "			,'본인'									AS SELF_RELATION "
	sDef = sDef & "			,'"& K_NAME &"'							AS SELF_KNAME"
'	sDef = sDef & "			,'"& EMP_NO &"'							AS EMP_NO"	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<BODY BGCOLOR="#FFFFFF" onload="initializeScreen();">
<table align="center"><tr><td>
	<div CLASS="BUTTON_DIV">
	<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right">
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
		</TR>
		<TR>
			<TD align="left">
				<font color="blue">※삭제시에는 삭제할 항목을 체크후 삭제버튼을 클릭하세요.</font><br>
				<font color="blue">※저장시 항목의 맨 앞에 "V" 체크 표기되어야만 저장됩니다. </font><br>
				<font color="red">※국세청 자료와 일반자료의 내역을 비교검토하여 동일내역은 한곳의 내용만 입력(국세청 자료 또는 일반자료 中 택1)</font>								
			</td>
		</TR>					
	</TABLE>
	</div>
</td></tr><tr><td>
<div align="center" ID="S1">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"RECOG_CODE",1)%>

</div>
<br>
<div align="center" ID="S2">
<%	
		sDef = ""
		sDef = sDef & " SELECT	 A.COM_CODE "
		sDef = sDef & " 		,A.BASE_YEAR "
		sDef = sDef & " 		,A.NUM "
		sDef = sDef & " 		,A.RECOG_CODE "
		sDef = sDef & " 		,A.RELATION "
		sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','06',A.RELATION) AS RELATION_NAME "
		sDef = sDef & " 		,A.K_NAME "
		sDef = sDef & " 		,A.JUMIN_NO "
		sDef = sDef & " 		,A.BASIC "
		sDef = sDef & " 		,A.HANDI "
		sDef = sDef & " 		,A.WOMAN "
		sDef = sDef & "			,A.FOREIGNER "
		sDef = sDef & " 		,A.BABY		"
		sDef = sDef & " 		,A.WOMAN		"		
		sDef = sDef & " 		,A.CHILDREN		"				
		sDef = sDef & " 		,ISNULL(A.INSUR_NTS_AMT,0)		AS	INSUR_NTS_AMT		"
		sDef = sDef & " 		,ISNULL(A.INSUR_ETC_AMT,0)		AS	INSUR_ETC_AMT		"
		sDef = sDef & " 		,ISNULL(A.MEDI_NTS_AMT,0)		AS	MEDI_NTS_AMT		"
		sDef = sDef & " 		,ISNULL(A.MEDI_ETC_AMT,0)		AS	MEDI_ETC_AMT		"
		sDef = sDef & " 		,ISNULL(A.EDU_NTS_AMT,0)		AS	EDU_NTS_AMT			"
		sDef = sDef & " 		,ISNULL(A.EDU_ETC_AMT,0)		AS	EDU_ETC_AMT			"
		sDef = sDef & " 		,ISNULL(A.CREDIT_NTS_AMT,0)		AS	CREDIT_NTS_AMT		"
		sDef = sDef & " 		,ISNULL(A.CREDIT_ETC_AMT,0)		AS	CREDIT_ETC_AMT		"
		sDef = sDef & " 		,ISNULL(A.CASH_NTS_AMT,0)		AS	CASH_NTS_AMT		"
		sDef = sDef & " 		,ISNULL(A.CREDIT5_NTS_AMT,0)		AS	CREDIT5_NTS_AMT		"
		sDef = sDef & " 		,ISNULL(A.CREDIT5_ETC_AMT,0)		AS	CREDIT5_ETC_AMT		"
'		sDef = sDef & " 		,ISNULL(A.CASH_ETC_AMT,0)		AS	CASH_ETC_AMT		"
'		sDef = sDef & " 		,ISNULL(A.DONATION_NTS_AMT,0)	AS	DONATION_NTS_AMT	"
		sDef = sDef & " 		,ISNULL(A.DONATION_ETC_AMT,0)	AS	DONATION_ETC_AMT	"
'		sDef = sDef & " 		,ISNULL(A.INSTITUTE_NTS_AMT,0)		AS	INSTITUTE_NTS_AMT		"
		sDef = sDef & " 		,ISNULL(A.INSTITUTE_ETC_AMT,0)		AS	INSTITUTE_ETC_AMT		"
		sDef = sDef & " 		,ISNULL(A.MARKET_NTS_AMT,0)		AS	MARKET_NTS_AMT		"
		'sDef = sDef & " 		,ISNULL(A.MARKET_ETC_AMT,0)		AS	MARKET_ETC_AMT		"
		'2008년 연말정산 추가분 반영 출산입양자 추가 
		'2008-06-23 권철규 / 정원식팀장님 
		sDef = sDef & " 		,ISNULL(A.CHILDBIRTH_YN,'')		AS	CHILDBIRTH_YN		"
		sDef = sDef & " FROM	TB6025 A	"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.RECOG_CODE = '"& RECOG_CODE &"'"
		sDef = sDef & "	ORDER BY "
		sDef = sDef & "			A.RELATION "

		call BoraDetailSheetGen	(sDef, BoraInit, 31, 2)  
%>
</div>
</td></tr></table>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
