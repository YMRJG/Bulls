<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>종전근무지등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="JavaScript">

function afterSendData()
{		

	meUnload();
	Jump('FD11308');
	return;
}

function afterDeleteData()
{	
	Calcu_All_Amt();
	meUnload();
	Jump('FD11308');
	return;
}

function beforeSendData()
{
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

	var Base_Year 		= getValue("S1_BASE_YEAR");//유준상 막음 중도연말정산은 년월이 다들어가야 됨 .substring(0,4);
	var Old_Start_Date 	= getValue("S1_OLD_START_DATE")
	var Old_End_Date 	= getValue("S1_OLD_END_DATE")
	var Old_Start_Year 	= Old_Start_Date.substring(0,4)
	var Old_End_Year 	= Old_End_Date.substring(0,4)

	if ( Old_Start_Year != Base_Year.substring(0,4) ){
		alert("귀속시작일은 "+ Base_Year +"-01-01부터 입력해 주십시요.");
		document.getElementById("S1_OLD_START_DATE").focus();
		return;
	}
	
	if ( Old_End_Year != Base_Year.substring(0,4) ){
		alert("귀속종료일은 "+ Base_Year +"-01-01부터 입력해 주십시요.");
		document.getElementById("S1_OLD_END_DATE").focus();
		return;
	}
	
	if ( Old_Start_Date > Old_End_Date ){
		alert("귀속시작일을 귀속종료일 이전으로 입력해 주십시요.");
		document.getElementById("S1_OLD_START_DATE").focus();
		return;
	}

//=======================================감면기간시작/종료일체크=======================================

	var Base_Year 			= getValue("S1_BASE_YEAR")//유준상 막음 중도연말정산은 년월이 다들어가야 됨 .substring(0,4);.substring(0,4);
	var Old_Rd_ApplyDate 	= getValue("S1_OLD_RD_APPLYDATE")
	var Old_Rd_EndDate 		= getValue("S1_OLD_RD_ENDDATE")
	var Old_Rd_YN 			= getValue("S1_OLD_RD_YN")
	var OLD_REDUCE_AMT 		= eval(replaceComma(getValue("S1_OLD_REDUCE_AMT")));
	var Old_Rd_ApplyYear 	= Old_Rd_ApplyDate.substring(0,4)
	var Old_Rd_EndYear 		= Old_Rd_EndDate.substring(0,4)
//alert(Old_Rd_YN);
	if (Old_Rd_YN=="Y" && Old_Rd_ApplyDate == "")
	{
		alert("감면기간시작일과 감면기간종료일은 필수 입력 사항 입니다.");
		document.getElementById("S1_OLD_RD_APPLYDATE").focus();
		return;
	}

	if (Old_Rd_YN=="N" && OLD_REDUCE_AMT > 0)
	{
		alert("청년/중소기업 세액감면 구분은 필수 입력 사항 입니다.");
		document.getElementById("S1_Old_Rd_YN").focus();
		return;
	}

	if (Old_Rd_YN=="" && OLD_REDUCE_AMT > 0)
	{
		alert("청년/중소기업 세액감면 구분은 필수 입력 사항 입니다.");
		document.getElementById("S1_Old_Rd_YN").focus();
		return;
	}


	if ( (Old_Rd_ApplyDate != "")&&(Old_Rd_ApplyYear != Base_Year.substring(0,4)) ){
		alert("감면기간시작일은 "+ Base_Year +"-01-01부터 입력해 주십시요.");
		document.getElementById("S1_OLD_RD_APPLYDATE").focus();
		return;
	}
	
	if ( (Old_Rd_EndDate != "")&&(Old_Rd_EndYear != Base_Year.substring(0,4)) ){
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
	var Old_Jumin_Tax		= eval(replaceComma(getValue("S1_OLD_JUMIN_TAX")));
	var OLD_K_ANNUITY 		= eval(replaceComma(getValue("S1_OLD_K_ANNUITY")));
	var OLD_INSU_AMT 		= eval(replaceComma(getValue("S1_OLD_INSU_AMT")));
	var OLD_HIRE_INSUR 		= eval(replaceComma(getValue("S1_OLD_HIRE_INSUR")));
	var OLD_REDUCE_AMT 		= eval(replaceComma(getValue("S1_OLD_REDUCE_AMT")));
	var OLD_REDUCE_AMT1 	= getValue("S1_OLD_REDUCE_AMT");
	var OLD_RD_TF_TYPE 		= getValue("S1_OLD_RD_TF_TYPE");
//alert(OLD_REDUCE_AMT1);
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
	
	if (Old_Income_Tax < 0) {
		alert("마이너스는 입력할 수 없습니다");
   	document.getElementById("S1_OLD_INCOME_TAX").focus();
   	return;
	}
   
	if (Old_Jumin_Tax < 0) {
		alert("마이너스는 입력할 수 없습니다");
   	document.getElementById("S1_OLD_JUMIN_TAX").focus();
   	return;
	}

	if (Old_Income_Tax > 0 && Old_Jumin_Tax == 0) {
		alert("결정소득세 금액이 0보다 큰 경우 결정지방소득세세를 입력하셔야 합니다.");
   	document.getElementById("S1_OLD_JUMIN_TAX").focus();
   	return;
	}
	
	if ( Old_Income_Tax > 0 && ((Old_Income_Tax * 0.095) > Old_Jumin_Tax || (Old_Income_Tax * 0.105) < Old_Jumin_Tax) ) {
		alert("주민세 입력값이 결정소득세의 10%에 해당하지 않습니다. 재확인 바랍니다.");
   	document.getElementById("S1_OLD_JUMIN_TAX").focus();
   	return;
	}
	if (Old_Rd_YN=="Y" && (OLD_REDUCE_AMT1 == "" || OLD_REDUCE_AMT == 0))
	{
		alert("중소기업감면 금액은 필수 입력 사항 입니다.");
		document.getElementById("S1_OLD_REDUCE_AMT").focus();
		return;
	}
	if (Old_Rd_YN=="" && OLD_REDUCE_AMT > 0)
	{
		alert("청년/중소기업 세액감면은 필수 입력 사항 입니다.");
		document.getElementById("S1_OLD_RD_YN").focus();
		return;
	}
	
	var BoraData = new DataDictionary("G_FD11310_1");
		BoraData.sheet = "1";
		BoraData.controltype = "F";
		BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
		BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));			
		BoraData.addPara("OLD_CUST_CODE",getValue("S1_OLD_CUST_CODE"));
		var DataValue = SelectData(BoraData);
		
		var CustCodeCnt = SelectValue(DataValue,"CNT");
		
		if ((getValue("S1_BORA_MODE") == "INS") && (CustCodeCnt >= 1)) {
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
	//amt[5] = getValue("S1_OLD_ESOA_LOWACQ_PROFIT");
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
		
		ActionUrl = ActionUrl + "?Open_Ref=human&program_id=FD11309"

		opener.form.action=ActionUrl;
		opener.form.submit();
}

