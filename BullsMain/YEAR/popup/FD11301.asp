<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>의료비등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">

<script language="javascript">

/******* 자료사전 *******/
function dataViewerSet(fieldName)
{

		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_1");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			/*
				2009-12-07 권철규 
				특별공제 관련 로직수정 	 
				BoraData.addQuery("(Isnull(A.WITH_GUBUN,'N') NOT IN ('N') OR MEDI_YN = 'Y' )");
			*/	
			BoraData.addQuery("RELATION IS NOT NULL");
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
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,0),'A010')");

			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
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
function ADDHYPEN(el){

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
	var sumamt = 0;
	var spectamt = 0;
	var CheckString1 = "";	
	var CheckString2 = "";		
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var tamt = delComma(getFieldValue("S2_MEDI_COST",i));
		var camt = delComma(getFieldValue("S2_MEDI_CARD_COST",i));		
		var spect = getFieldValue("S2_MEDI_SPECT",i);
		var MediRegiNo = getFieldValue("S2_MEDI_REGI_NO",i);
		var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);
		if ( TaxDeduNum == "" ) TaxDeduNum = "0" ;
			
		var MediName = getFieldValue("S2_MEDI_NAME",i);
		var NtsDataGubun = getFieldValue("S2_NTS_DATA_GUBUN",i);	
		var medi_cost_exc_1 = delComma(getFieldValue("S2_MEDI_COST_EXC_1",i));
		var medi_cost_exc_2 = delComma(getFieldValue("S2_MEDI_COST_EXC_2",i));		
		var Num = getFieldValue("S2_NUM",i);
		if ( Num == "" ) Num = "0" ;

		if ( tamt == "" ) tamt = "0";		
		if ( medi_cost_exc_1 == "" ) medi_cost_exc_1 = "0";
		if ( medi_cost_exc_2 == "" ) medi_cost_exc_2 = "0";
		
		if (tamt < 0){
			alert("의료비금액은 마이너스를 입력하실 수 없습니다.");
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

		while(camt.indexOf(",")!=-1){
			camt = camt.replace(",","");
		}
		

		if(conf=="Y"){
			// 2008-11-11 의료증빙코드에 따라 국세청자료 구분 데이터 셋팅 양진원/정원식
			var MEDI_PROOF_CODE = getFieldValue("S2_MEDI_PROOF_CODE",i);

			if(MEDI_PROOF_CODE=="1"){
				setFieldValue("S2_NTS_DATA_GUBUN", i, "A020");
			}else{
				setFieldValue("S2_NTS_DATA_GUBUN", i, "A010");
			}

			var jno = getFieldValue("S2_JUMIN_NO",i);
			var rno = getFieldValue("S2_MEDI_REGI_NO",i);
			
			/* 
				의료비 금액이 0이어도 인정한다.
				2007-12-27 권철규
			
			//의료비금액 체크 현금또는 신용카드 둘중하나에는 금액이 존재해야 함.
			if( eval(tamt) + eval(camt) == 0 ) {
				alert("현금사용액 또는 신용카드사용액 둘 중 한곳은 의료비금액을 입력하여야 합니다.");		
				document.getElementById("S2_TROW" + i + "_MEDI_COST").focus();		
				return false;			
			}
			
			
			*/
			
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

			/* 제외금액/수정금액 초과방지 추가 2010-12-29 권철규 */
				if (eval(tamt) < eval(medi_cost_exc_1) + eval(medi_cost_exc_2)) {
					alert("제외금액의 합이 의료비 금액을 초과 하였습니다.");
					document.getElementById("S2_TROW" + i + "_MEDI_COST_EXC_1").focus();
					return false;
				}
/*  2007년도 연말정산개발1차분에 포함되었으나  체크로직 및 퍼포먼스 문제로 2차개발협의시 우선 삭제  20071106 정원식/함용철/하창연

			// 해당건에 대한 기존 저장데이타 중 비즈니스체크 로직을 실행	
			var BoraData = new DataDictionary("G_FD11031_3");
			BoraData.sheet = "1";
			BoraData.controltype = "F";
		
			BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));		
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
			BoraData.addPara("NUM",Num );
			BoraData.addPara("MEDI_REGI_NO",MediRegiNo);
			BoraData.addPara("TAX_DEDU_NUM",TaxDeduNum);			
			BoraData.addPara("NTS_DATA_GUBUN",NtsDataGubun);	
			BoraData.addPara("MEDI_SPECT",spect);				
					
			var DataValue = SelectData(BoraData);
			
			var ReturnValue = SelectValue(DataValue,"RETURN_VALUE");


			
			if( ReturnValue  == "A001" ) {
				
					alert("저장된 데이타 중 동일한 사업자번호로 등록된 다른자료(일반자료Or국세청자료)가 존재합니다. \n\n추가분은 [국세청추가분]으로 입력하여 주시기 바랍니다.");
					document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").focus();
					return false;	

			} else if ( ReturnValue  == "A002" ) {
				
					alert("저장된 데이타 중 동일한 사업자번호와 대상자가 존재합니다. \n\n기 입력한 내용에 합산하여 주십시오.");
					document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").focus();
					return false;
			}
		
			if ( NtsDataGubun == "A010" && NtsDataGubun == "A030") {
					CheckString1 = MediRegiNo + "A020"  ;
			} else {
					CheckString1 = MediRegiNo + "A010"  ;
			}		
			CheckString2 = MediRegiNo + TaxDeduNum + spect ;			


			var checkResult1;
			checkResult1 = CheckIdentityYn1(CheckString1,i);
			// 현재화면에 동일사업자등록번호/동일주민번호자 체크
			if 	( checkResult1  == "Y" ) {
					alert("저장된 데이타 중 동일한 사업자번호로 등록된 다른자료(일반자료Or국세청자료)가 존재합니다. \n\n추가분은 [국세청추가분]으로 입력하여 주시기 바랍니다.");
					return false;
			}	


			// 현재화면에 동일사업자등록번호/동일주민번호자 체크 , 안경분 추가
			var checkResult2;
			checkResult2 = CheckIdentityYn2(CheckString2,i);			
			if 	( checkResult2  == "Y" ) {
					alert("입력/수정된 화면 데이타중 동일한 사업자번호와 대상자가 있습니다.\n\n기입력한 내용에 합산하여 주십시오.");
					return false;
			}

*/
			
		}
		
	}	
	

	// 마지막 메세지 문구 띄우기
