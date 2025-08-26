<!--#include file="../../PayCentero/BoraCommon/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->



<!--cardAmt10은 대중교통고나련으로 추가 20131120 유준상-->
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
		BASE_YEAR = "2015"
	END IF	

Dim indi_A010_2013,indi_A020_2013,indi_A030_2013

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6805_2013 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A010') = 'A010'"

	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A010_2013="Y"
	Else
	indi_A010_2013="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6805_2013 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A020') = 'A020'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A020_2013="Y"
	Else
	indi_A020_2013="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6805_2013 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A030') = 'A030'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A030_2013="Y"
	Else
	indi_A030_2013="N"
	End If
	RS.CLOSE
Dim indi_A010,indi_A020,indi_A030

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6805 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A010') = 'A010'"

	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A010="Y"
	Else
	indi_A010="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6805 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A020') = 'A020'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A020="Y"
	Else
	indi_A020="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6805 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A030') = 'A030'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A030="Y"
	Else
	indi_A030="N"
	End If
	RS.CLOSE

%>
<html>
<head>
<title>신용카드등등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript" src="/Boraj/juminCheck.js"></script>
<script language="javascript">
var err_Msg = "";
var Err_Gubun = "";	

/******* 자료사전 *******/
function dataViewerSet(fieldName){
	/**** 사원번호자료사전 *****/
	if(fieldName == "S2_JUMIN_NO"){
		var BoraData = new DataDictionary("D_TB6008_7");
		BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
//			BoraData.addCondition(new Condition("B.REF_KEY1", OPERATION_NOT_EQUALS,"'5'"));
//			*ASP연말정산 대행과 통일을 위해 가족관계 REF_KEY1[5]번 [형,제,자(누이),매,배우자형,배우자제,배우자매] 제외를 RELATION 코드로 대체
					
		BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
		BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
		BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
		BoraData.addMapping("S2_K_NAME", "K_NAME");
		BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
		BoraData.addMapping("S2_RELATION", "RELATION");
		
//			BoraData.addCurrentField("A.JUMIN_NO");
		BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,''),'A010')");
		BoraData.addSecondField("A.K_NAME");

		BoraData.addSheetWidth("400");
		BoraData.addSheetHeight("500");
		return BoraData;
	}
}

function beforeSearchData(){
/*
	if (getValue("S1_FAC_CODE") ==""){
		alert("사업장은 필수입력사항입니다.");
		document.getElementById("S1_FAC_CODE").focus();
		return;
	}

	if(getValue("S1_WORK_YYMM") == ""){
		alert("근무년월은 필수입력사항입니다.");
		document.getElementById("S1_WORK_YYMM").focus();
		return;
	} 
	
	if(getValue("S1_EMP_NO") == ""){
		alert("사원코드는 필수입력사항입니다.");
		document.getElementById("S1_EMP_NO").focus();
		return;
	} 	
*/
	return true;
}

