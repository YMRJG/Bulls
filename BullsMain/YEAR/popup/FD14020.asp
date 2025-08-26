<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>종전근무지등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<%
	'20141224 정산타입별 가져오기위하여 추가
	Dim Serv_Type

	Dim IDX	,TMPINIT, COM_CODE,	EMP_NO,	BASE_YEAR,	SER
	Dim MasterPass_YN
	
'=============================회사코드가져오기===========================	
	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

'=============================사번가져오기===============================
	EMP_NO = BoraGetValue(BoraInit, "EMP_NO") 

	IF EMP_NO = "" Then
		EMP_NO = Request("EMP_NO") 
	END IF

'=============================기준년도가져오기===========================
	BASE_YEAR = BoraGetValue(BoraInit, "BASE_YEAR") 	

	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF
	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2014"
	END IF	

'=============================일련번호가져오기===========================	
	SER	= BoraGetValue(Borainit, "SER")
	
	Dim DISPLAY_OFFTYPE,	Inout_Gubun3
	
	sDef = ""
	sDef = sDef & " Select 									"
	sDef = sDef & "			IsNull(Inout_Gubun3,'')		as	Inout_Gubun3				"
	sDef = sDef & " From 	TB2001							"
	sDef = sDef & " Where 	1=1								"
	sDef = sDef & "	And		Com_Code = '" & Com_Code & "' 	"
	sDef = sDef & "	And 	Emp_No = '" & Emp_No & "'		"

	Set Rs = Dbcon.Execute (sDef)
	
	If Not Rs.BOF or Not Rs.EOF Then		
		Inout_Gubun3 = Rs(0)		
	Else 	
		Inout_Gubun3 = ""
	End If 	
	
	Set Rs = Nothing
	'Response.write "**" & Inout_Gubun3
	If Com_Code = "P360" Then
		If (Session("Login_Pwd") = "MD1100" Or Session("Login_Pwd") = "MD1200" Or Session("Login_Pwd") = "MD1300" Or Session("Login_Pwd") = "MD1400" Or Session("Login_Pwd") = "MD1500" Or Session("Login_Pwd") = "MD1600" Or Session("Login_Pwd") = "MD1700" Or Session("Login_Pwd") = "MD1800" Or Session("Login_Pwd") = "MD1900" Or Session("Login_Pwd") = "MD2000" Or Session("Login_Pwd") = "MD2100" Or Session("Login_Pwd") = "MD2200" Or Session("Login_Pwd") = "MD2300") Then
			MasterPass_YN = "Yes"
		Else
			MasterPass_YN = "No"
		End If
	End If

'================== 타입 가져오기 ======================================
	SDEF = ""
	SDEF = SDEF & " SELECT"
	SDEF = SDEF & " 			 ISNULL(A.YEAR_CALCU_TYPE,'A030')			AS	YearAcc_Type"
	SDEF = SDEF & " FROM		TB2001 A"
	SDEF = SDEF & " WHERE		1=1"
	SDEF = SDEF & " AND 		A.COM_CODE = '"& COM_CODE &"' "
	SDEF = SDEF & " AND			A.EMP_NO = '"& EMP_NO &"'	 "
	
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
%>
<script language="JavaScript">
function afterSendData(){
	Jump('FD14019');
	return;
}

function afterDeleteData(){	
	Jump('FD14019');
	return;
}

function JIBANG_CALCU() {
document.getElementById("S1_OLD_JUMIN_TAX").value=setComma(eval(replaceComma(getValue("S1_OLD_INCOME_TAX"))) / 10);
}