//	var AlertMessage;
//	AlertMessage = "의료비는 이용한 의료기관의 사업자번호를 모두 입력해 주셔야 합니다.";
//	AlertMessage += "\n\n본 자료는 국세청 전산실로 제출되어지는 자료인 관계로";
//	AlertMessage += "\n\n증빙서류 제출시(의료비 영수증 등) 본 화면에서 사업자번호가 등록된 의료기관의 사용액만 인정되며, ";
//	AlertMessage += "\n\n사업자번호가 등록되지 않은 증빙서류는 인정받지 못하십니다. ";
//
//	alert(AlertMessage);

	var s3_conf = getValue("S3_BORA_CONFIRM");

	if (s3_conf == "Y"){
		after_EditSendData();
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
***/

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
	var BoraData = new DataDictionary("G_FD11001_1");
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
}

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

	/*
		사업자 등록번호 체크 회피로직 방지룰 추가.
		2010-02-04 권철규 
		-- 사업자 번호를  0으로 채우면 체크룰을 회피 할수 있었으나 이를 막기 위해 사업자 번호를 0으로 채울시 
		   잘못된 사업자 번호로 인정 경고메세지를 보여준다. 
	*/	
	if (cdV == "0000000000") {
		return false;	
	}else if (cdV == "000000000") {
		return false;	
	}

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
		var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
		
		ActionUrl = ActionUrl + "?Open_Ref=human"

		opener.form.action=ActionUrl;
		opener.form.submit();
}

function Recovery(){
	var check_row_i = 0;
	var conMsg = "";
	
	var RowCnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=RowCnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var MEDI_COST2 = getFieldValue("S2_MEDI_COST2",i);
		if(conf=="Y"){

			setFieldValue("S2_BORA_MODE", i, "UPD");
			setFieldValue("S2_MEDI_COST", i, MEDI_COST2);
			check_row_i = check_row_i + 1
		}
	}	

	if (check_row_i == 0 ){
		alert("원상복구할 데이터를 하나 이상 선택 하셔야 합니다.");
		return false;
	} else {
	SendData();
	}
}

//  화면 필드 음영,ReadOnly control
//  2008년 연말정산 추가 2009-01-02 양진원
function Check_Screen(k,c,g){

		var MEDI_PROOF_CODE = k;
		var i = c;		
		var gubun = g;			// A010 -- 조회, A020 -- 입력	
	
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
} 

