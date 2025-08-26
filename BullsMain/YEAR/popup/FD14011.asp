<!--#include file="../../PayCentero/BoraCommon/COMMON/DBConnect.asp"--><!--보라시스템테스트로 인하여 paycentero에있는 소스 사용-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>의료비공제등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript" src="/Boraj/juminCheck.js"></script>
<script language="javascript">

var err_Msg = "";
var Err_Gubun = "";		

/******* 자료사전 *******/
function dataViewerSet(fieldName)
{
		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6008_4");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_HANDI", "HANDI");
			/*
			BoraData.addMapping("S2_RELATION", "RELATION");
			BoraData.addMapping("S2_RELATION_NAME", "RELATION_NAME");
			*/
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");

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

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	err_Msg = "";	

	for(var i=1;i<=rcnt;i++){

		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var jumin = getFieldValue("S2_JUMIN_NO",i);
		var k_name = getFieldValue("S2_K_NAME",i);
		var tamt = delComma(getFieldValue("S2_MEDI_COST",i));
		var camt = delComma(getFieldValue("S2_MEDI_CARD_COST",i));
		var spect = getFieldValue("S2_MEDI_SPECT",i);
		var nonpreg = getFieldValue("S2_MEDI_NONPREG",i);
		var MediRegiNo = getFieldValue("S2_MEDI_REGI_NO",i);
		var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);
		var MediName = getFieldValue("S2_MEDI_NAME",i);
		var NtsDataGubun = getFieldValue("S2_NTS_DATA_GUBUN",i);
		var Num = getFieldValue("S2_NUM",i);
		var MEDI_PROOF_CODE = getFieldValue("S2_MEDI_PROOF_CODE",i);
		var rno = getFieldValue("S2_MEDI_REGI_NO",i);
		var k_name = getFieldValue("S2_K_NAME",i);
		var bora_ser = getFieldValue("S2_BORA_SER",i);
		var sumamt = 0;
		var spectamt = 0;
		var CheckString1 = "";
		var CheckString2 = "";
		var e_file_Check = "";
		var medi_cost_exc_1 = delComma(getFieldValue("S2_MEDI_COST_EXC_1",i));
		var medi_cost_exc_2 = delComma(getFieldValue("S2_MEDI_COST_EXC_2",i));
		var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i); 		

		if ( tamt == "" ) tamt = "0";
		if ( camt == "" ) camt = "0";
		if ( medi_cost_exc_1 == "" ) medi_cost_exc_1 = "0";
		if ( medi_cost_exc_2 == "" ) medi_cost_exc_2 = "0";

		if ( TaxDeduNum == "" ) TaxDeduNum = "0" ;
		if ( Num == "" ) Num = "0" ;
		
		if (tamt < 0){
			alert("금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_MEDI_COST").focus();
			return;	
		}
		
		if (medi_cost_exc_1 < 0){
			alert("미근로기간 제외금은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_MEDI_COST_EXC_1").focus();
			return;	
		}
		
		if (medi_cost_exc_2 < 0){
			alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_MEDI_COST_EXC_2").focus();
			return;	
		}

		if ((conf=="Y") || (e_file_yn == "Y")) {

			//전자파일인 경우.
			if (e_file_yn == "Y") {

				e_file_Check = "True"

				// 2008-11-11 의료증빙코드에 따라 국세청자료 구분 데이터 셋팅 양진원/정원식
				if(MEDI_PROOF_CODE=="1"){
					setFieldValue("S2_NTS_DATA_GUBUN", i, "A020");
				}else{
					setFieldValue("S2_NTS_DATA_GUBUN", i, "A010");
				}

				if ((jumin == "") && (k_name != "")) {
					e_file_Check = "False"
					Err_Gubun = "Family";												
					err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 부양가족에 등록되지 않은 대상자가 있습니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"
				}

				if (jumin != "") {

					if(Jumin_Check(jumin)){
					}else{
						e_file_Check = "False"
						Err_Gubun = "Family";													
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 주민번호가 잘못되었습니다.\n\n"
					}

					//의료비금액 체크 현금또는 신용카드 둘중하나에는 금액이 존재해야 함.
					if( eval(tamt) + eval(camt) == 0 ) {
						e_file_Check = "False"

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 의료비금액을 입력하여야 합니다.\n\n"
					}

					if (NtsDataGubun == "") {
						e_file_Check = "False"
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 국세청 자료구분을 등록하여 주시기 바랍니다.\n\n"
					}

					//사업자등록번호 체크
					// 2007-12-28 추가 사업자등록번호가 필수입력이 아닌것으로 수정함에따라 사업자등록번호가 존재할때만 체크함	송철수/정원식
					// 2008-01-10 수정 일반자료일 경우 필수입력 및 사업자번호체크, 국세청자료일 경우 사업자번호가 존재할때만 사업자번호체크	송철수/정원식
					if(NtsDataGubun == "A010"){
						if (rno == ""){
							e_file_Check = "False"
							
							if (Err_Gubun == "Family") {
								Err_Gubun = Err_Gubun												
							} else {
								Err_Gubun = "Etc";													
							}
							
							
							err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 일반자료일 경우에는 사업자등록번호를 필수 입력하셔야 합니다.\n\n"
						}else{
							if(Regi_Check(rno)){

							}else{
								e_file_Check = "False"
								
								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}
								
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자등록번호를 정확히 입력하여 주십시오.\n\n"
							}
						}
					}else{
						if ((rno != "")&&(rno != "*")){
							if(Regi_Check(rno)){

							}else{
								e_file_Check = "False"

								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}

								
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자등록번호를 정확히 입력하여 주십시오.\n\n"
							}
						}
					}

					// 상호에 "안경"이라는 문구가 있는지 체크
					if (MediName.indexOf("안경")!=-1 && spect == "N" ) {
						e_file_Check = "False"
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}
						
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 상호명에 안경이라는 문구가 들어있습니다. 안경여부를 확인하여 주십시오.\n\n"

					}

					if (eval(tamt) < eval(medi_cost_exc_1) + eval(medi_cost_exc_2)) {
						e_file_Check = "False"
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}
						
						err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 제외금액의 합이 의료비 금액을 초과 하였습니다. \n\n"
					}

				}

				if (e_file_Check == "True") {

					setFieldValue("S2_BORA_CONFIRM", i, "Y");
					setFieldValue("S2_BORA_MODE", i, "UPD");
					setFieldValue("S2_APPLY_YN", i, "Y");

				} else {

					setFieldValue("S2_BORA_CONFIRM", i, "Y");
					setFieldValue("S2_BORA_MODE", i, "UPD");
					setFieldValue("S2_APPLY_YN", i, "N");
				}

			//전자 파일이 아닌 경우(수기입력)
			} else {

				if ((jumin == "") || (tax_dedu_num == "")) {				
					alert("대상자 주민등록 번호는 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();
					return false;
				}

				if(Jumin_Check(jumin)){
				}else{
					alert("주민번호가 잘못되었습니다");
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();
					return false;
				}

				// 2008-11-11 의료증빙코드에 따라 국세청자료 구분 데이터 셋팅 양진원/정원식
				if(MEDI_PROOF_CODE=="1"){
					setFieldValue("S2_NTS_DATA_GUBUN", i, "A020");
				}else{
					setFieldValue("S2_NTS_DATA_GUBUN", i, "A010");
				}

				var rno = getFieldValue("S2_MEDI_REGI_NO",i);

				//의료비금액 체크 현금또는 신용카드 둘중하나에는 금액이 존재해야 함.
				if( eval(tamt) + eval(camt) == 0 ) {
					alert("의료비금액을 입력하여야 합니다.");
					document.getElementById("S2_TROW" + i + "_MEDI_COST").focus();
					return false;
				}

				//사업자등록번호 체크
				// 2007-12-28 추가 사업자등록번호가 필수입력이 아닌것으로 수정함에따라 사업자등록번호가 존재할때만 체크함	송철수/정원식
				// 2008-01-10 수정 일반자료일 경우 필수입력 및 사업자번호체크, 국세청자료일 경우 사업자번호가 존재할때만 사업자번호체크	송철수/정원식
				if(NtsDataGubun == "A010"){
					if (rno == ""){
						alert("일반자료일 경우에는 사업자등록번호를 필수 입력하셔야 합니다.");
						document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").focus();
						return false;
					}else{
						if(Regi_Check(rno)){

						}else{
							alert("사업자등록번호를 정확히 입력하여 주십시오.");
							document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").focus();
							return false;
						}
					}
				}else{
					if ((rno != "")&&(rno != "*")){
						if(Regi_Check(rno)){

						}else{
							alert("사업자등록번호를 정확히 입력하여 주십시오.");
							document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").focus();
							return false;
						}
					}
				}

				// 상호에 "안경"이라는 문구가 있는지 체크
				if (MediName.indexOf("안경")!=-1 && spect == "N" ) {
						alert("상호명에 안경이라는 문구가 들어있습니다. 안경여부를 확인하여 주십시오.");
				}

				if (eval(tamt) < eval(medi_cost_exc_1) + eval(medi_cost_exc_2)) {
					alert("제외금액의 합이 의료비 금액을 초과 하였습니다.");
					document.getElementById("S2_TROW" + i + "_MEDI_COST_EXC_1").focus();
					return false;
				}

				setFieldValue("S2_APPLY_YN", i, "Y");

			}// 전자파일 여부 체크 끝

		} // 수정여부 체크 끝
	}// FOR문 끝
	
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