function beforeSendData(){
//=======================================사업자번호 체크==============================================
	var Old_Cust_Code = getValue("S1_OLD_CUST_CODE")

	if(Regi_Check(Old_Cust_Code) == false){
		alert("사업자등록번호에 오류가 발생하였습니다\n정확한 사업자등록번호를 입력하시기 바랍니다.");
		document.getElementById("S1_OLD_CUST_CODE").focus();
		return;
	}

//=======================================소득금액 체크================================================
	var Old_All_Amt = getValue("S1_OLD_ALL_AMT")
	
	if (Old_All_Amt == 0){
		alert("소득금액을 입력하여 주시기 바랍니다.");
		document.getElementById("S1_OLD_ALL_PAY").focus();
		return;	
	}
	
//=======================================국외근로비과세 타입체크=======================================
	var Old_Frgn_Tf_Amt 	= getValue("S1_OLD_FRGN_TF_AMT")
	var Old_Abroad_Tf_Type	= getValue("S1_OLD_ABROAD_TF_TYPE")
	
	if ( (Old_Frgn_Tf_Amt != 0)&&(Old_Abroad_Tf_Type == "") ){
		alert("국외근로비과세 타입을 입력하여 주시기 바랍니다.");
		document.getElementById("S1_OLD_ABROAD_TF_TYPE").focus();
		return;	
	}
	
//=======================================귀속시작/종료일체크===========================================
	var Base_Year 		= getValue("S1_BASE_YEAR").substring(0,4);
	var Old_Start_Date 	= getValue("S1_OLD_START_DATE")
	var Old_End_Date 	= getValue("S1_OLD_END_DATE")
	var Old_Start_Year 	= Old_Start_Date.substring(0,4)
	var Old_End_Year 	= Old_End_Date.substring(0,4)

	if ( Old_Start_Year != Base_Year ){
		alert("귀속시작일은 "+ Base_Year +"-01-01부터 입력해 주십시요.");
		document.getElementById("S1_OLD_START_DATE").focus();
		return;
	}
	
	if ( Old_End_Year != Base_Year ){
		alert("귀속종료일은 "+ Base_Year +"-01-01부터 입력해 주십시요.");
		document.getElementById("S1_OLD_END_DATE").focus();
		return;
	}
	
	if ( Old_Start_Date >= Old_End_Date ){
		alert("귀속시작일을 귀속종료일 이전으로 입력해 주십시요.");
		document.getElementById("S1_OLD_START_DATE").focus();
		return;
	}

//=======================================감면기간시작/종료일체크=======================================
	var Base_Year 			= getValue("S1_BASE_YEAR").substring(0,4);
	var Old_Rd_ApplyDate 	= getValue("S1_OLD_RD_APPLYDATE")
	var Old_Rd_EndDate 		= getValue("S1_OLD_RD_ENDDATE")
	var Old_Rd_ApplyYear 	= Old_Rd_ApplyDate.substring(0,4)
	var Old_Rd_EndYear 		= Old_Rd_EndDate.substring(0,4)

	if ( (Old_Rd_ApplyDate != "")&&(Old_Rd_ApplyYear != Base_Year) ){
		alert("감면기간시작일은 "+ Base_Year +"-01-01부터 입력해 주십시요.");
		document.getElementById("S1_OLD_RD_APPLYDATE").focus();
		return;
	}
	
	if ( (Old_Rd_EndDate != "")&&(Old_Rd_EndYear != Base_Year) ){
		alert("감면기간종료일은 "+ Base_Year +"-01-01부터 입력해 주십시요.");
		document.getElementById("S1_OLD_RD_ENDDATE").focus();
		return;
	}
	
	if ( (Old_Rd_ApplyDate == "")&&(Old_Rd_EndDate != "") ){
		alert("감면기간시작일을 입력해 주십시요.");
		document.getElementById("S1_OLD_RD_APPLYDATE").focus();
		return;
	}
	
	if ( (Old_Rd_ApplyDate != "")&&(Old_Rd_EndDate == "") ){
		alert("감면기간종료일을 입력해 주십시요.");
		document.getElementById("S1_OLD_RD_ENDDATE").focus();
		return;
	}
	
	if ( (Old_Rd_ApplyDate != "")&&(Old_Rd_EndDate != "")&&(Old_Rd_ApplyDate >= Old_Rd_EndDate) ){
		alert("감면기간시작일을 감면기간종료일 이전으로 입력해 주십시요.");
		document.getElementById("S1_OLD_RD_APPLYDATE").focus();
		return;
	}

	/*
	연구활동비과세 : 240만원
	국외근로비과세 : 1200만원/1800만원
	야간근로수당비과세 : 240만원
	출산보육수당비과세 : 120만원
	*/
	var Old_Abroad_Tf_Type 	= getValue("S1_OLD_ABROAD_TF_TYPE");	
	var Old_Rd_Tf_Amt 		= eval(replaceComma(getValue("S1_OLD_RD_TF_AMT")));
	var Old_Frgn_Tf_Amt 	= eval(replaceComma(getValue("S1_OLD_FRGN_TF_AMT")));
	var Old_Wrk_Tf_Amt		= eval(replaceComma(getValue("S1_OLD_WRK_TF_AMT")));
	var Old_Upbring_Tf_Amt 	= eval(replaceComma(getValue("S1_OLD_UPBRING_TF_AMT")));
	var Old_Income_Tax		= eval(replaceComma(getValue("S1_OLD_INCOME_TAX")));
	var Old_Jumin_Tax			= eval(replaceComma(getValue("S1_OLD_JUMIN_TAX")));
	var OLD_K_ANNUITY 		= eval(replaceComma(getValue("S1_OLD_K_ANNUITY")));
	var OLD_INSU_AMT 		= eval(replaceComma(getValue("S1_OLD_INSU_AMT")));
	var OLD_HIRE_INSUR 		= eval(replaceComma(getValue("S1_OLD_HIRE_INSUR")));
	var OLD_RD_TF_TYPE 		= getValue("S1_OLD_RD_TF_TYPE");
	
	var OLD_ALL_PAY 			= eval(replaceComma(getValue("S1_OLD_ALL_PAY")));
	var OLD_ALL_BONUS			= eval(replaceComma(getValue("S1_OLD_ALL_BONUS")));
	var OLD_ALLOW_BONUS		= eval(replaceComma(getValue("S1_OLD_ALLOW_BONUS")));
	var OLD_STOCK_OPTION	= eval(replaceComma(getValue("S1_OLD_STOCK_OPTION")));
	var OLD_ESOA_INCOME		= eval(replaceComma(getValue("S1_OLD_ESOA_INCOME")));
	var OLD_EXEC_EXCEED_AMT	= eval(replaceComma(getValue("S1_OLD_EXEC_EXCEED_AMT")));
	//var OLD_FRGN_WRK_TF_AMT 		= eval(replaceComma(getValue("S1_OLD_FRGN_WRK_TF_AMT")));
	var OLD_SCHOOL_TF_AMT = eval(replaceComma(getValue("S1_OLD_SCHOOL_TF_AMT")));
	var OLD_TAX_FREE			= eval(replaceComma(getValue("S1_OLD_TAX_FREE")));
	var OLD_HOME_TRANS_AMT = eval(replaceComma(getValue("S1_OLD_HOME_TRANS_AMT")));
	var OLD_TRAINING_AMT = eval(replaceComma(getValue("S1_OLD_TRAINING_AMT")));
	var OLD_LONGTERM_CARE_AMT		= eval(replaceComma(getValue("S1_OLD_LONGTERM_CARE_AMT")));
	var OLD_AFDC 					= eval(replaceComma(getValue("S1_OLD_AFDC")));
	var OLD_DONATION6 		= eval(replaceComma(getValue("S1_OLD_DONATION6")));
	
	if (OLD_HOME_TRANS_AMT > 2400000){
		alert("이주수당 비과세 금액은 연240만원을 넘을 수 없습니다.");
		document.getElementById("S1_OLD_HOME_TRANS_AMT").focus();	
		return;
	}
	
	if (Old_Rd_Tf_Amt > 2400000){
		alert("연구활동비과세 금액은 연240만원을 넘을 수 없습니다.");
		document.getElementById("S1_OLD_RD_TF_AMT").focus();	
		return;
	}
	
	if ((Old_Rd_Tf_Amt > 0) && (OLD_RD_TF_TYPE == "")) {
		alert("연구비과세구분을 선택하십시요.");
		document.getElementById("S1_OLD_RD_TF_TYPE").focus();	
		return;
	}
	
	if (Old_Abroad_Tf_Type != ""){	
		if ( (Old_Abroad_Tf_Type == "M01")&&(Old_Frgn_Tf_Amt > 12000000) ){
			alert("국외근로비과세 금액은 연1200만원을 넘을 수 없습니다.");
			document.getElementById("S1_OLD_FRGN_TF_AMT").focus();	
			return;
		}
		
		if ( (Old_Abroad_Tf_Type == "M02")&&(Old_Frgn_Tf_Amt > 24000000) ){
			alert("국외근로비과세 금액은 연2400만원을 넘을 수 없습니다.");
			document.getElementById("S1_OLD_FRGN_TF_AMT").focus();	
			return;
		}
		
		if ( (Old_Abroad_Tf_Type == "M03")&&(Old_Frgn_Tf_Amt > 36000000) ){
			alert("국외근로비과세 금액은 연3600만원을 넘을 수 없습니다.");
			document.getElementById("S1_OLD_FRGN_TF_AMT").focus();	
			return;
		}
	}	
	
	if (Old_Wrk_Tf_Amt > 2400000){
		alert("야간근로수당비과세 금액은 연240만원을 넘을 수 없습니다.");
		document.getElementById("S1_OLD_WRK_TF_AMT").focus();	
		return;
	}
	
	if (Old_Upbring_Tf_Amt > 1200000){
		alert("출산보육수당비과세 금액은 연120만원을 넘을 수 없습니다.");
		document.getElementById("S1_OLD_UPBRING_TF_AMT").focus();	
		return;
	}
	
	if (OLD_ALL_PAY < 0) {
		alert("급여총액은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_ALL_PAY").focus();
		return;
	}
	
	if (OLD_ALL_BONUS < 0) {
		alert("상여총액은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_ALL_BONUS").focus();
		return;
	}
	
	if (OLD_ALLOW_BONUS < 0) {
		alert("인정상여는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_ALLOW_BONUS").focus();
		return;
	}
	
	if (OLD_STOCK_OPTION < 0) {
		alert("주식매수는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_STOCK_OPTION").focus();
		return;
	}
	
	if (OLD_ESOA_INCOME < 0) {
		alert("우리사주조합인출금은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_ESOA_INCOME").focus();
		return;
	}
	
	if (OLD_EXEC_EXCEED_AMT < 0) {
		alert("임원퇴직소득금액 한도초과액은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_EXEC_EXCEED_AMT").focus();
		return;
	}
	
	if (Old_Rd_Tf_Amt < 0) {
		alert("연구활동비는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_Rd_Tf_Amt").focus();
		return;
	}
	
	if (Old_Frgn_Tf_Amt < 0) {
		alert("국외근로는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_Old_Frgn_Tf_Amt").focus();
		return;
	}
	
	if (Old_Wrk_Tf_Amt < 0) {
		alert("야간근로수당은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_Old_Wrk_Tf_Amt").focus();
		return;
	}	
	
	if (Old_Upbring_Tf_Amt < 0) {
		alert("출산보육수당은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_Old_Upbring_Tf_Amt").focus();
		return;
	}
	
	//if (OLD_FRGN_WRK_TF_AMT < 0) {
	//	alert("외국인근로자는 마이너스를 입력할 수 없습니다");
	//	document.getElementById("S1_OLD_FRGN_WRK_TF_AMT").focus();
	//	return;
	//}
	
	if (OLD_SCHOOL_TF_AMT < 0) {
		alert("학자금비과세는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_SCHOOL_TF_AMT").focus();
		return;
	}

	if (OLD_TAX_FREE < 0) {
		alert("기타비과세는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_TAX_FREE").focus();
		return;
	}
	
	if (OLD_HOME_TRANS_AMT < 0) {
		alert("이주수당은 마이너스를 입력할 수 없습니다");
		document.getElementById("OLD_HOME_TRANS_AMT").focus();
		return;
	}
	
	if (OLD_TRAINING_AMT < 0) {
		alert("수련보조수당은 마이너스를 입력할 수 없습니다");
		document.getElementById("OLD_TRAINING_AMT").focus();
		return;
	}
	
	if (OLD_K_ANNUITY < 0) {
		alert("국민연금은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_K_ANNUITY").focus();
		return;
	}
	
	if (OLD_INSU_AMT < 0) {
		alert("건강보험료는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_INSU_AMT").focus();
		return;
	}
	
	if (OLD_HIRE_INSUR < 0) {
		alert("고용보험료는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_HIRE_INSUR").focus();
		return;
	}
	
	if (OLD_LONGTERM_CARE_AMT < 0) {
		alert("장기요양보험료는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_LONGTERM_CARE_AMT").focus();
		return;
	}
	
	if (Old_Income_Tax < 0) {
		alert("결정소득세는 마이너스는 입력할 수 없습니다");
		document.getElementById("S1_OLD_INCOME_TAX").focus();
		return;
	}
   
	if (Old_Jumin_Tax < 0) {
		alert("결정지방소득세는 마이너스는 입력할 수 없습니다");
		document.getElementById("S1_OLD_JUMIN_TAX").focus();
		return;
	}
	
	if (OLD_AFDC < 0) {
		alert("결정농어촌세는 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_AFDC").focus();
		return;
	}
	
	if (OLD_DONATION6 < 0) {
		alert("기부금은 마이너스를 입력할 수 없습니다");
		document.getElementById("S1_OLD_DONATION6").focus();
		return;
	}

	if (Old_Income_Tax > 0 && (Old_Jumin_Tax == 0 ||getValue("S1_OLD_JUMIN_TAX") == "")) {
		alert("결정소득세 금액이 0보다 큰 경우 결정지방소득세를 입력하셔야 합니다.");
		document.getElementById("S1_OLD_JUMIN_TAX").focus();
		return;
	}
	
	if (Old_Jumin_Tax > 0 && (Old_Income_Tax == 0 ||getValue("S1_OLD_INCOME_TAX") == "")) {
		alert("결정지방소득세 금액이 0보다 큰 경우 결정소득세를 입력하셔야 합니다.");
		document.getElementById("S1_OLD_INCOME_TAX").focus();
		return;
	}
	
	if ( Old_Income_Tax > 0 && ((Old_Income_Tax * 0.095) > Old_Jumin_Tax || (Old_Income_Tax * 0.105) < Old_Jumin_Tax) ) {
		alert("주민세 입력값이 결정소득세의 10%에 해당하지 않습니다. 재확인 바랍니다.");
		document.getElementById("S1_OLD_JUMIN_TAX").focus();
		return;
	}
	
	var BoraData = new DataDictionary("G_FD11020_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));			
	BoraData.addPara("OLD_CUST_CODE",getValue("S1_OLD_CUST_CODE"));
	var DataValue = SelectData(BoraData);
	
	var CustCodeCnt = SelectValue(DataValue,"CNT");
	
	if (( getValue("S1_BORA_MODE") == "INS") && (CustCodeCnt >= 1 )) {
		alert("동일한 사업자등록번호의 종전근무지 입력 내역이 있습니다. 입력 사항을 재확인 바랍니다.");
	}
	
	return true;
}

//=======================================천단위 콤마찍기================================================
function setComma(num){	
	var returnVal = String(num);

	while(returnVal.match(/^(-?\d+)(\d{3})/)){	
		returnVal = returnVal.replace(/^(-?\d+)(\d{3})/,'$1,$2');		
	}
	
	return returnVal;
}

//=======================================천단위 콤마제거================================================
function replaceComma(num){
	var returnNum = num
	
	if (returnNum != ""){
		for(i=0; i<(returnNum .length); i++) { 
		 	returnNum = ""+returnNum.replace(",","")+""; 
		 }
	}

	return returnNum;		 
}

//=======================================총계 구하기===================================================
function Calcu_All_Amt(){
	var amt=new Array()

	amt[0] = getValue("S1_OLD_ALL_PAY");
	amt[1] = getValue("S1_OLD_ALL_BONUS");
	amt[2] = getValue("S1_OLD_ALLOW_BONUS");
	amt[3] = getValue("S1_OLD_STOCK_OPTION");
	amt[4] = getValue("S1_OLD_ESOA_INCOME");
	amt[5] = getValue("S1_OLD_EXEC_EXCEED_AMT");
	
	var old_all_amt = 0;
	
	for (j=0; j<6; j++) {	
		amt_tmp = amt[j]
						
		if (amt_tmp == "") {	
			amt_tmp = 0 			
		}else{
			amt_tmp = replaceComma(amt_tmp);
		}
		
		old_all_amt = eval(parseInt(old_all_amt))+eval(parseInt(amt_tmp))
	}
	
	old_all_amt = setComma(old_all_amt);

	setValue("S1_OLD_ALL_AMT",old_all_amt); 

	return; 	
}

//=======================================하이픈제거====================================================
function REMOVEHYPEN(el){
	var strNo = el.value;

	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}
	
	el.value = strNo;
	el.select();
}