function NTS_DATA_GUBUN(){

	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	var FieldValue = getFieldValue(ele.name, RowCnt);
	var MEDI_PROOF_CODE = getFieldValue("S2_MEDI_PROOF_CODE",RowCnt);

		if(MEDI_PROOF_CODE=="1"){
			setFieldValue("S2_NTS_DATA_GUBUN", RowCnt, "A020");
		}else{
			setFieldValue("S2_NTS_DATA_GUBUN", RowCnt, "A010");
		}

		Check_Screen(MEDI_PROOF_CODE,RowCnt,"A020");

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
			
			document.getElementById("S2_TROW" + i + "_MEDI_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_CNT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_MEDI_COST").style.background = "#C0C0C0";			
		}
	}

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

		for(var i=1;i<=rcnt;i++){
			var conf = getFieldValue("S2_BORA_CONFIRM",i);
			var mode = getFieldValue("S2_BORA_MODE",i);
			var MEDI_PROOF_CODE = getFieldValue("S2_MEDI_PROOF_CODE",i);

			Check_Screen(MEDI_PROOF_CODE,i,"A010");		

		}

//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.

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

function afterRowInsert() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	document.getElementById("S2_TROW" + rcnt + "_MEDI_REGI_NO").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_MEDI_NAME").style.background = "#FFFFFF";
	
	
	document.getElementById("S2_TROW" + rcnt + "_MEDI_CNT").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_MEDI_COST").style.background = "#FFFFFF";	
	
	document.getElementById("S2_TROW"+rcnt+"_MODIFY_YN").innerHTML = "<img border=0 src=../images/Modify_btn2.gif>"
	document.getElementById("S2_TROW" + rcnt + "_MEDI_REGI_NO").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_MEDI_NAME").style.background = "#FFFFFF";
}

/*--------------------------------------------------정정내역 스크립트-------------------------------------------------------*/

function BatchProcess(Gubun) {

	if ( Gubun == "Delete" && confirm("정정내역을 삭제하시겠습니까?") == true) {


			var BoraData = new DataDictionary("G_FD06010_A001");

			BoraData.sheet = "1";
			BoraData.controltype = "F";

			BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
			BoraData.addPara("BASE_YEAR",getValue("S3_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S3_EMP_NO"));
			BoraData.addPara("PROGRAM_NAME","FD06011");
			BoraData.addPara("WORKER","<%=BORAUSERID%>");						
			
			var DataValue = SelectData(BoraData);
			
			var ReturnMessage = SelectValue(DataValue,"RETURNMESSAGE");

			alert(ReturnMessage);
			SearchData();		
	
	} 	

}

function CHANGE_WORKER(){

	var fieldName = event.srcElement.name;
	var fieldLen = fieldName.length;
	var changeField = "S3_WORKER_" + fieldName.substring(8,fieldLen);

	setValue(changeField, "<%=SESSION("USER_ID")%>");	

}

function after_EditSendData(){

	var BoraData = new DataDictionary("G_FD06010_A001");

	BoraData.sheet = "1";
	BoraData.controltype = "F";

	BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
	BoraData.addPara("BASE_YEAR",getValue("S3_BASE_YEAR"));
	BoraData.addPara("EMP_NO",getValue("S3_EMP_NO"));
	BoraData.addPara("PROGRAM_NAME","");
	BoraData.addPara("WORKER","<%=BORAUSERID%>");	
	
	var DataValue = SelectData(BoraData);	
}
</script>

<%	


	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,SEARCH_GUBUN
	DIM AP_RECV_DATE

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 	

	If Emp_No = "" Then 
		EMP_NO =REQUEST("EMP_NO") 	
	End If 
	

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF
	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2013"
	END IF	
	
	SEARCH_GUBUN =BoraGetValue(BoraInit, "SEARCH_GUBUN") 	
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = REQUEST("SEARCH_GUBUN")
	END IF
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = "A001"
	END IF
	
	'=== 추가서류 검토일이 끝나면 아르바이트 수정 제한 ===
	sDef = ""
	sDef = sDef & " SELECT AP_RECV_DATE "
	sDef = sDef & " FROM 	COMMON.DBO.TB7001 "
	sDef = sDef & "	WHERE 	COM_CODE = '"& Com_Code &"'"

	Set Rs = Dbcon.Execute(sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then
		AP_RECV_DATE = Rs("AP_RECV_DATE")
	End If
	
	Rs.Close
	
	sDef = ""                              
	sDef = sDef & " SELECT	 																											    "
	sDef = sDef & "			 ''																								AS BORA_CONFIRM         "
	sDef = sDef & "			,''																								AS BORA_MODE            "
	sDef = sDef & "			,1																								AS BORA_SER             "
	sDef = sDef & "			,'"& COM_CODE &"'																				AS COM_CODE             "
	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YEAR            "
	sDef = sDef & "			,'"& EMP_NO &"'																					AS EMP_NO               "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A020','A010','')				AS ETC_MEDI_AMT         "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A020','A020','')				AS NTS_MEDI_AMT	    "
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
</div>
<div CLASS="BUTTON_DIV">
<table width=100%>
	<TR>
		<% 'If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
		<!--
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"><%=BoraGetLabel("SEARCH_GUBUN",1)%><%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		-->
		<% 'Else %>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"><%=BoraGetLabel("SEARCH_GUBUN",1)%><%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<% 'End If %>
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
		        ※ 2013년도 미근로기간에 납입(사용)한 금액과 기타(회사지원 등)금액은 해당 제외금액 항목에 입력하여 주시기 바랍니다.
				</font>				
		</td>
	</TR>	