</script>
</head>
<%

	Dim IDX	,TMPINIT, COM_CODE,	EMP_NO,	BASE_YEAR,	SER
	Dim FOREIGNER_YN,OLD_RD_YN,OLD_AUTO_SELECT
	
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
	
'=============================외국인여부가져오기===========================
		sDef = ""                              
		sDef = sDef & " SELECT									"
		sDef = sDef & "		ISNULL(A.INOUT_GUBUN3,'')		AS FOREIGNER_YN		"
		sDef = sDef & " FROM									"
		sDef = sDef & " 	TB2001 A			 				"
		sDef = sDef & " WHERE									"
		sDef = sDef & " 	1 =1 								"
		sDef = sDef & " 	AND COM_CODE = '"& COM_CODE &"' 	"
		sDef = sDef & " 	AND EMP_NO = '"& EMP_NO &"' 		"
		
		Set Rs = Dbcon.Execute (sDef)
		
		If Not (Rs.EOF and Rs.BOF) Then
			FOREIGNER_YN = Rs("FOREIGNER_YN")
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
		sDef = sDef & "		,''					AS OLD_AUTO_SELECT		"
		sDef = sDef & "		,''					AS OLD_RD_YN		"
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
		sDef = sDef & "		,ISNULL(A.OLD_FRGN_WRK_TF_AMT,0)	AS OLD_FRGN_WRK_TF_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_HIRE_INSUR,0) 		AS OLD_HIRE_INSUR		"
		sDef = sDef & "		,ISNULL(A.OLD_RD_APPLYDATE,'') 		AS OLD_RD_APPLYDATE		"
		sDef = sDef & "		,ISNULL(A.OLD_RD_ENDDATE,'')		AS OLD_RD_ENDDATE		"
		sDef = sDef & "		,ISNULL(A.OLD_ESOA_INCOME,0) 		AS OLD_ESOA_INCOME		"
		sDef = sDef & "		,ISNULL(A.OLD_ABROAD_TF_TYPE,'')	AS OLD_ABROAD_TF_TYPE	"
		sDef = sDef & "		,ISNULL(A.OLD_DATA_TYPE,'') 		AS OLD_DATA_TYPE		"
		sDef = sDef & "		,ISNULL(A.OLD_AUTO_SELECT,'') 		AS OLD_AUTO_SELECT		"
		'sDef = sDef & "		,ISNULL(A.OLD_ESOA_LOWACQ_PROFIT,0)	AS OLD_ESOA_LOWACQ_PROFIT "
		sDef = sDef & "		,ISNULL(A.OLD_EXEC_EXCEED_AMT,0)	AS OLD_EXEC_EXCEED_AMT "
		sDef = sDef & "		,ISNULL(A.OLD_DONATION6,0)			AS OLD_DONATION6		"
		'연구보조 비과세/ 학자금 비과세 추가 
		'2010-01-28 권철규 
		sDef = sDef & "		,ISNULL(A.OLD_RD_TF_TYPE,'')		AS OLD_RD_TF_TYPE		"
		sDef = sDef & "		,ISNULL(A.OLD_SCHOOL_TF_AMT,0)		AS OLD_SCHOOL_TF_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_HOME_TRANS_AMT,0)		AS OLD_HOME_TRANS_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_TRAINING_AMT,0)		AS OLD_TRAINING_AMT	"
		sDef = sDef & "		,ISNULL(A.OLD_LONGTERM_CARE_AMT,0)	AS OLD_LONGTERM_CARE_AMT	"	
		sDef = sDef & "		,ISNULL(A.OLD_RD_YN,'')				AS OLD_RD_YN	"	
		sDef = sDef & "		,ISNULL(A.OLD_REDUCE_AMT,0)				AS OLD_REDUCE_AMT	"	
		sDef = sDef & " FROM									"
		sDef = sDef & " 	TB6035 A			 				"
		sDef = sDef & " WHERE									"
		sDef = sDef & " 	1 =1 								"
		sDef = sDef & " 	AND COM_CODE = '"& COM_CODE &"' 	"
		'중도연말 정산 종전근무지 세부내역 기준년월 처리 2014-06-17 유준상/박상준
		'년월을 기준으로 하는 중도연말종전근무내역을 년도 기준으로 변경
		'같은 년도에 종전근무내역이 2개 이상일 경우 문제가 발생할 수 있음 체크할 것
		sDef = sDef & " 	AND BASE_YEAR LIKE '"& Left(BASE_YEAR,4) &"%' 	"				
		'기존코드
		'sDef = sDef & " 	AND BASE_YEAR LIKE '"& BASE_YEAR &"%' 	"
		sDef = sDef & " 	AND EMP_NO = '"& EMP_NO &"' 		"
		sDef = sDef & "		AND A.SER  = " & SER
		

	END IF
	