//=======================================하이픈추가====================================================
function ADDHYPEN(el){
	var knd;
	var strNo = el.value;

	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}

	if(strNo.length==0){
		return;
	}

	strNo = strNo.substring(0,3) + "-" + strNo.substring(3,5) + "-" + strNo.substring(5,10);

	el.value = strNo;
}

//=======================================사업자등록번호 체크===========================================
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

//=======================================본판업데이트===========================================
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
	<%' If Inout_Gubun3 <> "A002"  then %>	
		document.getElementById("S1_OLD_RD_APPLYDATE").readOnly = true;
		document.getElementById("S1_OLD_RD_ENDDATE").readOnly = true;			
		
		document.getElementById("S1_OLD_RD_APPLYDATE").style.background = "#C0C0C0";
		document.getElementById("S1_OLD_RD_ENDDATE").style.background = "#C0C0C0";	
	<%' End If %>
}

function windowViewerSet(No){
	// 팝업창에 열려야할 프로그램 ID 
	var BoraData = new DataDictionary("FD14130");
	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);

	BoraData.addPara("BASE_YEAR", getValue("S1_BASE_YEAR"));
	BoraData.addPara("EMP_NO", getValue("S1_EMP_NO"));
	BoraData.addPara("COM_NAME", getValue("S1_OLD_CUST_NAME"));
	BoraData.addPara("REGI_NO", getValue("S1_OLD_CUST_CODE"));
	BoraData.addPara("SER", getValue("S1_SER"));

	BoraData.addSheetWidth("800");
	BoraData.addSheetHeight("450");

	return BoraData;
}	
	