</TABLE>
</div><br>
<div align="center" ID="S1">
	<TABLE CLASS="BORAWRITETABLE">
		<TR>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:20%"><%=BoraGetLabel("ETC_MEDI_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:30%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_MEDI_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:20%"><%=BoraGetLabel("NTS_MEDI_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:30%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_MEDI_AMT",1)%></TD>
		</TR>
	</TABLE>

</div><br>
<div align="center" ID="S2">
	<%	
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.Com_Code 		AS COM_CODE									"
		sDef = sDef & "			,A.Emp_No 			AS EMP_NO									"
		sDef = sDef & "			,A.Base_Year 		AS BASE_YEAR								"
		sDef = sDef & "			,A.Num 				AS NUM										"		
		sDef = sDef & "			,B.RELATION			AS RELATION									"
		sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','06',B.RELATION) 	AS RELATION_NAME"
		'주민등록 번호 암/복호화 2010-09-03 권철규 
		'sDef = sDef & "		,B.JUMIN_NO  		AS JUMIN_NO														"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(B.JUMIN_NO,0),'A010') 	AS	JUMIN_NO	"
		sDef = sDef & "			,A.Medi_Regi_No 	AS MEDI_REGI_NO								"
		sDef = sDef & "			,B.K_NAME  			AS K_NAME									"
		sDef = sDef & "			,B.Handi 			AS HANDI									"
		sDef = sDef & "			,A.Medi_Name 		AS MEDI_NAME								"
		sDef = sDef & "			,A.Medi_Detail 		AS MEDI_DETAIL								"
		sDef = sDef & "			,A.MEDI_CARD_CNT 	AS MEDI_CARD_CNT							"			
		sDef = sDef & "			,A.MEDI_CARD_COST 	AS MEDI_CARD_COST							"	
		sDef = sDef & "			,A.Medi_Cnt 		AS MEDI_CNT									"
		sDef = sDef & "			,A.Medi_Cost 		AS MEDI_COST								"
		sDef = sDef & "			,A.Medi_Spect 		AS MEDI_SPECT								"
		sDef = sDef & "			,A.Worker 			AS WORKER									"
		sDef = sDef & "			,A.work_time 		AS WORK_TIME								"
		sDef = sDef & "			,A.TAX_DEDU_NUM		AS TAX_DEDU_NUM								"				
		sDef = sDef & "			,A.NTS_DATA_GUBUN	AS NTS_DATA_GUBUN							"
		sDef = sDef & "			,A.MEDI_PROOF_CODE	AS MEDI_PROOF_CODE							"
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')		AS E_FILE_YN						"								
		sDef = sDef & "			,ISNULL(A.MEDI_COST_EXC_1,0)																		AS MEDI_COST_EXC_1	"
		sDef = sDef & "			,ISNULL(A.MEDI_COST_EXC_2,0)																		AS MEDI_COST_EXC_2	"
		sDef = sDef & "			,CASE WHEN ISNULL(A.MEDI_COST,0) - ISNULL(A.MEDI_COST_EXC_1,0) - ISNULL(A.MEDI_COST_EXC_2,0) <> ISNULL(A.I_MEDI_COST,0) THEN '<img border=0 src=../images/Modify_btn.gif>' ELSE '<img border=0 src=../images/Modify_btn2.gif>' END AS	MODIFY_YN	"
		sDef = sDef & " FROM	TB6003 A														"
		sDef = sDef & " 		LEFT OUTER JOIN TB6004 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "		AND (('"& SEARCH_GUBUN &"' = 'A001' AND 1 = 1 ) OR ('"& SEARCH_GUBUN &"' = 'A002' AND ISNULL(A.MEDI_COST,0) - ISNULL(A.MEDI_COST_EXC_1,0) - ISNULL(A.MEDI_COST_EXC_2,0) <> ISNULL(A.I_MEDI_COST,0)))	"