/*  2007년도 연말정산개발1차분에 포함되었으나  체크로직 및 퍼포먼스 문제로 2차개발협의시 우선 삭제  20071106 정원식/함용철/하창연

// 동일 사업자번호로 일반자료 와 국세청자료가 동시에 등록된 경우 체크
function CheckIdentityYn1(cString, RowNum) {

		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		var CheckString = "";

		for(var i=1;i<=rcnt;i++){

			var conf = getFieldValue("S2_BORA_CONFIRM",i);
			var MediRegiNo = getFieldValue("S2_MEDI_REGI_NO",i);
			var NtsDataGubun= getFieldValue("S2_NTS_DATA_GUBUN",i);

			if ( conf=="Y" && i != RowNum ) {
					CheckString += "|" + MediRegiNo + NtsDataGubun ;
			}

		}

		if ( CheckString.indexOf(cString) != -1 ) {
				return "Y" ;
		} else {
				return "N" ;
		}

}

// 자기건은 제외한 등록내역중 동일 사업자등록번호+대상자+안경 가 존재하는지 체크
function CheckIdentityYn2(cString, RowNum) {

		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		var CheckString = "";

		for(var i=1;i<=rcnt;i++){

			var conf = getFieldValue("S2_BORA_CONFIRM",i);
			var spect = getFieldValue("S2_MEDI_SPECT",i);
			var MediRegiNo = getFieldValue("S2_MEDI_REGI_NO",i);
			var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);

			if ( conf=="Y" && i != RowNum ) {
					CheckString += "|" + MediRegiNo + TaxDeduNum + spect ;
			}

		}

		//alert(cString +"####"+CheckString);

		if ( CheckString.indexOf(cString) != -1 ) {
				return "Y" ;
		} else {
				return "N" ;
		}

}

**/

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
	var BoraData = new DataDictionary("G_FD11011_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	var DataValue = SelectData(BoraData);

	var mcost1 = SelectValue(DataValue,"MEDI_COST1");
	var mcost2 = SelectValue(DataValue,"MEDI_COST2");
	var mcost3 = SelectValue(DataValue,"MEDI_COST3");

	if(opener!=null){
		if (opener.form.Medi_Cost1 != null){

			opener.form.Medi_Cost1.value = addComma(mcost1);
			if(mcost1==0 && mcost2==0 && mcost3==0){
				opener.form.Medi_Cost1.readOnly = false;
				opener.form.Medi_Cost1.style.borderStyle = "solid";
			}else{
				opener.form.Medi_Cost1.readOnly = true;
				opener.form.Medi_Cost1.style.borderStyle = "none";
			}
		}
		if (opener.form.Medi_Cost2 != null){
			opener.form.Medi_Cost2.value = addComma(mcost2);
			if(mcost1==0 && mcost2==0 && mcost3==0){
				opener.form.Medi_Cost2.readOnly = false;
				opener.form.Medi_Cost2.style.borderStyle = "solid";
			}else{
				opener.form.Medi_Cost2.readOnly = true;
				opener.form.Medi_Cost2.style.borderStyle = "none";
			}
		}
		if (opener.form.Medi_Cost3 != null){
			opener.form.Medi_Cost3.value = addComma(mcost3);
			if(mcost1==0 && mcost2==0 && mcost3==0){
				opener.form.Medi_Cost3.readOnly = false;
				opener.form.Medi_Cost3.style.borderStyle = "solid";
			}else{
				opener.form.Medi_Cost3.readOnly = true;
				opener.form.Medi_Cost3.style.borderStyle = "none";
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
//주민번호 체크
/*
function Jumin_Check(Jumin_No){
	var juminCheckYn = false;

	if (juminCheckYn != true){
		while(Jumin_No.indexOf("-")!=-1){
			Jumin_No= Jumin_No.replace("-","");
		}
	
		// 주민번호 앞부분이 년월일에 맞는 포맷인지 체크
		var JuminNo1 = '19'+Jumin_No.substring(0,6);
	
		//var MyRegExp = /(((\d{4})(0[13578]|10|12)(0[1-9]|[12][0-9]|3[01]))|((\d{4})(0[469]|11)([0][1-9]|[12][0-9]|30))|((\d{4})(02)(0[1-9]|1[0-9]|2[0-8]))|(([02468][048]00)(02)(29))|(([13579][26]00)(02)(29))|(([0-9][0-9][0][48])(02)(29))|(([0-9][0-9][2468][048])(02)(29))|(([0-9][0-9][13579][26])(02)(29)))/i;
	
		var MyRegExp = ValueController.validateDate(JuminNo1);
	
		// 외국인은 체크하지 않음.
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
}
*/
// 사업자등록번호 체크
function Regi_Check(Regi_Num) {

	var cdV = Regi_Num.replace("-","");
	var cdV = cdV.replace("-","");
	var calStr1 = "13713713", biVal = 0, tmpCal;
	var calLast = cdV.substring(9,10);
	
	if (cdV == "0000000000") {
		return false;	
	} else if (cdV == "000000000") { 
		return false;	
	}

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

//  화면 필드 음영,ReadOnly control
//  2008년 연말정산 추가 2009-01-02 양진원
function Check_Screen(k,c,g,e){

		var MEDI_PROOF_CODE = k;
		var i = c;
		var gubun = g;			// A010 -- 조회, A020 -- 입력
		var e_file = e;			// A010 -- 조회, A020 -- 입력		

		// 2.건강보험공단자료 3.진료비,약제비계산서 4.장기요양급여명세서 5.일반영수증 모두입력허용
		if ((MEDI_PROOF_CODE == "2")||(MEDI_PROOF_CODE == "3")||(MEDI_PROOF_CODE == "4")||(MEDI_PROOF_CODE == "5")) {

			if 	(gubun == "A020") {

					setFieldValue("S2_MEDI_REGI_NO", i, "");
					setFieldValue("S2_MEDI_NAME", i, "");
			}
				document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").readOnly = false;
				document.getElementById("S2_TROW" + i + "_MEDI_NAME").readOnly = false;
				document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").style.background = "#FFFFFF";
				document.getElementById("S2_TROW" + i + "_MEDI_NAME").style.background = "#FFFFFF";

		// 1.국세청자료 입력불가
		} else if ((MEDI_PROOF_CODE == "1")) {

			if 	(gubun == "A020") {

					setFieldValue("S2_MEDI_REGI_NO", i, "*");
					setFieldValue("S2_MEDI_NAME", i, "*");
			}

				document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").readOnly = true;
				document.getElementById("S2_TROW" + i + "_MEDI_NAME").readOnly = true;
				document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_MEDI_NAME").style.background = "#C0C0C0";

		}
		
		if 	(e_file == "Y") {
		
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_PROOF_CODE").disabled = true;
			document.getElementById("S2_TROW" + i + "_MEDI_CNT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_COST").readOnly = true;			
			document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_NAME").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_SPECT").disabled = true;
			document.getElementById("S2_TROW" + i + "_MEDI_NONPREG").disabled = true;

			document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_CNT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_COST").style.background = "#C0C0C0";		
		

		}	
	
		
}

function NTS_DATA_GUBUN(){

	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	var FieldValue = getFieldValue(ele.name, RowCnt);
	var MEDI_PROOF_CODE = getFieldValue("S2_MEDI_PROOF_CODE",RowCnt);
	var E_FILE_YN = getFieldValue("S2_E_FILE_YN",RowCnt);	

		if(MEDI_PROOF_CODE=="1"){
			setFieldValue("S2_NTS_DATA_GUBUN", RowCnt, "A020");
		}else{
			setFieldValue("S2_NTS_DATA_GUBUN", RowCnt, "A010");
		}

		Check_Screen(MEDI_PROOF_CODE,RowCnt,"A020",E_FILE_YN);
}

function delComma(Amt){

	while(Amt.indexOf(",")!=-1){
			Amt= Amt.replace(",","");
	}
	return Amt;
}

function afterinitializeScreen(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){

		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);

		if (e_file_yn == "Y"){
		
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_PROOF_CODE").disabled = true;
			document.getElementById("S2_TROW" + i + "_MEDI_CNT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_COST").readOnly = true;			
			document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_NAME").readOnly = true;
			document.getElementById("S2_TROW" + i + "_MEDI_SPECT").disabled = true;
			document.getElementById("S2_TROW" + i + "_MEDI_NONPREG").disabled = true;

			document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_CNT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_COST").style.background = "#C0C0C0";
		}
	}
//화면에서 디폴트로 10행(RowCnt_basic)의 입력행을 만들어 준다.
	var Display_OffType = getValue("S1_DISPLAY_OFFTYPE");

	if (Display_OffType == "N") {

			var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

				for(var i=1;i<=rcnt;i++){
					var conf = getFieldValue("S2_BORA_CONFIRM",i);
					var mode = getFieldValue("S2_BORA_MODE",i);
					var MEDI_PROOF_CODE = getFieldValue("S2_MEDI_PROOF_CODE",i);
					var E_FILE_YN = getFieldValue("S2_E_FILE_YN",i);					

					Check_Screen(MEDI_PROOF_CODE,i,"A010",E_FILE_YN);

				}

//화면에서 디폴트로 10행(RowCnt_basic)의 입력행을 만들어 준다.
		var RowCnt_basic = 10;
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

	document.getElementById("S2_TROW" + rcnt + "_MEDI_REGI_NO").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_MEDI_NAME").style.background = "#FFFFFF";

	document.getElementById("S2_TROW" + rcnt + "_MEDI_CNT").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_MEDI_COST").style.background = "#FFFFFF";

}

</script>

<%
	DIM COM_CODE	,BASE_YEAR	,EMP_NO,	Medi_Reenter_Yn

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF
	EMP_NO =BoraGetValue(BoraInit, "EMP_NO")
	If Emp_No = "" Then
		Emp_No = Request("EMP_NO")
	End If

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR")
	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF
	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2011"
	END IF

	DIM DISPLAY_OFFTYPE,PRINT_YN

	' 2007년 연말정산 3차 수정분 2007-11-28 권철규
	' 의료비 재입력 가능여부를 가지고온다.
	' 재입력 여부가 Y 의료비 내역만 입력할수 있다.

	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & " 			  WHEN ISNULL(C.MEDI_REENTER_YN,'N') = 'Y' THEN 'N'	"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,ISNULL(A.PRINT_YN,'N') AS PRINT_YN "
	sDef = sDef & " FROM 	TB6006 A "
	sDef = sDef & " 		INNER JOIN ASP_COMMON.DBO.TB7001 B "
	sDef = sDef & " 		ON	A.COM_CODE = B.COM_CODE "
	sDef = sDef & " 		LEFT OUTER JOIN TB6001 C "
	sDef = sDef & " 		ON A.COM_CODE = C.COM_CODE 	"
	sDef = sDef & " 		AND A.EMP_NO = 	C.EMP_NO 	"
	sDef = sDef & " 		AND A.BASE_YEAR = C.BASE_YEAR "
	sDef = sDef & " WHERE 	1=1 "
	sDef = sDef & "		AND	A.COM_CODE = '" & Com_Code & "'"
	sDef = sDef & "		AND	A.EMP_NO = '"& Emp_No &"'"
	sDef = sDef & "		AND	A.BASE_YEAR = '"& BASE_YEAR &"'"

	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		PRINT_YN = Rs("PRINT_YN")
	Else
		DISPLAY_OFFTYPE = "Y"
		PRINT_YN = "N"
	End If
	RS.CLOSE
	
	DIM Agreement_MT
	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			ISNULL(Agreement_MT,'N') AS AGREEMENT_MT "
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
		sDef = sDef & " FROM 	TB6033 													"
		sDef = sDef & " WHERE 	1=1														"
		sDef = sDef & "	AND		COM_CODE = '" & Com_Code & "' 							"
		sDef = sDef & "	AND 	EMP_NO = '" & Emp_No & "'								"
		sDef = sDef & "	AND 	BASE_YEAR = '" & Base_Year & "' 						"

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
	sDef = sDef & " SELECT	 																											    "
	sDef = sDef & "			 ''																								AS BORA_CONFIRM         "
	sDef = sDef & "			,''																								AS BORA_MODE            "
	sDef = sDef & "			,1																								AS BORA_SER             "
	sDef = sDef & "			,'"& COM_CODE &"'																				AS COM_CODE             "
	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YEAR            "
	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YYMM            "
	sDef = sDef & "			,'"& EMP_NO &"'																					AS EMP_NO               "
	sDef = sDef & "			,DBO.F_BEFORE_WORK_TB6006('"& COM_CODE &"', '"& BASE_YEAR &"', '"& EMP_NO &"', '의료비')		AS RMK		    "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A020','A010','')	AS ETC_MEDI_AMT	    "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A020','A020','')	AS NTS_MEDI_AMT	    "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A020','A030','')	AS ERR_MEDI_AMT	    "
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'																		AS DISPLAY_OFFTYPE	    "

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

	PRINT_YN = "N"

%>
<body oncontextmenu='return false' ondragstart='return false' onselectstart='return false' BGCOLOR="#FFFFFF" onload="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"DISPLAY_OFFTYPE",1)%>
<%=BoraGetTag(Rs,"BASE_YYMM",1)%>
</div>
	<div CLASS="BUTTON_DIV">
<%	If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>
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
		<TR>
			<TD align="left">
				<font color="blue">
				※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>
				※주민번호 입력란을 더블클릭하시면 등록된 대상자를 선택하실 수 있습니다.<br>
				※공제항목 등록은 최대 10건 이내로 입력 후 저장해 주시기 바랍니다. 저장건수가 초과할 경우 정상적으로 저장되지 않을 수 있습니다.<br>
				※일반자료의 내역을 입력할 때에는 국세청자료와 중복되지 않는 자료만 입력하며 상호와 사업자번호를 반드시 입력해 주십시오.<br>
				※국세청 자료 입력 시에는 대상자 별로 총액을 입력 하시고 상호와 사업자 번호는 입력하지 않으셔도 됩니다.<br>
				</font>
				<font color="red">
				※주민등록번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
				※처리 결과가 "오류" 및 "공백"인 금액은 소득공제신고서 출력및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>				
				※ 국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
		        ※ 2014년도 미근로기간에 납입(사용)한 금액과 기타(회사지원 등)금액은 해당 제외금액 항목에 입력하여 주시기 바랍니다.
				</font>				
			</td>
		</TR>
	</TABLE>
<%	Else
		If Display_OffType = "Y" Then %>
		<table class="BORABUTTONTABLE">
			<TR>
				<TD align="right">
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
				</TD>
			</TR>
			<TR>
				<TD align="left">
					<font color="blue">※서류제출기한이 마감되었습니다.</font>
				</td>
			</TR>
	</TABLE>
<%		ElseIf Print_YN = "Y" Then %>
		<table class="BORABUTTONTABLE">
			<TR>
				<TD align="right">
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
				</TD>
			</TR>
			<TR>
				<TD align="left">
					<font color="blue">※이미 소득공제 신고서를 출력하셨습니다.</font>
				</td>
			</TR>
	</TABLE>
<%		ElseIf AGREEMENT_MT = "Y" Then %>
		<table class="BORABUTTONTABLE">
			<TR>
				<TD align="right">
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
				</TD>
			</TR>				
			<TR>
				<TD align="left">
					<font color="blue">※수기입력으로 등록하였습니다.</font>
				</td>
			</TR>				
	</TABLE>
<%		End if
	End If   %>
	</div>
<br>
<div align="center" ID="S1">

	<TABLE CLASS="BORAWRITETABLE">
		<TR>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("ETC_MEDI_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_MEDI_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("NTS_MEDI_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_MEDI_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:19%"><%=BoraGetLabel("ERR_MEDI_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ERR_MEDI_AMT",1)%></TD>
		</TR>
	</TABLE>

</div><br>
<div align="center" ID="S2">
	<%
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.Com_Code 																						AS COM_CODE		"
		sDef = sDef & "			,A.Emp_No 																							AS EMP_NO		"
		sDef = sDef & "			,A.Base_Year 																						AS BASE_YEAR		"
		sDef = sDef & "			,A.Num 																								AS NUM			"
		sDef = sDef & "			,B.RELATION																							AS RELATION		"
		sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','06',B.RELATION) 														AS RELATION_NAME	"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010')  												AS JUMIN_NO		"
		sDef = sDef & "			,A.Medi_Regi_No 																					AS MEDI_REGI_NO		"
		sDef = sDef & "			,CASE WHEN ISNULL(B.JUMIN_NO,'') = '' THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END 	AS K_NAME		"
		sDef = sDef & "			,B.Handi 																							AS HANDI		"
		sDef = sDef & "			,A.Medi_Name 																						AS MEDI_NAME		"
		sDef = sDef & "			,A.Medi_Detail 																						AS MEDI_DETAIL		"
		sDef = sDef & "			,A.Medi_Card_CNT 																					AS MEDI_CARD_CNT	"
		sDef = sDef & "			,A.Medi_Card_Cost 																					AS MEDI_CARD_COST	"
		sDef = sDef & "			,ISNULL(A.Medi_Cnt,0)																				AS MEDI_CNT		"
		sDef = sDef & "			,ISNULL(A.Medi_Cost,0)																				AS MEDI_COST		"
		sDef = sDef & "			,A.Medi_Spect 																						AS MEDI_SPECT		"
		sDef = sDef & "			,A.Medi_nonpreg 																					AS MEDI_NONPREG		"
		sDef = sDef & "			,A.TAX_DEDU_NUM																						AS TAX_DEDU_NUM		"
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')																				AS E_FILE_YN		"
		sDef = sDef & "			,ISNULL(A.APPLY_YN,'')																				AS APPLY_YN		"
		sDef = sDef & "			,ISNULL(A.MEDI_COST_EXC_1,0)																		AS MEDI_COST_EXC_1	"
		sDef = sDef & "			,ISNULL(A.MEDI_COST_EXC_2,0)																		AS MEDI_COST_EXC_2	"

		If Display_OffType = "N" AND PRINT_YN = "N" Then
			sDef = sDef & "			,A.NTS_DATA_GUBUN "
			sDef = sDef & "			,A.MEDI_PROOF_CODE	AS MEDI_PROOF_CODE	"
		Else
			sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','132',A.NTS_DATA_GUBUN) AS NTS_DATA_GUBUN "
			sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','166',A.MEDI_PROOF_CODE) AS MEDI_PROOF_CODE "
		End If

		sDef = sDef & " FROM	TB6007 A	"
		SDEF = SDEF & " 	LEFT OUTER JOIN TB6008 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE 	= '"& COM_CODE &"'"
		sDef = sDef & "		AND A.EMP_NO 	= '"& EMP_NO &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"

		sDef = sDef & "	ORDER BY A.E_FILE_YN,  A.APPLY_YN , A.MEDI_PROOF_CODE,A.TAX_DEDU_NUM"

		If Display_OffType = "N"  AND PRINT_YN = "N" Then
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