function WINOPEN(){
	OpenNewWindow(3);
}
</script>
</head>
<%
	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,isnull(A.PRINT_YN,'N') as PRINT_YN"
	sDef = sDef & "			,ISNULL(B.SERV_TYPE,'')		AS	SERV_TYPE		"
	sDef = sDef & " FROM 	ASP_COMMON.DBO.TB7001 b "
	sDef = sDef & " 		left outer JOIN tb6006 a "
	sDef = sDef & " 	ON	A.COM_CODE = B.COM_CODE and a.emp_no='"& Emp_No &"' AND	A.BASE_YEAR = '"& Base_Year &"'"
	sDef = sDef & " WHERE 	1=1 "
	sDef = sDef & "		AND	b.COM_CODE = '" & Com_Code & "'"
	
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		SERV_TYPE = Rs("SERV_TYPE")
	Else
		DISPLAY_OFFTYPE = "N" '20140115 전진우 Y에서 N으로 수정
	End If
	
	Rs.Close

	IF LEN(BASE_YEAR) = "7" THEN	
		DISPLAY_OFFTYPE = "N"	
	END IF
	
	sDef = ""                              
	sDef = sDef & " SELECT 							"
	sDef = sDef & " 	 COUNT(*) As Cnt			"
	sDef = sDef & " FROM 							"
	sDef = sDef & " 	TB6037 A					"
	sDef = sDef & " WHERE 							"
	sDef = sDef & " 	1 = 1						"
	sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'	"
	sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'		"
	sDef = sDef & " 	AND A.BASE_YEAR = '"& BASE_YEAR &"'	"
	
	Set Rs = DbCon.Execute(sDef)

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
	sDef = sDef & " FROM 	TB6033 													"
	sDef = sDef & " WHERE 	1=1														"
	sDef = sDef & "	AND		COM_CODE = '" & Com_Code & "' 							"
	sDef = sDef & "	AND 	BASE_YEAR = '" & Base_Year & "' 						"
	sDef = sDef & "	AND 	EMP_NO = '" & Emp_No & "'								"
	
	Set Rs = Dbcon.Execute (sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
	End If 
	
	Rs.Close 	

'=============================데이타가져오기=============================	
	If SER = "" Then
		sDef = ""                              
		sDef = sDef & " SELECT	 								"
		sDef = sDef & "		 ''					AS BORA_CONFIRM	"
		sDef = sDef & "		,''					AS BORA_MODE	"
		sDef = sDef & "		,1					AS BORA_SER		"
		sDef = sDef & "		,'0'				AS SER			"	
		sDef = sDef & "		,'"& COM_CODE &"'	AS COM_CODE		"
		sDef = sDef & "		,'"& BASE_YEAR &"'	AS BASE_YEAR	"
		sDef = sDef & "		,'"& EMP_NO &"'		AS EMP_NO		"
		sDef = sDef & "	,DBO.F_GETKNAME('"& COM_CODE &"','"& EMP_NO &"') AS K_NAME"	
		sDef = sDef & "		,''		AS OLD_AUTO_SELECT	"		
	Else	
		SER = cDbl(SER)

		sDef = ""                              
		sDef = sDef & " SELECT									"
		sDef = sDef & " 	 ''			AS BORA_CONFIRM			"
		sDef = sDef & "		,'SEL'		AS BORA_MODE			"
		sDef = sDef & "		,1			AS BORA_SER				"
		sDef = sDef & "		,A.COM_CODE							"
		sDef = sDef & "		,A.BASE_YEAR						"
		sDef = sDef & "		,A.EMP_NO							"
		sDef = sDef & "		,DBO.F_GETKNAME(A.COM_CODE,A.EMP_NO) AS K_NAME"
		sDef = sDef & "		,A.SER								"
		sDef = sDef & "		,ISNULL(A.OLD_CUST_CODE,'') 		AS OLD_CUST_CODE		"
		sDef = sDef & "		,ISNULL(A.OLD_CUST_NAME,'') 		AS OLD_CUST_NAME		"
		sDef = sDef & "		,ISNULL(A.OLD_START_DATE,'') 		AS OLD_START_DATE		"
		sDef = sDef & "		,ISNULL(A.OLD_END_DATE,'') 			AS OLD_END_DATE			"
		sDef = sDef & "		,ISNULL(A.OLD_ALL_PAY,0) 			AS OLD_ALL_PAY			"
		sDef = sDef & "		,ISNULL(A.OLD_ALL_BONUS,0) 			AS OLD_ALL_BONUS		"
		sDef = sDef & "		,ISNULL(A.OLD_ALLOW_BONUS,0) 		AS OLD_ALLOW_BONUS		"
		sDef = sDef & "		,ISNULL(A.OLD_STOCK_OPTION,0) 		AS OLD_STOCK_OPTION		"
		sDef = sDef & "		,ISNULL(A.OLD_ALL_AMT,0) 			AS OLD_ALL_AMT			"
		sDef = sDef & "		,ISNULL(A.OLD_TAX_FREE,0) 			AS OLD_TAX_FREE			"
		sDef = sDef & "		,ISNULL(A.OLD_WRK_TF_AMT,0) 		AS OLD_WRK_TF_AMT		"
		sDef = sDef & "		,ISNULL(A.OLD_FRGN_TF_AMT,0) 		AS OLD_FRGN_TF_AMT		"
		sDef = sDef & "		,ISNULL(A.OLD_RD_TF_AMT,0) 			AS OLD_RD_TF_AMT		"
		sDef = sDef & "		,ISNULL(A.OLD_K_ANNUITY,0) 			AS OLD_K_ANNUITY		"
		sDef = sDef & "		,ISNULL(A.OLD_INSU_AMT,0) 			AS OLD_INSU_AMT			"
		sDef = sDef & "		,ISNULL(A.OLD_INCOME_TAX,0) 		AS OLD_INCOME_TAX		"
		sDef = sDef & "		,ISNULL(A.OLD_JUMIN_TAX,0) 			AS OLD_JUMIN_TAX		"
		sDef = sDef & "		,ISNULL(A.OLD_AFDC,0) 				AS OLD_AFDC				"
		sDef = sDef & "		,ISNULL(A.OLD_UPBRING_TF_AMT,0) 	AS OLD_UPBRING_TF_AMT	"
'		sDef = sDef & "		,ISNULL(A.OLD_FRGN_WRK_TF_AMT,0)	AS OLD_FRGN_WRK_TF_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_HIRE_INSUR,0) 		AS OLD_HIRE_INSUR		"
		sDef = sDef & "		,ISNULL(A.OLD_RD_APPLYDATE,'') 		AS OLD_RD_APPLYDATE		"
		sDef = sDef & "		,ISNULL(A.OLD_RD_ENDDATE,'')		AS OLD_RD_ENDDATE		"
		sDef = sDef & "		,ISNULL(A.OLD_ESOA_INCOME,0) 		AS OLD_ESOA_INCOME		"
		sDef = sDef & "		,ISNULL(A.OLD_ABROAD_TF_TYPE,'')	AS OLD_ABROAD_TF_TYPE	"
		sDef = sDef & "		,ISNULL(A.OLD_DATA_TYPE,'') 		AS OLD_DATA_TYPE		"
		sDef = sDef & "		,ISNULL(A.OLD_EXEC_EXCEED_AMT,0)	AS OLD_EXEC_EXCEED_AMT "
		sDef = sDef & "		,ISNULL(A.OLD_DONATION6,0)			AS OLD_DONATION6		"
		sDef = sDef & "		,ISNULL(A.OLD_RD_TF_TYPE,'')		AS OLD_RD_TF_TYPE		"
		sDef = sDef & "		,ISNULL(A.OLD_SCHOOL_TF_AMT,0)		AS OLD_SCHOOL_TF_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_HOME_TRANS_AMT,0)		AS OLD_HOME_TRANS_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_TRAINING_AMT,0)		AS OLD_TRAINING_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_LONGTERM_CARE_AMT,0)	AS OLD_LONGTERM_CARE_AMT"
		sDef = sDef & "		,ISNULL(A.OLD_AUTO_SELECT,'')		AS OLD_AUTO_SELECT	"			
		sDef = sDef & " FROM									"
		sDef = sDef & " 	TB6037 A			 				"
		sDef = sDef & " WHERE									"
		sDef = sDef & " 	1 =1 								"
		sDef = sDef & " 	AND COM_CODE = '"& COM_CODE &"' 	"
		sDef = sDef & " 	AND BASE_YEAR = '"& BASE_YEAR &"' 	"
		sDef = sDef & " 	AND EMP_NO = '"& EMP_NO &"' 		"
		sDef = sDef & "		AND A.SER  = " & SER
	END IF
	
	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly 
%>   
<div style="display:NONE;">   
	<%=BoraGetTag(Rs,"BORA_SER",1)%>
	<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
	<%=BoraGetTag(Rs,"BORA_MODE",1) %>	
	<%=BoraGetTag(Rs,"COM_CODE",1)%>
	<%=BoraGetTag(Rs,"SER",1)%>
	<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
</div>
<body oncontextmenu='return false' ondragstart='return false' onselectstart='return false' onLoad="initializeScreen();">
<table width=528 border=0 cellpadding="0" cellspacing="0" height="79" style="border-collapse: collapse" bordercolor="#111111">
<form name="sform" method="post">
	<tr>
		<td bgcolor ="#FFFFFF" valign="middle" background ="../images/Label_M11.gif" width="529" height="59" align="right" style="padding-right:10px;">
			<table border="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" cellpadding="0" id="AutoNumber5" height="31" width=291>
			<%
				'(주)동성엔에스씨 자료실 보이지않게 처리 2006-12-08 송철수/진영섭  
				'(주)동성엔에스씨 자료실 보이게 변경 처리 2007-12-18 권철규/김상철          
				If Com_Code = "P3500" Then 
			%>
				<tr>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
				</tr>
				<tr>
					<td height="19"><% If YearAcc_Type = "A_Type" or  YearAcc_Type = "C_Type" Then %><a href="/FD11/FD11_YearBasicDataF.asp"><img border="0" src="../images/Label_M11_Sub1_OFF.gif"></a><% End If %></td>
					<!-- Q&A 숨긴다. 2010-12-15 권철규
					<td height="19"><a href="/FD11/Qna/FD11_List.asp"><img border="0" src="../images/Label_M11_Sub3_OFF.gif"></a></td>
					-->
					<td height="19"><img border="0" src="../images/Label_M11_Sub8_ON.gif"></td>
					<td height="19"><a href="/FD11/FD11_YearHouseDeduCheck.asp"><img border="0" src="../images/Label_M11_Sub23_OFF.gif"></a></td>
					<td height="19"><img border="0" src="../images/Label_M11_Sub24_OFF.gif"></td>
					<td height="19"><a href="/FD11/FD11_YearBasicNote.asp"><img border="0" src="../images/Label_M11_Sub4_OFF.gif"></a></td>
					<td height="19"><a href="/FD11/FD11_YearBasicDataFB.asp"><img border="0" src="../images/Label_M11_Sub7_OFF.gif"></a></td>	            
					<td height="19"><a href="/FD11/FD11_Year_Content.asp"><img border="0" src="../images/Label_M11_Sub5_OFF.gif"></a></td>
				</tr>
			<% ElseIf  (Com_Code = "P034") or (Com_Code = "P036") or (Com_Code = "P213") or (Com_Code = "P354") or (Com_Code = "P355") Then %>
			<!-- 
					2007-11-14 심은희 / 권철규 연말정산결과 차단 
					(주)동일토건 - P034
					(주)케이디에스엔씨 - P036
					(주)동일하이빌 - P213
					(주)에프제이유디코리아 - P354
					(주)하이빌커뮤니티써비스 - P355
					
					2008-01-15 이가희 / 권철규 
					개발의뢰서 No. 3934 한국스트라이커(주) 연말정산결과 차단 				
					
					2009-02-06 방은혜 / 권철규 
					개발의뢰서 No. 6023 한국스트라이커(주) 연말정산결과 오픈
			-->
				<tr>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
				</tr>
				<tr>
					<td height="19"><% If YearAcc_Type = "A_Type" or  YearAcc_Type = "C_Type" Then %><a href="/FD11/FD11_YearBasicDataF.asp"><img border="0" src="../images/Label_M11_Sub1_OFF.gif"></a><% End If %></td>
					<td height="19"><img border="0" src="../images/Label_M11_Sub8_ON.gif"></td>
					<td height="19"><a href="/FD11/FD11_YearHouseDeduCheck.asp"><img border="0" src="../images/Label_M11_Sub23_OFF.gif"></a></td>
					<td height="19"><a href="/FD11/Pds/FD11_List.asp"><img border="0" src="../images/Label_M11_Sub2_OFF.gif"></a></td>
					<td height="19"><img border="0" src="../images/Label_M11_Sub24_OFF.gif"></td>
					<!-- Q&A 숨긴다. 2010-12-15 권철규	            
					<td height="19"><a href="/FD11/Qna/FD11_List.asp"><img border="0" src="../images/Label_M11_Sub3_OFF.gif"></a></td>
					-->
					<td height="19"><a href="/FD11/FD11_YearBasicNote.asp"><img border="0" src="../images/Label_M11_Sub4_OFF.gif"></a></td>
					<td height="19"><a href="/FD11/FD11_YearBasicDataFB.asp"><img border="0" src="../images/Label_M11_Sub7_OFF.gif"></a></td>
				</tr>
			<% Else %>
				<tr>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>
					<td height="40"></td>

					<% If Com_Code <> "P360" or (Com_Code ="P360" And MasterPass_YN = "No") Then %>
					<td height="40"></td>
					<% End If %>
				</tr>
				<tr>
				<% 
				'Response.write "**" & Serv_Type
				If Serv_Type="A010" Then %>
					<td height="19"><% If YearAcc_Type = "A_Type" or  YearAcc_Type = "C_Type" Then %><a href="/FD11/FD11_YearBasicDataF.asp"><img border="0" src="../images/Label_M11_Sub10_OFF.gif"><% End If %></td>
					<td height="19"><% If YearAcc_Type = "A_Type" or  YearAcc_Type = "C_Type" Then %><img border="0" src="../images/Label_M11_Sub11_ON.gif"></a><% End If  %></td>
					<td height="19"><a href="/FD11/FD11_Year_Content.asp"><img border="0" src="../images/Label_M11_Sub12_OFF.gif"></a></td>
				<% Else %>
					<td height="19"><% If YearAcc_Type = "A_Type" or  YearAcc_Type = "C_Type" Then %><a href="/FD11/FD11_YearBasicDataF.asp"><img border="0" src="../images/Label_M11_Sub1_OFF.gif"></a><% End If %></td>
					<td height="19"><img border="0" src="../images/Label_M11_Sub8_ON.gif"></td>
					<!--<td height="19"><a href="/FD11/FD11_YearHouseDeduCheck.asp"><img border="0" src="../images/Label_M11_Sub23_OFF.gif"></a></td>-->
					<!--<td height="19"><a href="/FD11/Pds/FD11_List.asp"><img border="0" src="../images/Label_M11_Sub2_OFF.gif"></a></td>
					<td height="19"><img border="0" src="../images/Label_M11_Sub24_OFF.gif"></td>-->
					<!-- Q&A 숨긴다. 2010-12-15 권철규
					<td height="19"><a href="/FD11/Qna/FD11_List.asp"><img border="0" src="../images/Label_M11_Sub3_OFF.gif"></a></td>
					-->
					<!--<td height="19"><a href="/FD11/FD11_YearBasicNote.asp"><img border="0" src="../images/Label_M11_Sub4_OFF.gif"></a></td>
					<td height="19"><a href="/FD11/FD11_YearBasicDataFB.asp"><img border="0" src="../images/Label_M11_Sub7_OFF.gif"></a></td>-->

					<%' If Com_Code <> "P360" or (Com_Code ="P360" And MasterPass_YN = "No") Then %>
					<td height="19"><a href="/FD11/FD11_Year_Content.asp"><img border="0" src="../images/Label_M11_Sub5_OFF.gif"></a></td>
					<%' End If %>
					<% End If %>
				</tr>			
			  <% End If %>
			</table>
		</td>
	</tr>
</form>	
</table>
<br>
<table width=528 align=left border=0>
	<tr>
		<td align=left>	
			<div CLASS="BUTTON_DIV">
				<table class="BORABUTTONTABLE">
					<tr>
						<% If Rs("OLD_AUTO_SELECT") = "" Then %>			
							<td width="60%"></td>
							<td width="40%">
							<%	If Display_OffType = "N" then %>
								<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="저장" 	 id="SAVE_BTN"	class="SAVE_BTN" 	name="SAVE_BTN" 	ACCESSKEY="S" 	Onclick="javascript:SendData();">
								<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="삭제" 	 id="DEL_BTN"	class="DEL_BTN" 	name="DEL_BTN" 		ACCESSKEY="D" 	Onclick="javascript:MasterDeleteData();">				
							<% End If %>
								<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="돌아가기" id="LIST_BTN"	class="LIST_BTN" 	name="LIST_BTN" 	ACCESSKEY="B" 	Onclick="javascript:Jump('FD14019');">
							</td>
						<% ElseIf (Com_Code = "P486" And Len(BASE_YEAR) = "7") Then %>
							<td width="60%">
								<font color="red"><div align="left">* 자동 생성된 데이타 입니다!!</div></font>
							</td>
							<td width="40%">
								<%	If Display_OffType = "N" then %>
								<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="저장" 	 id="SAVE_BTN"	class="SAVE_BTN" 	name="SAVE_BTN" 	ACCESSKEY="S" 	Onclick="javascript:SendData();">
								<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="삭제" 	 id="DEL_BTN"	class="DEL_BTN" 	name="DEL_BTN" 		ACCESSKEY="D" 	Onclick="javascript:MasterDeleteData();">				
								<% End If %>
								<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="돌아가기" id="LIST_BTN"	class="LIST_BTN" 	name="LIST_BTN" 	ACCESSKEY="B" 	Onclick="javascript:Jump('FD14019');">
							</td>
						<% Else %>
							<td width="60%">
								<font color="red"><div align="left">* 자동 생성된 데이타는 수정/삭제 하실 수 없습니다!!</div></font>
							</td>
							<td width="40%">
								<input type="button" HIDEFOCUS="true" TABINDEX="9999" value="돌아가기" id="LIST_BTN"	class="LIST_BTN" 	name="LIST_BTN" 	ACCESSKEY="B" 	Onclick="javascript:Jump('FD14019');">
							</td>
						<% End If %>
					</tr>
					<% If Rs("OLD_AUTO_SELECT") = "" Then %>
						<%	'If Display_OffType = "N" then %>
						<tr>
							<td></td>
							<td>
								<input type="button" HIDEFOCUS="true" STYLE="WIDTH:210" TABINDEX="9999" value="종전근무지 이월기부금 공제등록" id="DONATION_BTN"	class="DONATION_BTN" 	name="DONATION_BTN" 	ACCESSKEY="D" 	Onclick="javascript:WINOPEN();">
							</td>
						</tr>
						<% 'End If %>
					<% End If %>
				</table>
			</div>
			<div class="MASTER_DIV" ID="S1">
				<%=BoraGetTag(Rs,"OLD_FRGN_WRK_TF_AMT",1)%>
				<table CLASS="BORAWRITETABLE" width="100%">
					<tr>				
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("EMP_NO",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"EMP_NO",1)%></td>
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("K_NAME",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"K_NAME",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("OLD_CUST_CODE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"OLD_CUST_CODE",1)%></td>
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("OLD_CUST_NAME",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"OLD_CUST_NAME",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("OLD_START_DATE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"OLD_START_DATE",1)%></td>
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("OLD_END_DATE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"OLD_END_DATE",1)%></td>
					</tr>
					<tr>			
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("OLD_RD_APPLYDATE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"OLD_RD_APPLYDATE",1)%></td>
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("OLD_RD_ENDDATE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"OLD_RD_ENDDATE",1)%></td>
					</tr>
					<tr>			
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"><%=BoraGetLabel("OLD_DATA_TYPE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"><%=BoraGetTag(Rs,"OLD_DATA_TYPE",1)%></td>
						<td CLASS="BORAWRITELABEL" STYLE="WIDTH:24%"></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:26%"></td>
					</tr>
				</table>
				<br>
				<table CLASS="BORAWRITETABLE" width="100%">
					<tr>				
						<td CLASS="BORAWRITEDETAIL01" COLSPAN="4" ALIGN="center">소득금액</td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_ALL_PAY",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_ALL_PAY",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_ALL_BONUS",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_ALL_BONUS",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_ALLOW_BONUS",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_ALLOW_BONUS",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_STOCK_OPTION",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_STOCK_OPTION",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_ESOA_INCOME",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_ESOA_INCOME",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_EXEC_EXCEED_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_EXEC_EXCEED_AMT",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_ALL_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_ALL_AMT",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"></td>
					</tr>					
					<tr>				
						<td CLASS="BORAWRITEDETAIL02" COLSPAN="4" ALIGN="center">비과세금액</td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_RD_TF_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_RD_TF_AMT",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_RD_TF_TYPE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_RD_TF_TYPE",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_FRGN_TF_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_FRGN_TF_AMT",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_ABROAD_TF_TYPE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_ABROAD_TF_TYPE",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_WRK_TF_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_WRK_TF_AMT",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_UPBRING_TF_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_UPBRING_TF_AMT",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_SCHOOL_TF_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_SCHOOL_TF_AMT",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_TAX_FREE",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_TAX_FREE",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_HOME_TRANS_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_HOME_TRANS_AMT",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_TRAINING_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_TRAINING_AMT",1)%></td>
					</tr>
					<tr>				
						<td CLASS="BORAWRITEDETAIL01" COLSPAN="4" ALIGN="center">기타금액</td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_K_ANNUITY",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_K_ANNUITY",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_INSU_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_INSU_AMT",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_HIRE_INSUR",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_HIRE_INSUR",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_LONGTERM_CARE_AMT",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs, "OLD_LONGTERM_CARE_AMT",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_INCOME_TAX",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_INCOME_TAX",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_JUMIN_TAX",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_JUMIN_TAX",1)%></td>
					</tr>
					<tr>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_AFDC",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_AFDC",1)%></td>
						<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:30%"><%=BoraGetLabel("OLD_DONATION6",1)%></td>
						<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"OLD_DONATION6",1)%></td>
					</tr>
				</table>
			</div>
		</td>
	</tr>
</table>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</body>
</html>