'		sDef = sDef & "	ORDER BY A.NTS_DATA_GUBUN,A.TAX_DEDU_NUM, A.MEDI_REGI_NO "
'		sDef = sDef & "	ORDER BY A.NTS_DATA_GUBUN,A.TAX_DEDU_NUM, B.JUMIN_NO"
		'sDef = sDef & "	ORDER BY A.MEDI_PROOF_CODE,A.TAX_DEDU_NUM, B.JUMIN_NO"
		sDef = sDef & "	ORDER BY A.MEDI_PROOF_CODE,A.TAX_DEDU_NUM, COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(B.JUMIN_NO,0),'A010') "		

		call BoraDetailSheetGen	(sDef, BoraInit, 31, 2)    

	%>
</div>
<BR>
<div CLASS="BUTTON_DIV">
	<table width=100%>
		<TR>
			<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
			<TD align="right">
				<!-- Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="test" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:Jumin_Check('721327-2830512');" -->
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
			<% Else %>
			<TD align="right">
				<!-- Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="test" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:Jumin_Check('721327-2830512');" -->
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
			<% End If %>
		</TR>
	</TABLE>
</div>	

<%

Rs.Close

	SDEF = ""	
	SDEF = SDEF & " EXEC P_FD06010_A002 					"
	SDEF = SDEF & " 		 @COM_CODE = '"& COM_CODE &"'	"
	SDEF = SDEF & " 		,@BASE_YEAR = '"& BASE_YEAR &"'	"
	SDEF = SDEF & " 		,@EMP_NO = '"& EMP_NO &"'		"		


	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
		

%>
<DIV STYLE=DISPLAY:NONE>
<%=BoraGetTag(Rs,"BORA_CONFIRM",3)%>
<%=BoraGetTag(Rs,"BORA_MODE",3)%>
<%=BoraGetTag(Rs,"BORA_SER",3)%>

<%=BoraGetTag(Rs,"BASE_YEAR",3)%>
<%=BoraGetTag(Rs,"EMP_NO",3)%>
<%=BoraGetTag(Rs,"K_NAME",3)%>

<%=BoraGetTag(Rs,"WORKER_MEDI_COST1",3)%>
<%=BoraGetTag(Rs,"WORKER_MEDI_COST2",3)%>
<%=BoraGetTag(Rs,"WORKER_MEDI_COST3",3)%>

<%=BoraGetTag(Rs,"MEDI_COST3",3)%>
<%=BoraGetTag(Rs,"NOTE_MEDI_COST3",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_MEDI_COST3",3)%>

<%=BoraGetTag(Rs,"WORKER",3)%>

<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
<%=BoraGetTag(Rs,"ADDDOCU_MEDI_COST",3)%>
</div>

<DIV class="MASTER_DIV" align='center' id="S3">
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:700" border="1" bordercolor="#C3C3C3">
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%;  HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경전금액</TD>
		<TD STYLE="WIDTH:8%;  HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경후금액</TD>
		<TD STYLE="WIDTH:42%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정정사유</TD>	
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">입력자</TD>
	</TR>	
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="4">
		의료비공제</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">
		본인/경로</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"MEDI_COST1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_MEDI_COST1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%=BoraGetTag(Rs,"NOTE_MEDI_COST1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_MEDI_COST1",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">
		장애의료비</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"MEDI_COST2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_MEDI_COST2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%=BoraGetTag(Rs,"NOTE_MEDI_COST2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_MEDI_COST2",3)%></TD>			
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">
		그밖의<br>
		공제대상자의료비</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"MEDI_COST3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_MEDI_COST3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%=BoraGetTag(Rs,"NOTE_MEDI_COST3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_MEDI_COST3",3)%></TD>			
	</TR>
</TABLE>
</DIV>

<%
	Call BoraScreenInfo(3,1)
%>

<div CLASS="BUTTON_DIV" align='center'>
<table STYLE="WIDTH:100%">
	<TR>
			<% If (AP_RECV_DATE < Left(Now(),10) AND (UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" OR UCASE(LEFT(Session("User_Id"),7)) = "PAYTEMP")) OR (UCASE(Session("User_Id")) <> "PAYTEMP31" OR UCASE(Session("User_Id")) <> "PAYTEMP32" OR UCASE(Session("User_Id")) <> "PAYTEMP33" OR UCASE(Session("User_Id")) <> "PAYTEMP34") Then %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<% Else %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick="javascript:SendData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<% End If %>
	</TR>
</TABLE>
</div>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