if UCase(Session("User_ID")) = "YONG2RI" Or UCase(Session("User_ID")) = "ALTOMA" then		
	'response.write sDef
	'Response.end
end if

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly 
	'If Not(Rs.eof And Rs.bof) Then
	'OLD_RD_YN=Rs("OLD_RD_YN")
	'OLD_AUTO_SELECT=Rs("OLD_AUTO_SELECT")
	'Else
	'OLD_RD_YN="N"
	'OLD_AUTO_SELECT=""
	'End if
%>   
<div style="display:NONE;">
	<%=BoraGetTag(Rs,"BORA_SER",1)%>
	<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
	<%=BoraGetTag(Rs,"BORA_MODE",1) %>	
	<%=BoraGetTag(Rs,"COM_CODE",1)%>
	<%=BoraGetTag(Rs,"SER",1)%>
</div>
	<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<body onLoad="initializeScreen();">
<script>
function afterinitializeScreen() {
	<% IF Rs("OLD_RD_YN") = "N" THEN %>
			document.getElementById("S1_OLD_RD_APPLYDATE").style.background = "#C0C0C0";
			document.getElementById("S1_OLD_RD_APPLYDATE").disabled = true;
			document.getElementById("S1_OLD_RD_APPLYDATE").readOnly = true;
			document.getElementById("S1_OLD_RD_ENDDATE").style.background = "#C0C0C0";
			document.getElementById("S1_OLD_RD_ENDDATE").disabled = true;
			document.getElementById("S1_OLD_RD_ENDDATE").readOnly = true;
			document.getElementById("S1_OLD_REDUCE_AMT").style.background = "#C0C0C0";
			document.getElementById("S1_OLD_REDUCE_AMT").disabled = true;
			document.getElementById("S1_OLD_REDUCE_AMT").readOnly = true;
	<% ELSE %>
			document.getElementById("S1_OLD_RD_APPLYDATE").style.background = "#FFFFFF";
			document.getElementById("S1_OLD_RD_APPLYDATE").disabled = false;
			document.getElementById("S1_OLD_RD_APPLYDATE").readOnly = false;
			document.getElementById("S1_OLD_RD_ENDDATE").style.background = "#FFFFFF";
			document.getElementById("S1_OLD_RD_ENDDATE").disabled = false;
			document.getElementById("S1_OLD_RD_ENDDATE").readOnly = false;
			document.getElementById("S1_OLD_REDUCE_AMT").style.background = "#FFFFFF";
			document.getElementById("S1_OLD_REDUCE_AMT").disabled = false;
			document.getElementById("S1_OLD_REDUCE_AMT").readOnly = false;
	<% END IF %>
}
function REDUCEYN() {
	if (document.getElementById("S1_OLD_RD_YN").value=="N")	{
			document.getElementById("S1_OLD_RD_APPLYDATE").style.background = "#C0C0C0";
			document.getElementById("S1_OLD_RD_APPLYDATE").disabled = true;
			document.getElementById("S1_OLD_RD_APPLYDATE").readOnly = true;
			document.getElementById("S1_OLD_RD_ENDDATE").style.background = "#C0C0C0";
			document.getElementById("S1_OLD_RD_ENDDATE").disabled = true;
			document.getElementById("S1_OLD_RD_ENDDATE").readOnly = true;
			document.getElementById("S1_OLD_REDUCE_AMT").style.background = "#C0C0C0";
			document.getElementById("S1_OLD_REDUCE_AMT").disabled = true;
			document.getElementById("S1_OLD_REDUCE_AMT").readOnly = true;
			document.getElementById("S1_OLD_REDUCE_AMT").readOnly = true;
			document.getElementById("S1_OLD_RD_APPLYDATE").value = "";
			document.getElementById("S1_OLD_RD_ENDDATE").value = "";
			document.getElementById("S1_OLD_REDUCE_AMT").value = 0;
	} else {
			document.getElementById("S1_OLD_RD_APPLYDATE").style.background = "#FFFFFF";
			document.getElementById("S1_OLD_RD_APPLYDATE").disabled = false;
			document.getElementById("S1_OLD_RD_APPLYDATE").readOnly = false;
			document.getElementById("S1_OLD_RD_ENDDATE").style.background = "#FFFFFF";
			document.getElementById("S1_OLD_RD_ENDDATE").disabled = false;
			document.getElementById("S1_OLD_RD_ENDDATE").readOnly = false;
			document.getElementById("S1_OLD_REDUCE_AMT").style.background = "#FFFFFF";
			document.getElementById("S1_OLD_REDUCE_AMT").disabled = false;
			document.getElementById("S1_OLD_REDUCE_AMT").readOnly = false;
	}
}
</script>
<table width=780 align=left border=0>
	<tr>
	<td align=left>
	
	<div align="right" CLASS="BUTTON_DIV">
		<table class="BORABUTTONTABLE">
			<tr>
					<td width="60%">　</td>
					<td width="40%">
						<input type="button" HIDEFOCUS="true" 	TABINDEX="9999" value="저장" 	 id="SAVE_BTN"	class="SAVE_BTN" 	name="SAVE_BTN" 	ACCESSKEY="S" 	Onclick="javascript:SendData();">
						<input type="button" HIDEFOCUS="true" 	TABINDEX="9999" value="삭제" 	 id="DEL_BTN"	class="DEL_BTN" 	name="DEL_BTN" 		ACCESSKEY="D" 	Onclick="javascript:MasterDeleteData();">				
						<input type="button" HIDEFOCUS="true" 	TABINDEX="9999" value="돌아가기" id="LIST_BTN"	class="LIST_BTN" 	name="LIST_BTN" 	ACCESSKEY="B" 	Onclick="javascript:Jump('FD11308');">
						<Input type="button" HIDEFOCUS="true"	TABINDEX=9999	value="닫기" 	 id="CLOSE_BTN"	class="CLOSE_BTN"	name="CLOSE_BTN"	ACCESSKEY="C"	Onclick='javascript:self.close();' >
					</td>	
			</tr>
		</table>
	</div>
	<div class="MASTER_DIV" ID="S1">
		<%=BoraGetTag(Rs,"OLD_FRGN_WRK_TF_AMT",1)%>
		<table CLASS="BORAWRITETABLE">
			<tr>				
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:18%"><%=BoraGetLabel("EMP_NO",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"EMP_NO",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("K_NAME",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"K_NAME",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:12%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_CUST_CODE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_CUST_CODE",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_CUST_NAME",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_CUST_NAME",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_DATA_TYPE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_DATA_TYPE",1)%></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_START_DATE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_START_DATE",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_END_DATE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_END_DATE",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_RD_YN",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_RD_YN",1)%></td>
			</tr>
			<tr>			
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_RD_APPLYDATE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_RD_APPLYDATE",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_RD_ENDDATE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_RD_ENDDATE",1)%></td>
				<td CLASS="BORAWRITELABEL" STYLE="WIDTH:12%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
			</tr>
		</table><br>
		<table CLASS="BORAWRITETABLE">
			<tr>				
				<td CLASS="BORAWRITEDETAIL01" STYLE="WIDTH:38%" COLSPAN="2" ALIGN="center">소득금액</td>
				<td CLASS="BORAWRITEDETAIL02" STYLE="WIDTH:31%" COLSPAN="2" ALIGN="center">비과세 및 감면 금액</td>
				<td CLASS="BORAWRITEDETAIL01" STYLE="WIDTH:31%" COLSPAN="2" ALIGN="center">기타금액</td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:26%"><%=BoraGetLabel("OLD_ALL_PAY",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:12%"><%=BoraGetTag(Rs,"OLD_ALL_PAY",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:19%"><%=BoraGetLabel("OLD_RD_TF_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:12%"><%=BoraGetTag(Rs,"OLD_RD_TF_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:19%"><%=BoraGetLabel("OLD_K_ANNUITY",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:12%"><%=BoraGetTag(Rs,"OLD_K_ANNUITY",1)%></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_ALL_BONUS",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_ALL_BONUS",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_RD_TF_TYPE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_RD_TF_TYPE",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_INSU_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_INSU_AMT",1)%></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_ALLOW_BONUS",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_ALLOW_BONUS",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_FRGN_TF_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_FRGN_TF_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_HIRE_INSUR",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_HIRE_INSUR",1)%></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_STOCK_OPTION",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_STOCK_OPTION",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_ABROAD_TF_TYPE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_ABROAD_TF_TYPE",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_LONGTERM_CARE_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_LONGTERM_CARE_AMT",1)%></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_ESOA_INCOME",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_ESOA_INCOME",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_WRK_TF_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_WRK_TF_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_INCOME_TAX",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_INCOME_TAX",1)%></td>
			</tr>
			<tr>
				<!--<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"><%'=BoraGetLabel("OLD_ESOA_LOWACQ_PROFIT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%'=BoraGetTag(Rs,"OLD_ESOA_LOWACQ_PROFIT",1)%></td>-->
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_EXEC_EXCEED_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_EXEC_EXCEED_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_UPBRING_TF_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_UPBRING_TF_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_JUMIN_TAX",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_JUMIN_TAX",1)%></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_SCHOOL_TF_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_SCHOOL_TF_AMT",1)%></td>	
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_AFDC",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_AFDC",1)%></td>
			</tr>
			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_REDUCE_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_REDUCE_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"><%=BoraGetLabel("OLD_DONATION6",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_DONATION6",1)%></td>	
			</tr>

			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_HOME_TRANS_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_HOME_TRANS_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>	
			</tr>

			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_TRAINING_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_TRAINING_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>	
			</tr>

			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"><%=BoraGetLabel("OLD_TAX_FREE",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_TAX_FREE",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>	
			</tr>

			<tr>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:18%"><%=BoraGetLabel("OLD_ALL_AMT",1)%></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"><%=BoraGetTag(Rs,"OLD_ALL_AMT",1)%></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:15%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
				<td CLASS="BORAWRITELABEL_LEFT" STYLE="WIDTH:12%"></td>
				<td CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%"></td>
			</tr>

		</table>
	</div>
	</td>
	</tr>
</table>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</body>
</html>