function CHECK_REGI(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;

	if (escape(key) != "%08") {
		if (el.value.length == 3){
			el.value = el.value + "-";
		}else if (el.value.length == 6) {
			el.value = el.value + "-";
		}

	}
	return;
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

function beforeSendData(){
//==========================근로자 본인 전년도 사용분 시작 신용카드
	
	<%if indi_A010_2013="N" then%>
		setFieldValue("S3_BORA_CONFIRM", 1, "Y");
		setFieldValue("S3_BORA_MODE", 1, "INS");
	<%else%>
		setFieldValue("S3_BORA_CONFIRM", 1, "Y");
		setFieldValue("S3_BORA_MODE", 1, "UPD");
	<%end if%>
	<%if indi_A020_2013="N" then%>
		setFieldValue("S4_BORA_CONFIRM", 1, "Y");
		setFieldValue("S4_BORA_MODE", 1, "INS");
	<%else%>
		setFieldValue("S4_BORA_CONFIRM", 1, "Y");
		setFieldValue("S4_BORA_MODE", 1, "UPD");
	<%end if%>
	<%if indi_A030_2013="N" then%>
		setFieldValue("S5_BORA_CONFIRM", 1, "Y");
		setFieldValue("S5_BORA_MODE", 1, "INS");
	<%else%>
		setFieldValue("S5_BORA_CONFIRM", 1, "Y");
		setFieldValue("S5_BORA_MODE", 1, "UPD");
	<%end if%>
	//2014
	<%if indi_A010="N" then%>
		setFieldValue("S6_BORA_CONFIRM", 1, "Y");
		setFieldValue("S6_BORA_MODE", 1, "INS");
	<%else%>
		setFieldValue("S6_BORA_CONFIRM", 1, "Y");
		setFieldValue("S6_BORA_MODE", 1, "UPD");
	<%end if%>
	<%if indi_A020="N" then%>
		setFieldValue("S7_BORA_CONFIRM", 1, "Y");
		setFieldValue("S7_BORA_MODE", 1, "INS");
	<%else%>
		setFieldValue("S7_BORA_CONFIRM", 1, "Y");
		setFieldValue("S7_BORA_MODE", 1, "UPD");
	<%end if%>
	<%if indi_A030="N" then%>
		setFieldValue("S8_BORA_CONFIRM", 1, "Y");
		setFieldValue("S8_BORA_MODE", 1, "INS");
	<%else%>
		setFieldValue("S8_BORA_CONFIRM", 1, "Y");
		setFieldValue("S8_BORA_MODE", 1, "UPD");
	<%end if%>
//=====================================================20151225 추가분 2013년 유준상
//		var conf = getFieldValue("S3_BORA_CONFIRM",i);
//		var mode = getFieldValue("S3_BORA_MODE",i);
		var Pre_Tot_Amt1_2013 = delComma(getFieldValue("S3_Pre_Tot_Amt",01));
		var Pre_Tot_Amt_Etc1_2013 = delComma(getFieldValue("S3_Pre_Tot_Amt_Etc",1));
		var Pre_Market_Tot_Amt1_2013 = delComma(getFieldValue("S3_Pre_Market_Tot_Amt",1));
		var Pre_Market_Tot_Amt_Etc1_2013 = delComma(getFieldValue("S3_Pre_Market_Tot_Amt_Etc",1));
		var Pre_Tmoney_Tot_Amt1_2013 = delComma(getFieldValue("S3_Pre_Tmoney_Tot_Amt",1));
		var Pre_Tmoney_Tot_Amt_Etc1_2013 = delComma(getFieldValue("S3_Pre_Tmoney_Tot_Amt_Etc",1));

		if (Pre_Tot_Amt1_2013 < 0){
			alert("전년도 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Tot_Amt").focus();
			return;		
		}
	
		if (Pre_Tot_Amt_Etc1_2013 < 0){
			alert("전년도 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Market_Tot_Amt1_2013 < 0){
			alert("전년도 전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Market_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Market_Tot_Amt_Etc1_2013 < 0){
			alert("전년도 전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Tmoney_Tot_Amt1_2013 < 0){
			alert("전년도 대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Tmoney_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tmoney_Tot_Amt_Etc1_2013 < 0){
			alert("전년도 대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//		20150110 전진우 전년도 기타제외금액 컨트롤 추가
		if (eval(Pre_Tot_Amt1_2013) < eval(Pre_Tot_Amt_Etc1_2013) ){
			alert("기타제외금액이 일반사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Market_Tot_Amt1_2013) < eval(Pre_Market_Tot_Amt_Etc1_2013) ){
			alert("전통시장기타제외금액이 전통시장사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Tmoney_Tot_Amt1_2013) < eval(Pre_Tmoney_Tot_Amt_Etc1_2013) ){
			alert("대중교통기타제외금액이 대중교통사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S3_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
		//======================================================================================
		var Pre_Tot_Amt2_2013 = delComma(getFieldValue("S4_Pre_Tot_Amt",1));
		var Pre_Tot_Amt_Etc2_2013 = delComma(getFieldValue("S4_Pre_Tot_Amt_Etc",1));
		var Pre_Market_Tot_Amt2_2013 = delComma(getFieldValue("S4_Pre_Market_Tot_Amt",1));
		var Pre_Market_Tot_Amt_Etc2_2013 = delComma(getFieldValue("S4_Pre_Market_Tot_Amt_Etc",1));
		var Pre_Tmoney_Tot_Amt2_2013 = delComma(getFieldValue("S4_Pre_Tmoney_Tot_Amt",1));
		var Pre_Tmoney_Tot_Amt_Etc2_2013 = delComma(getFieldValue("S4_Pre_Tmoney_Tot_Amt_Etc",1));

		if (Pre_Tot_Amt2_2013 < 0){
			alert("전년도 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tot_Amt_Etc2_2013 < 0){
			alert("전년도 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Market_Tot_Amt2_2013 < 0){
			alert("전년도 전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Market_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Market_Tot_Amt_Etc2_2013 < 0){
			alert("전년도 전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Tmoney_Tot_Amt2_2013 < 0){
			alert("전년도 대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Tmoney_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tmoney_Tot_Amt_Etc2_2013 < 0){
			alert("전년도 대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//		20150110 전진우 전년도 기타제외금액 컨트롤 추가
		if (eval(Pre_Tot_Amt2_2013) < eval(Pre_Tot_Amt_Etc2_2013) ){
			alert("기타제외금액이 일반사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Market_Tot_Amt2_2013) < eval(Pre_Market_Tot_Amt_Etc2_2013) ){
			alert("전통시장기타제외금액이 전통시장사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Tmoney_Tot_Amt2_2013) < eval(Pre_Tmoney_Tot_Amt_Etc2_2013) ){
			alert("대중교통기타제외금액이 대중교통사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S4_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
		//======================================================================================
		var Pre_Tot_Amt3_2013 = delComma(getFieldValue("S5_Pre_Tot_Amt",1));
		var Pre_Tot_Amt_Etc3_2013 = delComma(getFieldValue("S5_Pre_Tot_Amt_Etc",1));
		var Pre_Market_Tot_Amt3_2013 = delComma(getFieldValue("S5_Pre_Market_Tot_Amt",1));
		var Pre_Market_Tot_Amt_Etc3_2013 = delComma(getFieldValue("S5_Pre_Market_Tot_Amt_Etc",1));
		var Pre_Tmoney_Tot_Amt3_2013 = delComma(getFieldValue("S5_Pre_Tmoney_Tot_Amt",1));
		var Pre_Tmoney_Tot_Amt_Etc3_2013 = delComma(getFieldValue("S5_Pre_Tmoney_Tot_Amt_Etc",1));

		if (Pre_Tot_Amt3_2013 < 0){
			alert("전년도 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tot_Amt_Etc3_2013 < 0){
			alert("전년도 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Market_Tot_Amt3_2013 < 0){
			alert("전년도 전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Market_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Market_Tot_Amt_Etc3_2013 < 0){
			alert("전년도 전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Tmoney_Tot_Amt3_2013 < 0){
			alert("전년도 대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Tmoney_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tmoney_Tot_Amt_Etc3_2013 < 0){
			alert("전년도 대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//		20150110 전진우 전년도 기타제외금액 컨트롤 추가
		if (eval(Pre_Tot_Amt3_2013) < eval(Pre_Tot_Amt_Etc3_2013) ){
			alert("기타제외금액이 일반사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Market_Tot_Amt3_2013) < eval(Pre_Market_Tot_Amt_Etc3_2013) ){
			alert("전통시장기타제외금액이 전통시장사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Tmoney_Tot_Amt3_2013) < eval(Pre_Tmoney_Tot_Amt_Etc3_2013) ){
			alert("대중교통기타제외금액이 대중교통사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S5_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//=====================================================20151225 추가분 2013년 유준상
//		var conf = getFieldValue("S3_BORA_CONFIRM",i);
//		var mode = getFieldValue("S3_BORA_MODE",i);
		var Pre_Tot_Amt1 = delComma(getFieldValue("S6_Pre_Tot_Amt",01));
		var Pre_Tot_Amt_Etc1 = delComma(getFieldValue("S6_Pre_Tot_Amt_Etc",1));
		var Pre_Market_Tot_Amt1 = delComma(getFieldValue("S6_Pre_Market_Tot_Amt",1));
		var Pre_Market_Tot_Amt_Etc1 = delComma(getFieldValue("S6_Pre_Market_Tot_Amt_Etc",1));
		var Pre_Tmoney_Tot_Amt1 = delComma(getFieldValue("S6_Pre_Tmoney_Tot_Amt",1));
		var Pre_Tmoney_Tot_Amt_Etc1 = delComma(getFieldValue("S6_Pre_Tmoney_Tot_Amt_Etc",1));

		if (Pre_Tot_Amt1 < 0){
			alert("전년도 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Tot_Amt").focus();
			return;		
		}
	
		if (Pre_Tot_Amt_Etc1 < 0){
			alert("전년도 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Market_Tot_Amt1 < 0){
			alert("전년도 전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Market_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Market_Tot_Amt_Etc1 < 0){
			alert("전년도 전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Tmoney_Tot_Amt1 < 0){
			alert("전년도 대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Tmoney_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tmoney_Tot_Amt_Etc1 < 0){
			alert("전년도 대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//		20150110 전진우 전년도 기타제외금액 컨트롤 추가
		if (eval(Pre_Tot_Amt1) < eval(Pre_Tot_Amt_Etc1) ){
			alert("기타제외금액이 일반사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Market_Tot_Amt1) < eval(Pre_Market_Tot_Amt_Etc1) ){
			alert("전통시장기타제외금액이 전통시장사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Tmoney_Tot_Amt1) < eval(Pre_Tmoney_Tot_Amt_Etc1) ){
			alert("대중교통기타제외금액이 대중교통사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S6_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
		//======================================================================================
		var Pre_Tot_Amt2 = delComma(getFieldValue("S7_Pre_Tot_Amt",1));
		var Pre_Tot_Amt_Etc2 = delComma(getFieldValue("S7_Pre_Tot_Amt_Etc",1));
		var Pre_Market_Tot_Amt2 = delComma(getFieldValue("S7_Pre_Market_Tot_Amt",1));
		var Pre_Market_Tot_Amt_Etc2 = delComma(getFieldValue("S7_Pre_Market_Tot_Amt_Etc",1));
		var Pre_Tmoney_Tot_Amt2 = delComma(getFieldValue("S7_Pre_Tmoney_Tot_Amt",1));
		var Pre_Tmoney_Tot_Amt_Etc2 = delComma(getFieldValue("S7_Pre_Tmoney_Tot_Amt_Etc",1));

		if (Pre_Tot_Amt2 < 0){
			alert("전년도 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tot_Amt_Etc2 < 0){
			alert("전년도 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Market_Tot_Amt2 < 0){
			alert("전년도 전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Market_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Market_Tot_Amt_Etc2 < 0){
			alert("전년도 전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Tmoney_Tot_Amt2 < 0){
			alert("전년도 대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Tmoney_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tmoney_Tot_Amt_Etc2 < 0){
			alert("전년도 대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//		20150110 전진우 전년도 기타제외금액 컨트롤 추가
		if (eval(Pre_Tot_Amt2) < eval(Pre_Tot_Amt_Etc2) ){
			alert("기타제외금액이 일반사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Market_Tot_Amt2) < eval(Pre_Market_Tot_Amt_Etc2) ){
			alert("전통시장기타제외금액이 전통시장사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Tmoney_Tot_Amt2) < eval(Pre_Tmoney_Tot_Amt_Etc2) ){
			alert("대중교통기타제외금액이 대중교통사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S7_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
		//======================================================================================
		var Pre_Tot_Amt3 = delComma(getFieldValue("S8_Pre_Tot_Amt",1));
		var Pre_Tot_Amt_Etc3 = delComma(getFieldValue("S8_Pre_Tot_Amt_Etc",1));
		var Pre_Market_Tot_Amt3 = delComma(getFieldValue("S8_Pre_Market_Tot_Amt",1));
		var Pre_Market_Tot_Amt_Etc3 = delComma(getFieldValue("S8_Pre_Market_Tot_Amt_Etc",1));
		var Pre_Tmoney_Tot_Amt3 = delComma(getFieldValue("S8_Pre_Tmoney_Tot_Amt",1));
		var Pre_Tmoney_Tot_Amt_Etc3 = delComma(getFieldValue("S8_Pre_Tmoney_Tot_Amt_Etc",1));

		if (Pre_Tot_Amt3 < 0){
			alert("전년도 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tot_Amt_Etc3 < 0){
			alert("전년도 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Market_Tot_Amt3 < 0){
			alert("전년도 전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Market_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Market_Tot_Amt_Etc3 < 0){
			alert("전년도 전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}
		if (Pre_Tmoney_Tot_Amt3 < 0){
			alert("전년도 대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Tmoney_Tot_Amt").focus();
			return;	
		}
	
		if (Pre_Tmoney_Tot_Amt_Etc3 < 0){
			alert("전년도 대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//		20150110 전진우 전년도 기타제외금액 컨트롤 추가
		if (eval(Pre_Tot_Amt3) < eval(Pre_Tot_Amt_Etc3) ){
			alert("기타제외금액이 일반사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Market_Tot_Amt3) < eval(Pre_Market_Tot_Amt_Etc3) ){
			alert("전통시장기타제외금액이 전통시장사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Market_Tot_Amt_Etc").focus();
			return;	
		}

		if (eval(Pre_Tmoney_Tot_Amt3) < eval(Pre_Tmoney_Tot_Amt_Etc3) ){
			alert("대중교통기타제외금액이 대중교통사용액보다 큰 값을 입력하실 수 없습니다.");
			document.getElementById("S8_Pre_Tmoney_Tot_Amt_Etc").focus();
			return;	
		}
//=====================================================================================20151225
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	err_Msg = "";	
	
	var sumamt = 0;
	var spectamt = 0;	
	
	for(var i=1;i<=rcnt;i++){	
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		//alert(mode);
		var jno = getFieldValue("S2_JUMIN_NO",i);		
		var k_name = getFieldValue("S2_K_NAME",i);		
		var bora_ser = getFieldValue("S2_BORA_SER",i);		
		var CardAmt1 = delComma(getFieldValue("S2_CREDIT_CARD1",i));
		var CardAmt2 = delComma(getFieldValue("S2_CREDIT_CARD2",i));
		var CardAmt3 = delComma(getFieldValue("S2_CREDIT_CARD3",i));
		var CardAmt5 = delComma(getFieldValue("S2_CREDIT_CARD5",i));				
		var CardAmt10 = delComma(getFieldValue("S2_CREDIT_CARD10",i));				
		var Credit_Card1_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD1_EXC_1",i));
		var Credit_Card1_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD1_EXC_2",i));
		var Credit_Card2_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD2_EXC_1",i));
		var Credit_Card2_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD2_EXC_2",i));
		var Credit_Card3_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD3_EXC_1",i));
		var Credit_Card3_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD3_EXC_2",i));
		var Credit_Card5_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD5_EXC_1",i));
		var Credit_Card5_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD5_EXC_2",i));
		var Credit_Card10_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD10_EXC_1",i));
		var Credit_Card10_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD10_EXC_2",i));
		var DataGubun = delComma(getFieldValue("S2_NTS_DATA_GUBUN",i));		
		var DataGubun1 = delComma(getFieldValue("S2_NTS_DATA_GUBUN1",i));				
		var Relation = getFieldValue("S2_RELATION",i);

		var DATA_GUBUN = getFieldValue("S2_DATA_GUBUN",i);
		//alert(Relation);
		if (Relation=="A000" && (DATA_GUBUN=="B010" || DATA_GUBUN=="B020" || DATA_GUBUN=="B030"))
		{
		alert("근로자 본인은 공제구분을 상.하반기로 선택하여 입력하여 주시기 바랍니다.");
		//setFieldValue("S2_DATA_GUBUN",i)="";
		return false;
		}
		if (Relation!="A000" && (DATA_GUBUN=="B011" || DATA_GUBUN=="B021" || DATA_GUBUN=="B031" || DATA_GUBUN=="B012" || DATA_GUBUN=="B022" || DATA_GUBUN=="B032"))
		{
		alert("부양가족은  공제구분을 전체로 선택하여 입력하여 주시기 바랍니다..");
		//setFieldValue("S2_DATA_GUBUN",i)="";
		return false;
		}

		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		var apply_yn = getFieldValue("S2_APPLY_YN",i);	
		var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i); 
		var Basic = getFieldValue("S2_BASIC",i);			
		var e_file_Check = "";		
			
		if (CardAmt1 == "") CardAmt1 = 0 ;	
		if (CardAmt2 == "") CardAmt2 = 0 ;
		if (CardAmt3 == "") CardAmt3 = 0 ;	
		if (CardAmt5 == "") CardAmt5 = 0 ;	
		if (CardAmt10 == "") CardAmt10 = 0 ;	
		if (Credit_Card1_Exc_1 == "") Credit_Card1_Exc_1 = 0 ;
		if (Credit_Card1_Exc_2 == "") Credit_Card1_Exc_2 = 0 ;
		if (Credit_Card2_Exc_1 == "") Credit_Card2_Exc_1 = 0 ;
		if (Credit_Card2_Exc_2 == "") Credit_Card2_Exc_2 = 0 ;
		if (Credit_Card3_Exc_1 == "") Credit_Card3_Exc_1 = 0 ;
		if (Credit_Card3_Exc_2 == "") Credit_Card3_Exc_2 = 0 ;
		if (Credit_Card5_Exc_1 == "") Credit_Card5_Exc_1 = 0 ;
		if (Credit_Card5_Exc_2 == "") Credit_Card5_Exc_2 = 0 ;
		if (Credit_Card10_Exc_1 == "") Credit_Card10_Exc_1 = 0 ;
		if (Credit_Card10_Exc_2 == "") Credit_Card10_Exc_2 = 0 ;
		
		if (CardAmt1 < 0){
			alert("사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD1").focus();
			return;	
		}
		
		if (Credit_Card1_Exc_1 < 0){
			alert("미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD1_EXC_1").focus();
			return;	
		}
		
		if (Credit_Card1_Exc_2 < 0){
			alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD1_EXC_2").focus();
			return;	
		}
		
		if (CardAmt5 < 0){
			alert("전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD5").focus();
			return;	
		}
		
		if (Credit_Card5_Exc_1 < 0){
			alert("전통시장 미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD5_EXC_1").focus();
			return;	
		}
		
		if (Credit_Card5_Exc_2 < 0){
			alert("전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD5_EXC_2").focus();
			return;	
		}

		if (CardAmt10 < 0){
			alert("대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD10").focus();
			return;	
		}
		
		if (Credit_Card10_Exc_1 < 0){
			alert("대중교통 미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD10_EXC_1").focus();
			return;	
		}
		
		if (Credit_Card10_Exc_2 < 0){
			alert("대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD10_EXC_2").focus();
			return;	
		}

		if ((conf=="Y") || (e_file_yn == "Y")) {		
			//전자파일인 경우.
			if (e_file_yn == "Y") {
			
				e_file_Check = "True"	
				
				if ((jno == "") && (k_name != "")) {
					e_file_Check = "False"	
					Err_Gubun = "Family";																								
					err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 부양가족에 등록되지 않은 대상자가 있습니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"
				}
				
				if (jno != "") {
				
					if(Jumin_Check(jno)){
					}else{
						e_file_Check = "False"	
						Err_Gubun = "Family";																														
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 주민번호가 잘못되었습니다.\n\n"															
					}		

					if (Relation == "A025" || Relation == "A029" || Relation == "A033" || Relation == "A037" || Relation == "A041" || Relation == "A045" || Relation == "A049") {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 형제자매의 신용카드 및 현금영수증은 공제대상이 아닙니다.\n대상자가 아닌 해당 내역을 삭제하여 주시기 바랍니다.\n\n"															
					}

					// 배우자의 경우 기본공제 대상자만 공제가 가능함. 2012-01-16 정원식/문선희
					if (Relation == "A001" && Basic == "N" ) {
						e_file_Check = "False"	
						
						Err_Gubun = "Family";						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 기본공제자가 아닌 배우자의 신용카드 및 현금영수증은 공제대상이 아닙니다.\n"															
					}
/*
					//신용카드 금액 셋중 하나에는 금액이 존재해야 함.
					if( eval(CardAmt1) + eval(CardAmt2) + eval(CardAmt3) + eval(CardAmt5) == 0 ) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 신용/직불 카드, 현금영수증 학원비 중 최소 하나의 사용액을 입력하여야 합니다.\n\n"
					}
*/
//					if ((CardAmt1 != 0) && ( CardAmt2 != 0 || CardAmt5 != 0  || CardAmt10 != 0 )) {
					if ((CardAmt1 + CardAmt5 + CardAmt10 == 0 )) {
//						alert(CardAmt1);
//						alert(CardAmt2);
//						alert(CardAmt5);
//						alert(CardAmt10);
						e_file_Check = "False"	
//						alert(e_file_Check);
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사용액, 전통시장/대중교통 사용액 중 하나의 사용액을 입력하여야 합니다.\n\n"
					}

//					if ((CardAmt2 != 0) && ( CardAmt1 != 0 || CardAmt5 != 0  || CardAmt10 != 0)) {

//						e_file_Check = "False"	
						
//						if (Err_Gubun == "Family") {
//							Err_Gubun = Err_Gubun												
//						} else {
//							Err_Gubun = "Etc";													
//						}						
						
//						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사용액, 전통시장/대중교통 사용액 중 하나의 사용액을 입력하여야 합니다.\n\n"
//					}

//					if ((CardAmt5 != 0) && ( CardAmt1 != 0 || CardAmt2 != 0 || CardAmt10 != 0 )) {

//						e_file_Check = "False"	
						
//						if (Err_Gubun == "Family") {
//							Err_Gubun = Err_Gubun												
//						} else {
//							Err_Gubun = "Etc";													
//						}						
						
//						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사용액, 전통시장/대중교통 사용액 중 하나의 사용액을 입력하여야 합니다.\n\n"
//					}
					
//					if ((CardAmt10 != 0) && ( CardAmt1 != 0 || CardAmt2 != 0 || CardAmt5 != 0 )) {

//						e_file_Check = "False"	
						
//						if (Err_Gubun == "Family") {
//							Err_Gubun = Err_Gubun												
//						} else {
//							Err_Gubun = "Etc";													
//						}						
						
//						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사용액, 전통시장/대중교통 사용액 중 하나의 사용액을 입력하여야 합니다.\n\n"
//					}
					
					//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
					if ( eval(CardAmt1) > 0 && DataGubun == "") {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사용액의 국세청 자료구분을 선택하시기 바랍니다.\n\n"
					}
					
					//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
					if ( eval(CardAmt5) > 0 && DataGubun == "") {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 전통시장 사용액의 국세청 자료구분을 선택하시기 바랍니다.\n\n"
					}
					
					//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
					if ( eval(CardAmt10) > 0 && DataGubun == "") {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 대중교통 사용액의 국세청 자료구분을 선택하시기 바랍니다.\n\n"
					}
					
					/*
						제외금액 한도 추가 체크로직 2010-12-30 권철규
					*/
					//신용카드
					if ( eval(CardAmt1) < ( eval(Credit_Card1_Exc_1) + eval(Credit_Card1_Exc_2) ) ) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사용액 제외금액의 합이 사용액을 초과하였습니다.\n\n"
					}

					//전통시장
					if ( eval(CardAmt5) < ( eval(Credit_Card5_Exc_1) + eval(Credit_Card5_Exc_2) ) ) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 전통시장 제외금액의 합이 전통시장 사용액을 초과하였습니다.\n\n"
					}

					//대중교통
					if ( eval(CardAmt10) < ( eval(Credit_Card10_Exc_1) + eval(Credit_Card10_Exc_2) ) ) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 전통시장 제외금액의 합이 전통시장 사용액을 초과하였습니다.\n\n"
					}

					//현금영수증 
					if ( eval(CardAmt2) < ( eval(Credit_Card2_Exc_1) + eval(Credit_Card2_Exc_2) ) ) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 현금영수증 제외금액의 합이 현금영수증 금액을 초과하였습니다.\n\n"
					}

					//학원지로 
					/*if ( eval(CardAmt3) < ( eval(Credit_Card3_Exc_1) + eval(Credit_Card3_Exc_2) ) ) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}						
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 학원비지로 제외금액의 합이 학원비지로 납부액을 초과하였습니다.\n\n"
					}*/
				}	
	/*
				//신용카드/직불과 학원지로납부에 금액이 없으면 국세청 자료구분에 국세청자료 로 고정  2008-01-17
				if ( eval(CardAmt1) + (CardAmt3) + (CardAmt5) == 0 ) {
						setFieldValue("S2_NTS_DATA_GUBUN",i,"A020");
				}				
	*/				
				if (e_file_Check == "True") {
					setFieldValue("S2_BORA_CONFIRM", i, "Y");
					setFieldValue("S2_BORA_MODE", i, "UPD");
					setFieldValue("S2_APPLY_YN", i, "Y");				
				} else {				
					//err_Msg = "*오류내역*\n항목번호 : "+bora_ser+" 대상자 성명 : "+k_name+"\n"+err_Msg 
				
					setFieldValue("S2_BORA_CONFIRM", i, "Y");
					setFieldValue("S2_BORA_MODE", i, "UPD");
					setFieldValue("S2_APPLY_YN", i, "N");
				}		
				
			//전자 파일이 아닌 경우(수기입력)
			} else {				
				if ((jno == "") || (tax_dedu_num == "")) {
					alert("주민등록 번호는 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}						
				
				//		var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i); 				
				
				if(Jumin_Check(jno)){
				}else{
					alert("주민번호가 잘못되었습니다");		
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}

				//신용카드 금액 셋중 하나에는 금액이 존재해야 함.
				if( eval(CardAmt1) + eval(CardAmt2) + eval(CardAmt3) + eval(CardAmt5) + eval(CardAmt10) == 0 ) {
					alert("각 공제구분에 해당하는 사용액 또는 전통시장/대중교통 사용액 중 최소 하나의 사용액을 입력하여야 합니다.");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").focus();		
					return false;			
				}	

				//형제자매의 신용카드 등액은 공제대상에서 제외
				if (Relation == "A025" || Relation == "A029" || Relation == "A033" || Relation == "A037" || Relation == "A041" || Relation == "A045" || Relation == "A049") {
					alert("형제자매의 신용카드 등 공제대상이 아닙니다.");
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}

				/*
				//신용카드/직불과 학원지로납부에 금액이 없으면 국세청 자료구분에 국세청자료 로 고정  2008-01-17
				if ( eval(CardAmt1) + (CardAmt3) + (CardAmt5) == 0 ) {
						setFieldValue("S2_NTS_DATA_GUBUN",i,"A020");
				}
				*/
				
				//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
				if ( eval(CardAmt1) > 0 && DataGubun == "") {
						alert("사용액의 국세청 자료구분을 선택하시기 바랍니다.");
						document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();
						return false;
				}
				
				//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
				if ( eval(CardAmt5) > 0 && DataGubun == "") {
						alert("전통시장 사용액의 국세청 자료구분을 선택하시기 바랍니다.");
						document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();
						return false;
				}
				
				if ( eval(CardAmt10) > 0 && DataGubun == "") {
						alert("대중교통 사용액의 국세청 자료구분을 선택하시기 바랍니다.");
						document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();
						return false;
				}
				
				/*
					제외금액 한도 추가 체크로직 2010-12-30 권철규
				*/
				//신용카드
				if ( eval(CardAmt1) < ( eval(Credit_Card1_Exc_1) + eval(Credit_Card1_Exc_2) ) ) {
					alert("사용액 제외금액의 합이 사용액을 초과하였습니다.");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").focus();
					return false;
				}
				
				//전통시장
				if ( eval(CardAmt5) < ( eval(Credit_Card5_Exc_1) + eval(Credit_Card5_Exc_2) ) ) {
					alert("전통시장 제외금액의 합이 전통시장 사용액을 초과하였습니다.");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").focus();
					return false;
				}

				//대중교통
				if ( eval(CardAmt10) < ( eval(Credit_Card10_Exc_1) + eval(Credit_Card10_Exc_2) ) ) {
					alert("대중교통 제외금액의 합이 전통시장 사용액을 초과하였습니다.");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").focus();
					return false;
				}

				//현금영수증 
				/*
				if ( eval(CardAmt2) < ( eval(Credit_Card2_Exc_1) + eval(Credit_Card2_Exc_2) ) ) {
					alert("현금영수증 제외금액의 합이 현금영수증 금액을 초과하였습니다.");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").focus();
					return false;
				}
				*/
				
				//학원지로 
				/*
				if ( eval(CardAmt3) < ( eval(Credit_Card3_Exc_1) + eval(Credit_Card3_Exc_2) ) ) {
					alert("학원비지로 제외금액의 합이 학원비지로 납부액을 초과하였습니다.");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_1").focus();
					return false;
				}
				*/
				
				setFieldValue("S2_APPLY_YN", i, "Y");													
			}			
			
			/*
			//의료기관 신용카드 금액이 일반신용카드 금액보다 크면 에러메세지
			if ( eval(CardAmt4) > eval(CardAmt1) ) {
					alert("의료기관 신용카드사용액을 정확히 입력하여 주십시오.(일반사용액 금액초과)");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD4").focus();
					return false;
			}

			//의료기관 현금영수증 금액이 일반 현금영수증 금액보다 크면 에러메세지
			if ( eval(CardAmt5) > eval(CardAmt2) ) {
					alert("의료기관 현금영수증 사용액을 정확히 입력하여 주십시오.(일반사용액 금액초과)");
					document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").focus();
					return false;
			}
			*/
		} // 수정여부 체크 끝	
	}	// FOR문 끝
	
	if (err_Msg != "") {
		if (Err_Gubun != "Family") { 		
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg
			alert(err_Msg);
			return false;		
		} else {	
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg+"부양가족 등록 화면으로 이동 하시겠습니까?";
	
			if (confirm(err_Msg)) {
				opener.form.Etc_Info.value = "Open";
				self.close();
			}
			return false;
		}
	}	

	return true;
}

function afterDeleteData(){
	//UpdateMaster();  //트리거에 의한 업데이트 처리로 UPDATEMASTER 주석처리 2006-11-02 송철수
	meUnload();
	SearchData();
	return true;
}

function afterSendData(){
	//UpdateMaster();  //트리거에 의한 업데이트 처리로 UPDATEMASTER 주석처리 2006-11-02 송철수
	meUnload();
	
	SearchData();
	return true;
}

function UpdateMaster(){
	var BoraData = new DataDictionary("G_FD11017_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	var DataValue = SelectData(BoraData);
	
	var CardAmt1 = SelectValue(DataValue,"CREDIT_CARD1");
	var CardAmt2 = SelectValue(DataValue,"CREDIT_CARD2");
	var CardAmt3 = SelectValue(DataValue,"CREDIT_CARD3");

	if(opener!=null){
		//신용,직불,기명식 카드
		if (opener.form.Credit_Card1 != null){
			opener.form.Credit_Card1.value = addComma(CardAmt1);

			if(CardAmt1==0 && CardAmt2==0 && CardAmt3==0){
				opener.form.Credit_Card1.readOnly = false;
				opener.form.Credit_Card1.style.borderStyle = "solid";
			}else{
				opener.form.Credit_Card1.readOnly = true;
				opener.form.Credit_Card1.style.borderStyle = "none";
			}
		}
		// 현금영수증		
		if (opener.form.Credit_Card6 != null){
			opener.form.Credit_Card6.value = addComma(CardAmt2);

			if(CardAmt1==0 && CardAmt2==0 && CardAmt3==0){
				opener.form.Credit_Card6.readOnly = false;
				opener.form.Credit_Card6.style.borderStyle = "solid";
			}else{
				opener.form.Credit_Card6.readOnly = true;
				opener.form.Credit_Card6.style.borderStyle = "none";
			}			
		}	
		// 학원비지로납부액
		if (opener.form.Credit_Card5 != null){
			opener.form.Credit_Card5.value = addComma(CardAmt3);

			if(CardAmt1==0 && CardAmt2==0 && CardAmt3==0){
				opener.form.Credit_Card5.readOnly = false;
				opener.form.Credit_Card5.style.borderStyle = "solid";
			}else{
				opener.form.Credit_Card5.readOnly = true;
				opener.form.Credit_Card5.style.borderStyle = "none";
			}			
		}		
	}
}

function addComma(pay){ 
	var minus;
	var idx=0; 
	pay = pay.replace(",","");

	if(pay.indexOf("-")==0 ){
		if(pay.length==1){
			pay=0;
			minus="";
		}else{
			pay=pay.replace("-","");
			minus="-";
		}
	}else{
		minus=""
	}

	arrRev = new Array(); 
	var lpay = ''; 
	pay = pay.toString(); 
	arr = pay.split(''); 

	for(i = arr.length; i > 0 ; i--){ 
	   arrRev[idx] = arr[i-1]; 

	   idx++; 

	   if((idx%4 ==3) && (i != 1)){ 
	       arrRev[idx] = ','; 
	       idx++; 
	   } 
	} 

	for(i=arrRev.length; i>0; i--){ 
	   lpay += arrRev[i-1]; 
	} 
	lpay = minus + lpay;
	return lpay; 
}   

/*//주민번호 체크
function Jumin_Check(Jumin_No){
	var juminCheckYn = false;

	if (juminCheckYn != true){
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
	}
	return true; 
}*/

// 사업자등록번호 체크
function Regi_Check(Regi_Num) {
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

function SETCALCU(){
	var CardAmt1 = delComma(getValue("S2_CREDIT_CARD1"));
	var CardAmt2 = delComma(getValue("S2_CREDIT_CARD2"));
	var CardAmt3 = delComma(getValue("S2_CREDIT_CARD3"));
	var CardAmt5 = delComma(getValue("S2_CREDIT_CARD5"));				
	var CardAmt10 = delComma(getValue("S2_CREDIT_CARD10"));				
	var Credit_Card1_Exc_1 = delComma(getValue("S2_CREDIT_CARD1_EXC_1"));
	var Credit_Card1_Exc_2 = delComma(getValue("S2_CREDIT_CARD1_EXC_2"));
	var Credit_Card2_Exc_1 = delComma(getValue("S2_CREDIT_CARD2_EXC_1"));
	var Credit_Card2_Exc_2 = delComma(getValue("S2_CREDIT_CARD2_EXC_2"));
	var Credit_Card3_Exc_1 = delComma(getValue("S2_CREDIT_CARD3_EXC_1"));
	var Credit_Card3_Exc_2 = delComma(getValue("S2_CREDIT_CARD3_EXC_2"));
	var Credit_Card5_Exc_1 = delComma(getValue("S2_CREDIT_CARD5_EXC_1"));
	var Credit_Card5_Exc_2 = delComma(getValue("S2_CREDIT_CARD5_EXC_2"));
	var Credit_Card10_Exc_1 = delComma(getValue("S2_CREDIT_CARD10_EXC_1"));
	var Credit_Card10_Exc_2 = delComma(getValue("S2_CREDIT_CARD10_EXC_2"));

	if (CardAmt1 == "") CardAmt1 = 0 ;	
	if (CardAmt2 == "") CardAmt2 = 0 ;
	if (CardAmt3 == "") CardAmt3 = 0 ;	
	if (CardAmt5 == "") CardAmt5 = 0 ;	
	if (CardAmt10 == "") CardAmt10 = 0 ;	
	if (Credit_Card1_Exc_1 == "") Credit_Card1_Exc_1 = 0 ;
	if (Credit_Card1_Exc_2 == "") Credit_Card1_Exc_2 = 0 ;
	if (Credit_Card2_Exc_1 == "") Credit_Card2_Exc_1 = 0 ;
	if (Credit_Card2_Exc_2 == "") Credit_Card2_Exc_2 = 0 ;
	if (Credit_Card3_Exc_1 == "") Credit_Card3_Exc_1 = 0 ;
	if (Credit_Card3_Exc_2 == "") Credit_Card3_Exc_2 = 0 ;
	if (Credit_Card5_Exc_1 == "") Credit_Card5_Exc_1 = 0 ;
	if (Credit_Card5_Exc_2 == "") Credit_Card5_Exc_2 = 0 ;
	if (Credit_Card10_Exc_1 == "") Credit_Card10_Exc_1 = 0 ;
	if (Credit_Card10_Exc_2 == "") Credit_Card10_Exc_2 = 0 ;

	var TotalAmt = eval(CardAmt1) + eval(CardAmt2) + eval(CardAmt3) + eval(CardAmt5) + eval(CardAmt10) - eval(Credit_Card1_Exc_1) - eval(Credit_Card1_Exc_2) - eval(Credit_Card2_Exc_1) - eval(Credit_Card2_Exc_2) - eval(Credit_Card3_Exc_1) - eval(Credit_Card3_Exc_2) - eval(Credit_Card5_Exc_1) - eval(Credit_Card5_Exc_2) - eval(Credit_Card10_Exc_1) - eval(Credit_Card10_Exc_2)

	TotalAmt = addComma(TotalAmt.toString());

	setValue("S2_TOTAL_AMT", TotalAmt );
}

function delComma(Amt){
	while(Amt.indexOf(",")!=-1){ 
		Amt= Amt.replace(",",""); 
	}
	
	return Amt;
}

function SETDISABLE(){
	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");	
	var DATAGUBUN = getFieldValue("S2_DATA_GUBUN",RowCnt);
	var Relation = getFieldValue("S2_RELATION",RowCnt);
			//alert(Relation);

	if (Relation=="A000" && (DATAGUBUN=="B010" || DATAGUBUN=="B020" || DATAGUBUN=="B030"))
	{
	alert("근로자 본인은 공제구분을 상.하반기로 선택하여 입력하여 주시기 바랍니다.");
	//setFieldValue("S2_DATA_GUBUN",RowCnt)="";
	return false;
	}
	if (Relation!="A000" && (DATAGUBUN=="B011" || DATAGUBUN=="B021" || DATAGUBUN=="B031" || DATAGUBUN=="B012" || DATAGUBUN=="B022" || DATAGUBUN=="B032"))
	{
	alert("부양가족은 공제구분을 전체로 선택하여 입력하여 주시기 바랍니다.");
	//setFieldValue("S2_DATA_GUBUN",RowCnt)="";
	return false;
	}
	
	setFieldValue("S2_CREDIT_CARD5", RowCnt, 0);
	setFieldValue("S2_CREDIT_CARD5_EXC_1", RowCnt, 0);
	setFieldValue("S2_CREDIT_CARD5_EXC_2", RowCnt, 0);
	
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5").readOnly = false;
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_1").readOnly = false;
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_2").readOnly = false;
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";				
	
	setFieldValue("S2_CREDIT_CARD10", RowCnt, 0);
	setFieldValue("S2_CREDIT_CARD10_EXC_1", RowCnt, 0);
	setFieldValue("S2_CREDIT_CARD10_EXC_2", RowCnt, 0);
	
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD10").readOnly = false;
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD10_EXC_1").readOnly = false;
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD10_EXC_2").readOnly = false;
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD10").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD10_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD10_EXC_2").style.background = "#FFFFFF";				
	
	SETCALCU();
}

function meUnload(){
	var openerPage = opener.location;
	var openerPageStr = openerPage.toString();
	var openerPageDim = openerPageStr.split("/");
	var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

	var ActionUrl = openerPageName[0].toUpperCase();	
	var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
	
	ActionUrl = ActionUrl + "?Open_Ref=human"

	opener.form.action=ActionUrl;
	opener.form.submit();
}

function afterinitializeScreen(){
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);	
		var E_File_Type = getFieldValue("S2_E_FILE_TYPE",i);
		var DATAGUBUN = getFieldValue("S2_DATA_GUBUN",i);	
		var CREDIT_CARD1 = delComma(getFieldValue("S2_CREDIT_CARD1",i));
		var CREDIT_CARD5 = delComma(getFieldValue("S2_CREDIT_CARD5",i));
		var CREDIT_CARD10 = delComma(getFieldValue("S2_CREDIT_CARD10",i));
		var Relation = getFieldValue("S2_Relation",i);

//20150102 전진우
			if (Relation == "A000"){

//				alert(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").selectedIndex);				
//				alert(DATAGUBUN);
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").Index ="2").value = "";
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").Index ="3").value = "";
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").Index ="5").value = "";
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").Index ="6").value = "";
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").Index ="8").value = "";
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").Index ="9").value = "";
			}else{
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").selectedIndex ="1").display = none; 
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").selectedIndex ="4").display = none; 
//				(document.getElementById("S2_TROW" + i + "_DATA_GUBUN").selectedIndex ="7").display = none;
			}	
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DATA_GUBUN").disabled = true;

	

 		/*
			전자파일의 경우 신용카드(G101Y), 현금영수증(G201M), 직불카드(G301Y) 는 각 항목당 한종류의 금액만 컨트롤 가능.
 		*/
			//전자파일 구분이 신용카드 일때만 신용카드 제외금액 입력가능. 
			if (eval(CREDIT_CARD1)> 0) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#FFFFFF";			
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#C0C0C0";	
			}
			
			if (eval(CREDIT_CARD5) > 0) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";			
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#C0C0C0";	
			}

			if (eval(CREDIT_CARD10) > 0) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").style.background = "#FFFFFF";			
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").style.background = "#C0C0C0";	
			}
/*
			if (E_File_Type == "G102Y") {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#FFFFFF";			
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#C0C0C0";	
			}
			
			//전자파일 구분이 현금영수증 일때만 현금영수증 제외금액 입력가능. 
			if (E_File_Type == "G201M" || E_File_Type == "G202M" ) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").style.background = "#FFFFFF";			
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").style.background = "#C0C0C0";				
			}

			//전자파일 구분이 직불카드 일때만 직불카드 제외금액 입력가능. 
			if (E_File_Type == "G301Y") {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";			
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#C0C0C0";	
			}
*/
			//학원지로 금액은 전자파일로 제공되지 않기 때문에 무조건 입력 불가 
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3").readOnly = true;
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_1").readOnly = true;
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_2").readOnly = true;
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_1").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_2").style.background = "#C0C0C0";	
					
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN1").disabled = true;
		}else{
			if (DATAGUBUN == "A040"){
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#C0C0C0";	
			}else{
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#FFFFFF";
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";				
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").style.background = "#FFFFFF";
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").style.background = "#FFFFFF";				
			}		
		}

	}

	//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.
	var Display_OffType = getValue("S1_DISPLAY_OFFTYPE");

	if (Display_OffType == "N") {
		var RowCnt_basic = 5;
		var RowCnt = getCurrentRowCnt(2);
		var RowCnt2 = RowCnt_basic - parseInt(RowCnt);
		var RowCnt_focus = parseInt(RowCnt) + 1;
	
		if (RowCnt < RowCnt_basic) {	
			for(var kk = 1; kk <= RowCnt2; kk++) {
				BoraTable.RowInsert(2);
			}

			if(RowCnt == 1){
				document.getElementById("S2_TROW"+"1"+"_JUMIN_NO").focus();
			}else{
				document.getElementById("S2_TROW"+RowCnt_focus+"_JUMIN_NO").focus();
			}
		}else{
			return;
		}
	}
}

function afterRowInsert() {
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD1").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD1_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD1_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD2").style.background = "#FFFFFF";			
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD2_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD2_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD3").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD3_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD3_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD5").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD10").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD10_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD10_EXC_2").style.background = "#FFFFFF";	
}
function NTS_GUBUN() {//20150107 유준상 추가
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){	
		var NTS_DATA_GUBUN = getFieldValue("S2_NTS_DATA_GUBUN",i);	
		var DATAGUBUN = getFieldValue("S2_DATA_GUBUN",i);
		if ((DATAGUBUN=="B030" || DATAGUBUN=="B031" || DATAGUBUN=="B032") && NTS_DATA_GUBUN=="A010")
		{
		alert('현금영수증은 일반자료로 등록 할 수 없습니다.'+i);
		return false;
		}
	}

}
</script>
<%	

	DIM DISPLAY_OFFTYPE,PRINT_YN

	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,ISNULL(A.PRINT_YN,'N') AS PRINT_YN "
	sDef = sDef & " FROM 	TB6006 A "
	sDef = sDef & " 		INNER JOIN COMMON.DBO.TB7001 B "
	sDef = sDef & " 	ON	A.COM_CODE = B.COM_CODE "
	sDef = sDef & " WHERE 	1=1 "
	sDef = sDef & "		AND	A.COM_CODE = '" & Com_Code & "'"
	sDef = sDef & "		AND	A.EMP_NO = '"& Emp_No &"'"
	sDef = sDef & "		AND	A.BASE_YEAR = '"& BASE_YEAR &"'"	
	
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		PRINT_YN = Rs("PRINT_YN")
	Else
		DISPLAY_OFFTYPE = "N"
		PRINT_YN = "N"
	End If

	RS.CLOSE
	
	DIM Agreement_MT

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			 IsNull(Agreement_MT,'N') as Agreement_MT "
	sDef = sDef & "	From "
	sDef = sDef & "			TB6998 "
	sDef = sDef & "	Where "
	sDef = sDef & "			Emp_No = '" & Emp_No & "' "
	sDef = sDef & "		and Com_Code = '" & Com_Code & "'"
	sDef = sDef & "		and Base_Year = '" & Base_Year & "'"

	Set Rs = Dbcon.Execute (sDef)

	IF Not (Rs.EOF and Rs.BOF) Then
		Agreement_MT = Rs("Agreement_MT")
	Else
		Agreement_MT = "N"
	End If

	RS.CLOSE

	'2008-12-18 권철규 
	'대상자관리 사용여부에 따라 개인별 서류제출기한  예외처리 사용여부를 결정한다.
	'대상자관리 사용여부는 인클루드 파일에 선언하여 사용한다.	
    If Target_Use_Yn = "Y" Then 
		'================================================================================
		'서류제출기한 예외처리여부 가져오기
		'변경전 : 서류제출기한 예외처리 별도 TABLE에서 가져옴
		'변경후 : 연말정산 대상자 관리 테이블에 입력마감일자 가 비어있으면 환경설정의값인정
		         '입력마감일자가 존재하면 오늘날짜와 비교하여 제출기간이 지났는지 확인한다.
		'2008-10-17 2008 연말정산 2차 수정분 권철규 / 안철민, 정원식 
		'================================================================================
		sDef = ""
		sDef = sDef & " SELECT 	 CASE WHEN REPLACE(IsNull(Input_Limit_Date,''),' ' ,'') = '' THEN '"& DISPLAY_OFFTYPE &"' "
		sDef = sDef & "				  Else  (CASE WHEN IsNull(Input_Limit_Date,'') < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
		sDef = sDef & " FROM 	TB6033"
		sDef = sDef & " WHERE 	1=1"
		sDef = sDef & "	AND		COM_CODE = '" & Com_Code & "'"
		sDef = sDef & "	AND 	EMP_NO = '" & Emp_No & "'"
		sDef = sDef & "	AND 	BASE_YEAR = '" & Base_Year & "'"
		
		Set Rs = Dbcon.Execute (sDef)
		
		If Not (Rs.EOF and Rs.BOF) Then
			DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		End If 
		
		Rs.Close
	End If 

	IF LEN(BASE_YEAR) = "7" THEN	
		DISPLAY_OFFTYPE = "N"	
	END IF 

	PRINT_YN = "N"	
	'================================================================================
	
	sDef = ""                              
	sDef = sDef & " SELECT	 	''																								AS BORA_CONFIRM		"
	sDef = sDef & "			,''																									AS BORA_MODE		"
	sDef = sDef & "			,1																									AS BORA_SER		"
	sDef = sDef & "			,'"& COM_CODE &"'																					AS COM_CODE		"
	sDef = sDef & "			,'"& BASE_YEAR &"'																					AS BASE_YEAR		"
	sDef = sDef & "			,'"& BASE_YEAR &"'																					AS BASE_YYMM		"
	sDef = sDef & "			,'"& EMP_NO &"'																						AS EMP_NO		"
	sDef = sDef & "			, DBO.F_BEFORE_WORK_TB6006('"& COM_CODE &"', '"& BASE_YEAR &"', '"& EMP_NO &"', '신용카드')			AS RMK			"	
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'																			AS DISPLAY_OFFTYPE	"
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A050','A010','')		AS ETC_AMT		"
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A050','A020','')		AS NTS_AMT		"
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A050','A030','')		AS ERR_AMT		"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
%>
<body  BGCOLOR="#FFFFFF" onload="initializeScreen();" >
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
<%	If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>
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
			<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>
			※주민번호 입력란을 더블클릭하시면 등록된 대상자를 선택하실 수 있습니다.<br>
			※형제자매의 신용카드는 소득공제가 되지 않습니다.(입력불가)<br>												
			※국세청 자료와 일반자료의 내역을 비교검토하여 동일내역은 한곳의 내용만 입력(국세청 자료 vs 일반자료 中 택1)<br>
			※신용/직불 카드등 사용액란에는 카드회사에서 발급한 신용카드등사용금액확인서(일반자료)의<br>
			<!--&nbsp;&nbsp;③소득공제대상금액(①-②) 또는 국세청자료의 신용카드사별 공제대상합계액을 등록합니다.<br>-->
			&nbsp;&nbsp;소득공제대상금액 또는 국세청자료의 신용카드사별 공제대상합계액을 등록합니다.<br>
			</font>
			<font color="red">
			※주민등록번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
			※처리 결과가 "오류" 및 "공백"인 금액은 소득세액공제신고서 출력및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>				
			※ 국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
			※ 2015년도 미근로기간에 납입(사용)한 금액과 기타(회사지원 등)금액은 해당 제외금액 항목에 입력하여 주시기 바랍니다.<BR>
			※ 현금영수증, 직불카드등에 대하여 추가공제를 원하실 경우 근로자 본인의 전년도 사용액을 입력하여 주시기 바랍니다.<BR>
			※ 근로자 본인의 당해년도 신용카드등 사용액의 입력은 상반기, 하반기로 구분하여 입력하셔야 합니다.
			</font>								
		</td>
	</TR>				
</TABLE>
<%	
	Else 
		If Display_OffType = "Y" Then 
%>
<table class="BORABUTTONTABLE">
	<TR>
		<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
	</TR>		
	<TR>
		<TD align="left">
		<font color="red"><b>신용카드공제</b><br></font>
		<font color="blue">※서류제출기한이 마감되었습니다.</font>	
		</td>
		</TR>				
</TABLE>
<%		
		ElseIf Print_YN = "Y" Then 
%>
<table class="BORABUTTONTABLE">
	<TR>
		<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
	</TR>				
	<TR>
		<TD align="left"><font color="blue">※이미 소득공제 신고서를 출력하셨습니다.</font></td>
	</TR>				
</TABLE>
<%		
		ElseIf AGREEMENT_MT = "Y" Then 
%>
<table class="BORABUTTONTABLE">
	<TR>
		<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
	</TR>				
	<TR>
		<TD align="left"><font color="blue">※수기입력으로 등록하였습니다.</font></td>
	</TR>				
</TABLE>
<%		
		End if 
	End If   
%>
</div>
<br>

<div align="center" ID="S1">
<TABLE CLASS="BORAWRITETABLE">
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:13%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:13%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:14%"><%=BoraGetLabel("ERR_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ERR_AMT",1)%></TD>
	</TR>
</TABLE>
</div>
<br>
<!--근로자 본인 전전년도 사용분 시작-->
<table class="BORABUTTONTABLE">	
	<tr>
		<td align="left">
			<font color="black"><b> << 근로자 본인 전전년도 사용분 >> </b><br></font>					
		</td>
	</tr>	
</table>
<div align="center" ID="S3">
<%
'김용일 작성 전년도 신용카드 메인쿼리
	sDef = ""
	sDef = sDef & " SELECT "
	sDef = sDef & " A.COM_CODE AS COM_CODE  "
	sDef = sDef & " ,A.EMP_NO AS EMP_NO "
	sDef = sDef & " ,A.BASE_YEAR AS BASE_YEAR "
	sDef = sDef & " ,ISNULL(A.IDX,'1') AS IDX "
	sDef = sDef & "  ,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010') AS JUMIN_NO  "
	'sDef = sDef & " ,CASE WHEN ISNULL(B.JUMIN_NO,0) = 0 THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END AS K_NAME "
	sDef = sDef & " ,isnull(B.K_NAME,'') AS K_NAME "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) + ISNULL(Pre_Market_Tot_Amt,0) + ISNULL(Pre_Tmoney_Tot_Amt,0) -  ISNULL(Pre_Tot_Amt_Etc,0) - ISNULL(Pre_Market_Tot_Amt_Etc,0) - ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS PRE_TOTAL_AMT "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) AS Pre_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt_Etc,0) AS Pre_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt,0) AS Pre_Market_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt_Etc,0) AS Pre_Market_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt,0) AS Pre_Tmoney_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS Pre_Tmoney_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(A.Pre_DATA_GUBUN,'A010')	AS	Pre_DATA_GUBUN "
	sDef = sDef & " FROM	TB6008 B"
	sDef = sDef & " 		LEFT OUTER JOIN TB6805_2013 A"
	sDef = sDef & " 		ON A.COM_CODE = B.COM_CODE"	
	sDef = sDef & " 		AND A.EMP_NO = B.EMP_NO"
	sDef = sDef & " 		AND A.BASE_YEAR = B.BASE_YEAR"	
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	B.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	B.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	B.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A010') = 'A010'"
	sDef = sDef & " AND B.NUM=0"
	sDef = sDef & "	ORDER BY A.E_FILE_YN"
	sDef = sDef & "			,A.APPLY_YN"
	sDef = sDef & "			,A.TAX_DEDU_NUM"
'Response.write sdef
'Response.end'
	If Display_OffType = "N" AND PRINT_YN = "N" Then

'여기에서 작업됨
		call BoraDetailSheetGen	(sDef, BoraInit, 30, 3)    
	ELSE
		'call BoraLISTSheet(sDef, BoraInit, 10, 3)
		call BoraDetailSheetGen(sDef, BoraInit, 10, 3)
	END IF
%>
</DIV>
<div align="center" ID="S3">
<%
'김용일 작성 전년도 신용카드 메인쿼리
	sDef = ""
	sDef = sDef & " SELECT "
	sDef = sDef & " B.COM_CODE AS COM_CODE  "
	sDef = sDef & " ,B.EMP_NO AS EMP_NO "
	sDef = sDef & " ,B.BASE_YEAR AS BASE_YEAR "
	sDef = sDef & " ,ISNULL(A.IDX,'2') AS IDX "
	sDef = sDef & "  ,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010') AS JUMIN_NO  "
	'sDef = sDef & " ,CASE WHEN ISNULL(B.JUMIN_NO,0) = 0 THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END AS K_NAME "
	sDef = sDef & " ,isnull(B.K_NAME,'') AS K_NAME "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) + ISNULL(Pre_Market_Tot_Amt,0) + ISNULL(Pre_Tmoney_Tot_Amt,0) -  ISNULL(Pre_Tot_Amt_Etc,0) - ISNULL(Pre_Market_Tot_Amt_Etc,0) - ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS PRE_TOTAL_AMT "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) AS Pre_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt_Etc,0) AS Pre_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt,0) AS Pre_Market_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt_Etc,0) AS Pre_Market_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt,0) AS Pre_Tmoney_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS Pre_Tmoney_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(A.Pre_DATA_GUBUN,'A020')	AS	Pre_DATA_GUBUN "
	sDef = sDef & " FROM	TB6008 B"
	sDef = sDef & " 		LEFT OUTER JOIN TB6805_2013 A"
	sDef = sDef & " 		ON A.COM_CODE = B.COM_CODE"	
	sDef = sDef & " 		AND A.EMP_NO = B.EMP_NO"
	sDef = sDef & " 		AND A.BASE_YEAR = B.BASE_YEAR"	
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	B.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	B.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	B.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A020') = 'A020'"
	sDef = sDef & " AND B.NUM=0"
	sDef = sDef & "	ORDER BY A.E_FILE_YN"
	sDef = sDef & "			,A.APPLY_YN"
	sDef = sDef & "			,A.TAX_DEDU_NUM"

	If Display_OffType = "N" AND PRINT_YN = "N" Then

'여기에서 작업됨
		call BoraDetailSheetGen4(sDef, BoraInit, 30, 4)    
	ELSE
		'call BoraLISTSheet4(sDef, BoraInit, 10, 4)
		call BoraDetailSheetGen4(sDef, BoraInit, 10, 4)
	END IF


%>
</div>
<div align="center" ID="S3">
<%
'김용일 작성 전년도 신용카드 메인쿼리
	sDef = ""
	sDef = sDef & " SELECT "
	sDef = sDef & " B.COM_CODE AS COM_CODE  "
	sDef = sDef & " ,B.EMP_NO AS EMP_NO "
	sDef = sDef & " ,B.BASE_YEAR AS BASE_YEAR "
	sDef = sDef & " ,ISNULL(A.IDX,'3') AS IDX "
	sDef = sDef & "  ,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010') AS JUMIN_NO  "
	'sDef = sDef & " ,CASE WHEN ISNULL(B.JUMIN_NO,0) = 0 THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END AS K_NAME "
	sDef = sDef & " ,isnull(B.K_NAME,'') AS K_NAME "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) + ISNULL(Pre_Market_Tot_Amt,0) + ISNULL(Pre_Tmoney_Tot_Amt,0) -  ISNULL(Pre_Tot_Amt_Etc,0) - ISNULL(Pre_Market_Tot_Amt_Etc,0) - ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS PRE_TOTAL_AMT "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) AS Pre_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt_Etc,0) AS Pre_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt,0) AS Pre_Market_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt_Etc,0) AS Pre_Market_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt,0) AS Pre_Tmoney_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS Pre_Tmoney_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(A.Pre_DATA_GUBUN,'A030')	AS	Pre_DATA_GUBUN "
	sDef = sDef & " FROM	TB6008 B"
	sDef = sDef & " 		LEFT OUTER JOIN TB6805_2013 A"
	sDef = sDef & " 		ON A.COM_CODE = B.COM_CODE"	
	sDef = sDef & " 		AND A.EMP_NO = B.EMP_NO"
	sDef = sDef & " 		AND A.BASE_YEAR = B.BASE_YEAR"	
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	B.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	B.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	B.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A030') = 'A030'"
	sDef = sDef & " AND B.NUM=0"
	sDef = sDef & "	ORDER BY A.E_FILE_YN"
	sDef = sDef & "			,A.APPLY_YN"
	sDef = sDef & "			,A.TAX_DEDU_NUM"

	If Display_OffType = "N" AND PRINT_YN = "N" Then

'여기에서 작업됨
		call BoraDetailSheetGen4(sDef, BoraInit, 30, 5)    
	ELSE
		'call BoraLISTSheet4(sDef, BoraInit, 10, 5)
		call BoraDetailSheetGen4(sDef, BoraInit, 10, 5)
	END IF


%>
</DIV>
<!--근로자 본인 전년도 사용분 시작 끝-->
<!--근로자 본인 전년도 사용분 시작-->
<table class="BORABUTTONTABLE">	
	<tr>
		<td align="left">
			<font color="black"><b> << 근로자 본인 전년도 사용분 >> </b><br></font>					
		</td>
	</tr>	
</table>
<div align="center" ID="S3">
<%
'김용일 작성 전년도 신용카드 메인쿼리
	sDef = ""
	sDef = sDef & " SELECT "
	sDef = sDef & " A.COM_CODE AS COM_CODE  "
	sDef = sDef & " ,A.EMP_NO AS EMP_NO "
	sDef = sDef & " ,A.BASE_YEAR AS BASE_YEAR "
	sDef = sDef & " ,ISNULL(A.IDX,'1') AS IDX "
	sDef = sDef & "  ,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010') AS JUMIN_NO  "
	'sDef = sDef & " ,CASE WHEN ISNULL(B.JUMIN_NO,0) = 0 THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END AS K_NAME "
	sDef = sDef & " ,isnull(B.K_NAME,'') AS K_NAME "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) + ISNULL(Pre_Market_Tot_Amt,0) + ISNULL(Pre_Tmoney_Tot_Amt,0) -  ISNULL(Pre_Tot_Amt_Etc,0) - ISNULL(Pre_Market_Tot_Amt_Etc,0) - ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS PRE_TOTAL_AMT "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) AS Pre_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt_Etc,0) AS Pre_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt,0) AS Pre_Market_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt_Etc,0) AS Pre_Market_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt,0) AS Pre_Tmoney_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS Pre_Tmoney_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(A.Pre_DATA_GUBUN,'A010')	AS	Pre_DATA_GUBUN "
	sDef = sDef & " FROM	TB6008 B"
	sDef = sDef & " 		LEFT OUTER JOIN TB6805 A"
	sDef = sDef & " 		ON A.COM_CODE = B.COM_CODE"	
	sDef = sDef & " 		AND A.EMP_NO = B.EMP_NO"
	sDef = sDef & " 		AND A.BASE_YEAR = B.BASE_YEAR"	
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	B.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	B.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	B.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A010') = 'A010'"
	sDef = sDef & " AND B.NUM=0"
	sDef = sDef & "	ORDER BY A.E_FILE_YN"
	sDef = sDef & "			,A.APPLY_YN"
	sDef = sDef & "			,A.TAX_DEDU_NUM"
'Response.write sdef
'Response.end'
	If Display_OffType = "N" AND PRINT_YN = "N" Then

'여기에서 작업됨
		call BoraDetailSheetGen	(sDef, BoraInit, 30, 6)    
	ELSE
		'call BoraLISTSheet(sDef, BoraInit, 10, 3)
		call BoraDetailSheetGen(sDef, BoraInit, 10, 6)
	END IF
%>
</DIV>
<div align="center" ID="S3">
<%
'김용일 작성 전년도 신용카드 메인쿼리
	sDef = ""
	sDef = sDef & " SELECT "
	sDef = sDef & " B.COM_CODE AS COM_CODE  "
	sDef = sDef & " ,B.EMP_NO AS EMP_NO "
	sDef = sDef & " ,B.BASE_YEAR AS BASE_YEAR "
	sDef = sDef & " ,ISNULL(A.IDX,'2') AS IDX "
	sDef = sDef & "  ,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010') AS JUMIN_NO  "
	'sDef = sDef & " ,CASE WHEN ISNULL(B.JUMIN_NO,0) = 0 THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END AS K_NAME "
	sDef = sDef & " ,isnull(B.K_NAME,'') AS K_NAME "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) + ISNULL(Pre_Market_Tot_Amt,0) + ISNULL(Pre_Tmoney_Tot_Amt,0) -  ISNULL(Pre_Tot_Amt_Etc,0) - ISNULL(Pre_Market_Tot_Amt_Etc,0) - ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS PRE_TOTAL_AMT "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) AS Pre_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt_Etc,0) AS Pre_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt,0) AS Pre_Market_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt_Etc,0) AS Pre_Market_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt,0) AS Pre_Tmoney_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS Pre_Tmoney_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(A.Pre_DATA_GUBUN,'A020')	AS	Pre_DATA_GUBUN "
	sDef = sDef & " FROM	TB6008 B"
	sDef = sDef & " 		LEFT OUTER JOIN TB6805 A"
	sDef = sDef & " 		ON A.COM_CODE = B.COM_CODE"	
	sDef = sDef & " 		AND A.EMP_NO = B.EMP_NO"
	sDef = sDef & " 		AND A.BASE_YEAR = B.BASE_YEAR"	
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	B.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	B.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	B.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A020') = 'A020'"
	sDef = sDef & " AND B.NUM=0"
	sDef = sDef & "	ORDER BY A.E_FILE_YN"
	sDef = sDef & "			,A.APPLY_YN"
	sDef = sDef & "			,A.TAX_DEDU_NUM"

	If Display_OffType = "N" AND PRINT_YN = "N" Then

'여기에서 작업됨
		call BoraDetailSheetGen4(sDef, BoraInit, 30, 7)    
	ELSE
		'call BoraLISTSheet4(sDef, BoraInit, 10, 4)
		call BoraDetailSheetGen4(sDef, BoraInit, 10, 7)
	END IF


%>
</div>
<div align="center" ID="S3">
<%
'김용일 작성 전년도 신용카드 메인쿼리
	sDef = ""
	sDef = sDef & " SELECT "
	sDef = sDef & " B.COM_CODE AS COM_CODE  "
	sDef = sDef & " ,B.EMP_NO AS EMP_NO "
	sDef = sDef & " ,B.BASE_YEAR AS BASE_YEAR "
	sDef = sDef & " ,ISNULL(A.IDX,'3') AS IDX "
	sDef = sDef & "  ,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010') AS JUMIN_NO  "
	'sDef = sDef & " ,CASE WHEN ISNULL(B.JUMIN_NO,0) = 0 THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END AS K_NAME "
	sDef = sDef & " ,isnull(B.K_NAME,'') AS K_NAME "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) + ISNULL(Pre_Market_Tot_Amt,0) + ISNULL(Pre_Tmoney_Tot_Amt,0) -  ISNULL(Pre_Tot_Amt_Etc,0) - ISNULL(Pre_Market_Tot_Amt_Etc,0) - ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS PRE_TOTAL_AMT "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt,0) AS Pre_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tot_Amt_Etc,0) AS Pre_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt,0) AS Pre_Market_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Market_Tot_Amt_Etc,0) AS Pre_Market_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt,0) AS Pre_Tmoney_Tot_Amt "
	sDef = sDef & " ,  ISNULL(Pre_Tmoney_Tot_Amt_Etc,0) AS Pre_Tmoney_Tot_Amt_Etc "
	sDef = sDef & " ,  ISNULL(A.Pre_DATA_GUBUN,'A030')	AS	Pre_DATA_GUBUN "
	sDef = sDef & " FROM	TB6008 B"
	sDef = sDef & " 		LEFT OUTER JOIN TB6805 A"
	sDef = sDef & " 		ON A.COM_CODE = B.COM_CODE"	
	sDef = sDef & " 		AND A.EMP_NO = B.EMP_NO"
	sDef = sDef & " 		AND A.BASE_YEAR = B.BASE_YEAR"	
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	B.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	B.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	B.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A030') = 'A030'"
	sDef = sDef & " AND B.NUM=0"
	sDef = sDef & "	ORDER BY A.E_FILE_YN"
	sDef = sDef & "			,A.APPLY_YN"
	sDef = sDef & "			,A.TAX_DEDU_NUM"

	If Display_OffType = "N" AND PRINT_YN = "N" Then

'여기에서 작업됨
		call BoraDetailSheetGen4(sDef, BoraInit, 30, 8)    
	ELSE
		'call BoraLISTSheet4(sDef, BoraInit, 10, 5)
		call BoraDetailSheetGen4(sDef, BoraInit, 10, 8)
	END IF


%>
</DIV>
<!--근로자 본인 전년도 사용분 시작 끝-->

<table class="BORABUTTONTABLE">	
	<tr>
		<td align="left">
			<font color="black"><b> << 당해년도 사용분 >> </b><br></font>					
		</td>
	</tr>	
</table>
<div align="center" ID="S2">
<%	
	sDef = ""		
	sDef = sDef & " SELECT"
	sDef = sDef & "			 A.COM_CODE 															AS COM_CODE				"
	sDef = sDef & "			,A.EMP_NO 																AS EMP_NO				"
	sDef = sDef & "			,A.BASE_YEAR 															AS BASE_YEAR			"
	sDef = sDef & "			,A.IDX 																		AS IDX					"		
	sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010')  						AS JUMIN_NO				"
	sDef = sDef & "			,CASE WHEN ISNULL(B.JUMIN_NO,'') = '' THEN ISNULL(A.TAX_DEDU_NAME,'')"	
	sDef = sDef & "			  	  ELSE ISNULL(B.K_NAME,'')"
	sDef = sDef & "			 END 																		AS K_NAME				"

	sDef = sDef & "			,ISNULL(A.CREDIT_CARD1,0)"
	sDef = sDef & "			+ISNULL(A.CREDIT_CARD2,0)"
	sDef = sDef & "			+ISNULL(A.CREDIT_CARD3,0)"
	sDef = sDef & "			+ISNULL(A.CREDIT_CARD5,0)"
	sDef = sDef & "			+ISNULL(A.CREDIT_CARD10,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD1_EXC_1,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD1_EXC_2,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD2_EXC_1,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD2_EXC_2,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD3_EXC_1,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD3_EXC_2,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD5_EXC_1,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD5_EXC_2,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD10_EXC_1,0)"
	sDef = sDef & "			-ISNULL(A.CREDIT_CARD10_EXC_2,0) 							AS TOTAL_AMT			"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD1,0) 										AS CREDIT_CARD1			"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD1_EXC_1,0) 							AS CREDIT_CARD1_EXC_1	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD1_EXC_2,0) 							AS CREDIT_CARD1_EXC_2	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD2,0) 										AS CREDIT_CARD2			"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD2_EXC_1,0) 							AS CREDIT_CARD2_EXC_1	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD2_EXC_2,0) 							AS CREDIT_CARD2_EXC_2	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD3,0) 										AS CREDIT_CARD3			"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD3_EXC_1,0) 							AS CREDIT_CARD3_EXC_1	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD3_EXC_2,0) 							AS CREDIT_CARD3_EXC_2	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD5,0) 										AS CREDIT_CARD5			"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD5_EXC_1,0) 							AS CREDIT_CARD5_EXC_1	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD5_EXC_2,0) 							AS CREDIT_CARD5_EXC_2	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD10,0) 										AS CREDIT_CARD10			"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD10_EXC_1,0) 							AS CREDIT_CARD10_EXC_1	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD10_EXC_2,0) 							AS CREDIT_CARD10_EXC_2	"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD4,0) 										AS CREDIT_CARD4			"
	sDef = sDef & "			,ISNULL(A.CREDIT_CARD6,0)										AS CREDIT_CARD6			"

	sDef = sDef & "			,A.TAX_DEDU_NUM													AS TAX_DEDU_NUM			"				
	sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')												AS E_FILE_YN			"				
	sDef = sDef & "			,ISNULL(A.APPLY_YN,'')												AS APPLY_YN				"
	sDef = sDef & "			,ISNULL(A.E_FILE_TYPE ,'')											AS E_FILE_TYPE 			"		
	sDef = sDef & "			,ISNULL(B.RELATION,'')												AS RELATION				"		
	sDef = sDef & "			,ISNULL(B.BASIC,'')													AS BASIC				"				

	If Display_OffType = "N" AND PRINT_YN = "N" Then
		sDef = sDef & "			,ISNULL(A.NTS_DATA_GUBUN,'') 							AS NTS_DATA_GUBUN		"	
		sDef = sDef & "			,ISNULL(A.NTS_DATA_GUBUN1,'') 							AS NTS_DATA_GUBUN1		"				
		sDef = sDef & "			,ISNULL(A.DATA_GUBUN,'')										AS DATA_GUBUN			"
	Else
		sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','132',A.NTS_DATA_GUBUN) 					AS NTS_DATA_GUBUN 		"	 
		sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','132',A.NTS_DATA_GUBUN1) 				AS NTS_DATA_GUBUN1 		" 			
		sDef = sDef & "			,CASE WHEN A.DATA_GUBUN = 'A010' THEN '신용카드' "
		sDef = sDef & "			WHEN A.DATA_GUBUN = 'A020' THEN '직불 선불카드' "
		sDef = sDef & "			WHEN A.DATA_GUBUN = 'A030' THEN '현금영수증' "
		'sDef = sDef & "			WHEN A.DATA_GUBUN = 'A050' THEN '신용카드 대중교통' "
		'sDef = sDef & "			WHEN A.DATA_GUBUN = 'A040' THEN '직불 선불카드 대중교통' "
		sDef = sDef & "			ELSE '' END AS DATA_GUBUN "
	End If	

	sDef = sDef & " FROM	TB6023 A"
	SDEF = SDEF & " 		LEFT OUTER JOIN TB6008 B"
	SDEF = SDEF & " 		ON A.COM_CODE = B.COM_CODE"	
	SDEF = SDEF & " 		AND A.EMP_NO = B.EMP_NO"
	SDEF = SDEF & " 		AND A.BASE_YEAR = B.BASE_YEAR"	
	SDEF = SDEF & " 		AND A.TAX_DEDU_NUM = B.NUM"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	ORDER BY A.E_FILE_YN"
	sDef = sDef & "			,A.APPLY_YN"
	sDef = sDef & "			,A.TAX_DEDU_NUM"
	If Display_OffType = "N" AND PRINT_YN = "N" Then
'Response.write sDef
'Response.end
'여기에서 작업됨
		call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)    
	ELSE
		call BoraLISTSheet(sDef, BoraInit, 10, 2)
	END IF
%>
</div>

<%	If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>
<BR>
<div CLASS="BUTTON_DIV">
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
</div>	
<%	END IF %>
<BR>
<div align="left" ID="S1">
<TABLE border=0>
	<TR>
		<TD  style="font-size:13px;font-weight:bold;color:blue"><%=BoraGetTag(Rs,"RMK",1)%></TD>
	</TR>
</TABLE>
</div>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>


