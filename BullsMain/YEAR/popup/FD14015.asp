<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<script LANGUAGE="javascript" src="/Boraj/juminCheck.js"></script>

<html>
<head>
<title>보험료공제등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">
var err_Msg = "";
var Err_Gubun = "";		


/******* 자료사전 *******/
function dataViewerSet(fieldName)
{
		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6008_5");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
		//	BoraData.addCondition(new Condition("Isnull(A.WITH_GUBUN,'N')", OPERATION_EQUALS, "'Y'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			BoraData.addMapping("S2_HANDI", "HANDI");
			
//			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("400");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		
		if(fieldName == "S2_JUMIN_NO1"){
			var BoraData = new DataDictionary("D_TB6008_5");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
		//	BoraData.addCondition(new Condition("Isnull(A.WITH_GUBUN,'N')", OPERATION_EQUALS, "'Y'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO1", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME1", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM1", "NUM");
			BoraData.addMapping("S2_HANDI1", "HANDI");
			
//			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("400");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
}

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

function beforeSendData(){



	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	err_Msg = "";	
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var jno = getFieldValue("S2_JUMIN_NO",i);
		var jno1 = getFieldValue("S2_JUMIN_NO1",i);
		var k_name = getFieldValue("S2_K_NAME",i);
		var k_name1 = getFieldValue("S2_K_NAME1",i);
		var ndg = getFieldValue("S2_NTS_DATA_GUBUN",i);
		var eia = delComma(getFieldValue("S2_ETC_INSU_AMT",i));
		var hia = delComma(getFieldValue("S2_HANDI_INSU_AMT",i));
		var handi = getFieldValue("S2_HANDI",i);
		//var handi = getFieldValue("S2_HANDI",i);
		var handi1 = getFieldValue("S2_HANDI1",i);		
		var basic = getFieldValue("S2_BASIC",i);			 
		var basic1 = getFieldValue("S2_BASIC1",i);			 
		var basic2 = getFieldValue("S2_BASIC2",i);		
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		var apply_yn = getFieldValue("S2_APPLY_YN",i);	
		var k_name = getFieldValue("S2_K_NAME",i);		
		var bora_ser = getFieldValue("S2_BORA_SER",i);		
		var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i); 				
		var tax_dedu_num1  = getFieldValue("S2_TAX_DEDU_NUM1",i); 				
		var tax_dedu_num2  = getFieldValue("S2_TAX_DEDU_NUM2",i); 										
		var e_file_Check = "";			
		
		var etc_insu_amt_exc_1 = delComma(getFieldValue("S2_ETC_INSU_AMT_EXC_1",i));
		var etc_insu_amt_exc_2 = delComma(getFieldValue("S2_ETC_INSU_AMT_EXC_2",i));
		var handi_insu_amt_exc_1 = delComma(getFieldValue("S2_HANDI_INSU_AMT_EXC_1",i));
		var handi_insu_amt_exc_2 = delComma(getFieldValue("S2_HANDI_INSU_AMT_EXC_2",i));
		
		if ( eia == "" ) eia = "0";				
		if ( hia == "" ) hia = "0";				
		if ( etc_insu_amt_exc_1 == "" ) etc_insu_amt_exc_1 = "0";				
		if ( etc_insu_amt_exc_2 == "" ) etc_insu_amt_exc_2 = "0";				
		if ( handi_insu_amt_exc_1 == "" ) handi_insu_amt_exc_1 = "0";				
		if ( handi_insu_amt_exc_2 == "" ) handi_insu_amt_exc_2 = "0";		
		
		if (eia < 0){
			alert("일반보험료는 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_ETC_INSU_AMT").focus();
			return;	
		}
		
		if (etc_insu_amt_exc_1 < 0){
			alert("일반보험료 미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_ETC_INSU_AMT_EXC_1").focus();
			return;	
		}
		
		if (etc_insu_amt_exc_2 < 0){
			alert("일반보험료 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_ETC_INSU_AMT_EXC_2").focus();
			return;	
		}
		
		if (hia < 0){
			alert("장애인 전용보험료는 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_HANDI_INSU_AMT").focus();
			return;	
		}
		
		if (handi_insu_amt_exc_1 < 0){
			alert("장애인보험료 미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_HANDI_INSU_AMT_EXC_1").focus();
			return;	
		}
		
		if (handi_insu_amt_exc_2 < 0){
			alert("장애인보험료 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_HANDI_INSU_AMT_EXC_2").focus();
			return;	
		}
		
		if ((conf=="Y") || (e_file_yn == "Y")) {

			/*
				2010-12-23 권철규 
				계약자, 주,종 피보험자의 주민등록 번호가 비었을 때 전산 파일과 수기 입력은 각각 다른 에러롤 체크한다.
			*/
			
			//전자파일인 경우.
			if (e_file_yn == "Y") {
			
				e_file_Check = "True"			
			
				if ((jno == "") && (k_name != "")) {
					e_file_Check = "False"	
					Err_Gubun = "Family";												
					err_Msg = err_Msg+"[계약자?성명] "+k_name+", [오류내역] 계약자가 부양가족에 등록되지 않은 대상자가 있습니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"
				}

				if ((jno1 == "") && (k_name1 != "")) {
					e_file_Check = "False"	
					Err_Gubun = "Family";												
					err_Msg = err_Msg+"[계약자?성명] "+k_name+", [오류내역] 계약자 및 주피보험자가 부양가족에 등록되지 않은 대상자가 있습니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"															
				}				

				if (jno != "") {
				
					if(Jumin_Check(jno)){
					}else{
						e_file_Check = "False"	
						Err_Gubun = "Family";													
						err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 계약자 주민번호가 잘못되었습니다.\n\n"															
					}	
				
					if (basic  == "N") {
						e_file_Check = "False"
						Err_Gubun = "Family";													
						err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 계약자 및 주(종)피보험자가 기본공제 대상자여야만 공제가능합니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"																
					}
	
				}				


				if (jno1 != "") {
				
					if(Jumin_Check(jno1)){
					}else{
						e_file_Check = "False"	
						Err_Gubun = "Family";													
						err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 주피보험자 주민번호가 잘못되었습니다.\n\n"															
					}		
				
					if (basic1 == "N") {
						e_file_Check = "False"	
						Err_Gubun = "Family";													
						err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 계약자 및 주(종)피보험자가 기본공제 대상자여야만 공제가능합니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"																
					}					
					
				}

				//장애인전용보험료는 비장애인은 등록 할 수 없음.
				//연말정산 수정사항 2010-01-08 권철규 
				//변경전 : 계약자나 피보험자 모두가 비 장애인일 시  장애인 전용보험 입력 할 수 없음(계약자가 장애인이고 피보험자가 장애인이 아니여도 장애인 전용보험 등록 할 수 있음)
				//변경후 : 피보험자가 장애인이 아니면 장애인 전용보험을 등록 할 수  없다.  
				//추가 수정 : 주,부 피보험자 모두 장애인이 아니면 장애인 보험 등록하지 못한다. 
				if (handi1 != "") {

					if((handi1 == "N") && eval(hia) != 0){			
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}
						
						err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 장애인전용보험료는 비장애인은 등록 할 수 없습니다.\n\n"
					}

				} else if (handi1 != "") {


					if((handi1 == "N") && eval(hia) != 0){			
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}
						
						err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 장애인전용보험료는 비장애인은 등록 할 수 없습니다.\n\n"
					}
				}
				
				if (eval(eia) < eval(etc_insu_amt_exc_1) + eval(etc_insu_amt_exc_2)) {
					e_file_Check = "False"	
					
					if (Err_Gubun == "Family") {
						Err_Gubun = Err_Gubun												
					} else {
						Err_Gubun = "Etc";													
					}

					err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 일반보험료 제외금액의 합이 전자파일의 일반보험료 금액을 초과 하였습니다. \n\n"
				}
				
				if (eval(hia) < eval(handi_insu_amt_exc_1) + eval(handi_insu_amt_exc_2)) {
					e_file_Check = "False"	
					
					if (Err_Gubun == "Family") {
						Err_Gubun = Err_Gubun												
					} else {
						Err_Gubun = "Etc";													
					}
					
					err_Msg = err_Msg+"[계약자 성명] "+k_name+", [오류내역] 장애인보험료 제외금액의 합이 전자파일의 장애인보험료 금액을 초과 하였습니다. \n\n"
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
			
				if ((jno == "") || (tax_dedu_num == "")) {								
				
					alert("계약자 주민등록 번호는 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
					
				} else if ((jno1 == "") || ((tax_dedu_num1 == "") && (tax_dedu_num2 == ""))) {
				
					alert("주 피보험자 또는 부피보험자 중 하나는 필수 입력 입니다.")
					document.getElementById("S2_TROW" + i + "_JUMIN_NO1").focus();		
					return false;			
				} 

				if(Jumin_Check(jno)){
				}else{
					alert("주민번호가 잘못되었습니다");		
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}
								
				if (basic  == "N") {
					alert("계약자가 기본공제 대상자가 아닙니다.");		
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				} else if (basic1 == "N") {
					alert("주피 보험자가 기본공제 대상자가 아닙니다.");		
					document.getElementById("S2_TROW" + i + "_JUMIN_NO1").focus();		
					return false;
				}
				
				if(ndg == ""){
					alert("국세청 자료구분을 선택 하시기 바랍니다.");		
					document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();		
					return false;			
				}
				
				//일반보험료 또는 장애인전용 둘중하나에는 금액이 존재해야 함.
				if( eval(eia) + eval(hia) == 0 ) {
					alert("일반보험료 또는 장애인전용 둘 중 한곳은 보험료 금액을 입력하여야 합니다.");		
					document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT").focus();		
					return false;			
				}
	
				if( eia == "" || hia == "" ) {
					alert("일반보험료 또는 장애인전용 둘 중 한곳은 보험료 금액을 입력하여야 합니다.");		
					document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT").focus();		
					return false;			
				}
	
				//장애인전용보험료는 비장애인은 등록 할 수 없음.
				//연말정산 수정사항 2010-01-08 권철규 
				//변경전 : 계약자나 피보험자 모두가 비 장애인일 시  장애인 전용보험 입력 할 수 없음(계약자가 장애인이고 피보험자가 장애인이 아니여도 장애인 전용보험 등록 할 수 있음)
				//변경후 : 피보험자가 장애인이 아니면 장애인 전용보험을 등록 할 수  없다.  
				//추가 수정 : 주,부 피보험자 모두 장애인이 아니면 장애인 보험 등록하지 못한다. 
				if (handi1 != "") {

					if((handi1 == "N") && eval(hia) != 0){			
						alert("장애인전용보험료는 비장애인은 등록 할 수 없습니다.");
						document.getElementById("S2_TROW" + i + "_HANDI_INSU_AMT").focus();
						return false;
					}

				} else if (handi1 != "") {
				

					if((handi1 == "N") && eval(hia) != 0){			
						alert("장애인전용보험료는 비장애인은 등록 할 수 없습니다.");
						document.getElementById("S2_TROW" + i + "_HANDI_INSU_AMT").focus();
						return false;
					}
				}
		
				if (eval(eia) < eval(etc_insu_amt_exc_1) + eval(etc_insu_amt_exc_2)) {
				
					alert("일반보험료 제외금액의 합이 일반보험료 입력 금액을 초과 하였습니다");
					document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT_EXC_1").focus();	
					return false;									
				}

				if (eval(hia) < eval(handi_insu_amt_exc_1) + eval(handi_insu_amt_exc_2)) {
				
					alert("장애인보험료 제외금액의 합이 장애인보험료 입력 금액을 초과 하였습니다");
					document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT_EXC_1").focus();	
					return false;									
				}		

				setFieldValue("S2_APPLY_YN", i, "Y");									
	
			} // 전자파일 아닌놈 끝.
			
		}
	}	

//alert(err_Msg);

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

/*	
	if (err_Msg != "") {

		if (Err_Gubun != "Family") { 
		
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg
			
			alert(err_Msg);
		
		
		} else {
	
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg+"부양가족 등록 화면으로 이동 하시겠습니까?";
	
			if (confirm(err_Msg)) {
				opener.form.Etc_Info.value = "Open";
				self.close();
			}
		}
	}	
*/	
	SearchData();
	return true;
}

function UpdateMaster(){
	var BoraData = new DataDictionary("G_FD11015_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	BoraData.addPara("PARA2",getValue("S1_EMP_NO"));
	var DataValue = SelectData(BoraData);
	
	var EtcInsuAmt = SelectValue(DataValue,"ETC_INSU_AMT");
	var HandiInsuAmt = SelectValue(DataValue,"HANDI_INSU_AMT");

	if(opener!=null){
		if (opener.form.Etc_Insu_Amt != null){
			
			opener.form.Etc_Insu_Amt.value = addComma(EtcInsuAmt);
			if(EtcInsuAmt==0 && HandiInsuAmt==0){
				opener.form.Etc_Insu_Amt.readOnly = false;
				opener.form.Etc_Insu_Amt.style.borderStyle = "solid";
			}else{
				opener.form.Etc_Insu_Amt.readOnly = true;
				opener.form.Etc_Insu_Amt.style.borderStyle = "none";
				
			}
		}	
		if (opener.form.Handi_Insu_Amt != null){
			opener.form.Handi_Insu_Amt.value = addComma(HandiInsuAmt);
			if(EtcInsuAmt==0 && HandiInsuAmt==0){
				opener.form.Handi_Insu_Amt.readOnly = false;
				opener.form.Handi_Insu_Amt.style.borderStyle = "solid";
			}else{
				opener.form.Handi_Insu_Amt.readOnly = true;
				opener.form.Handi_Insu_Amt.style.borderStyle = "none";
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

function delComma(Amt){

	while(Amt.indexOf(",")!=-1){ 
			Amt= Amt.replace(",",""); 
	}
	
	return Amt;
}

function afterinitializeScreen(){
//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.
	var Display_OffType = getValue("S1_DISPLAY_OFFTYPE");

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	for(var i=1;i<=rcnt;i++){
	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_JUMIN_NO1").readOnly = true;
			document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HANDI_INSU_AMT").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;
			document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HANDI_INSU_AMT").style.background = "#C0C0C0";
		}
	}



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
	document.getElementById("S2_TROW" + rcnt + "_ETC_INSU_AMT").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_HANDI_INSU_AMT").style.background = "#FFFFFF";
}


</script>
<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO

	'********************************** 보험료 등록 화면제약조건 및 체크로직 ****************************
	' PROGRAMID : FD11015 
	' TARGET TABLE : TB6021(보험료세부내역 ipayview)
	' 기초자료 등록 화면에서 년도 값이 넘어 오지 않으면 2008로 셋팅한다.

	' 1차 수정 2007-11-02 양진원
	' 기본공제대상자만 조회리스트에 보여준다.
	' 장애인전용보험료는 장애인으로 체크된 인원만 입력(계약자 or 피보험자)할 수 있도록 체크 및 제어
	' 주민번호, 성명은 계약자주민번호, 계약자, 피보험자주민번호, 피보험자로 필드를 분리
	'*****************************************************************************************************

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
	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,ISNULL(A.PRINT_YN,'N') AS PRINT_YN "
	sDef = sDef & " FROM 	TB6006 A "
	sDef = sDef & " 		INNER JOIN ASP_COMMON.DBO.TB7001 B "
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
		DISPLAY_OFFTYPE = "Y"
		PRINT_YN = "N"
	End If
	RS.CLOSE
	
	DIM Agreement_MT
	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			 IsNull(Agreement_MT,'N') AS Agreement_MT "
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
		sDef = sDef & "	AND 	BASE_YEAR = '" & Base_Year & "' 						"
		sDef = sDef & "	AND 	EMP_NO = '" & Emp_No & "'								"
		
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
	sDef = sDef & " SELECT	 ''																								AS BORA_CONFIRM	"
	sDef = sDef & "			,''																								AS BORA_MODE	"
	sDef = sDef & "			,1																								AS BORA_SER		"
	sDef = sDef & "			,'"& COM_CODE &"'																				AS COM_CODE		"
	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YEAR	"
	sDef = sDef & "			,'"& EMP_NO &"'																					AS EMP_NO		"
	sDef = sDef & "			, DBO.F_BEFORE_WORK_TB6006('"& COM_CODE &"', '"& BASE_YEAR &"', '"& EMP_NO &"', '보험료')		AS RMK		"	
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'																		AS DISPLAY_OFFTYPE	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A010','A010','')	AS ETC_AMT		"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A010','A020','')	AS NTS_AMT		"
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A010','A030','')	AS ERR_AMT		"
	
	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
	
	PRINT_YN = "N"

%>
<body oncontextmenu='return false' ondragstart='return false' onselectstart='return false' BGCOLOR="#FFFFFF" onload="initializeScreen();" oncontextmenu='return false' ondragstart='return false' onselectstart='return false'>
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
				※보험료 공제는 계약자와 피보험자 모두 기본인적공제를 받는 사람이어야 합니다.(대상자 아닐 경우 입력 불가)<br>
				※국세청 자료와 일반자료의 내역을 비교검토하여 동일내역은 한곳의 내용만 입력(국세청 자료 vs 일반자료 中 택1)<br>
				※장애인 보험은 일반보험이 아닌 장애인전용 보험 입니다.<br>
				※보험료 공제대상 한도는 1,000,000원 까지 입니다.<br>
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
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:13%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:13%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:14%"><%=BoraGetLabel("ERR_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ERR_AMT",1)%></TD>
		</TR>
	</TABLE>
</div><br>
<div align="center" ID="S2">
<%	
		sDef = ""
		sDef = sDef & " SELECT	"
		sDef = sDef & " 		 A.COM_CODE																											"
		sDef = sDef & " 		,A.EMP_NO																											"
		sDef = sDef & " 		,A.BASE_YEAR																										"
		sDef = sDef & " 		,A.IDX																												"		
		sDef = sDef & " 		,CASE WHEN ISNULL(B.JUMIN_NO,'') = '' THEN ISNULL(A.TAX_DEDU_NAME,'') ELSE ISNULL(B.K_NAME,'') END 	AS K_NAME 			"
		sDef = sDef & " 		,COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(B.JUMIN_NO,''),'A010')										AS JUMIN_NO			"
		sDef = sDef & " 		,ISNULL(B.HANDI,'')																					AS HANDI			"
		sDef = sDef & " 		,ISNULL(B.BASIC,'')																					AS BASIC			"
		sDef = sDef & " 		,A.TAX_DEDU_NUM																										"
		sDef = sDef & " 		,CASE WHEN ISNULL(C.JUMIN_NO,'') = '' THEN ISNULL(A.TAX_DEDU_NAME1,'') ELSE ISNULL(C.K_NAME,'') END 	AS K_NAME1 			"
		sDef = sDef & " 		,COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(C.JUMIN_NO,''),'A010')										AS JUMIN_NO1			"
		sDef = sDef & " 		,ISNULL(C.HANDI,'')																					AS HANDI1			"		
		sDef = sDef & " 		,ISNULL(C.BASIC,'')																					AS BASIC1			"
		sDef = sDef & " 		,A.TAX_DEDU_NUM1																									"
		sDef = sDef & " 		,ISNULL(D.HANDI,'')																					AS HANDI2			"		
		sDef = sDef & " 		,ISNULL(D.BASIC,'')																					AS BASIC2			"						
		sDef = sDef & " 		,A.TAX_DEDU_NUM2																									"
		sDef = sDef & " 		,ISNULL(A.ETC_INSU_AMT,0)																			AS ETC_INSU_AMT			"
		sDef = sDef & " 		,ISNULL(A.ETC_INSU_AMT_EXC_1,0)																		AS ETC_INSU_AMT_EXC_1		"
		sDef = sDef & " 		,ISNULL(A.ETC_INSU_AMT_EXC_2,0)																		AS ETC_INSU_AMT_EXC_2		"
		sDef = sDef & " 		,ISNULL(A.HANDI_INSU_AMT,0)																			AS HANDI_INSU_AMT		"
		sDef = sDef & " 		,ISNULL(A.HANDI_INSU_AMT_EXC_1,0)																	AS HANDI_INSU_AMT_EXC_1		"
		sDef = sDef & " 		,ISNULL(A.HANDI_INSU_AMT_EXC_2,0)																	AS HANDI_INSU_AMT_EXC_2		"
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')																				AS E_FILE_YN			"
		sDef = sDef & "			,ISNULL(A.APPLY_YN,'')																				AS APPLY_YN			"				

		If Display_OffType = "N" AND PRINT_YN = "N" Then
			sDef = sDef & "		,A.NTS_DATA_GUBUN "	
		Else
			sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','132',A.NTS_DATA_GUBUN) AS NTS_DATA_GUBUN " 
		End If	
		sDef = sDef & " FROM	TB6021 A	"
		sDef = sDef & "			LEFT OUTER JOIN TB6008 B"
		sDef = sDef & "			ON A.COM_CODE = B.COM_CODE"
		sDef = sDef & "			AND A.EMP_NO = B.EMP_NO"
		sDef = sDef	& "			AND A.BASE_YEAR = B.BASE_YEAR"
		sDef = sDef & "			AND A.TAX_DEDU_NUM = B.NUM"

		sDef = sDef & "			LEFT OUTER JOIN TB6008 C"
		sDef = sDef & "			ON A.COM_CODE = C.COM_CODE"
		sDef = sDef & "			AND A.EMP_NO = C.EMP_NO"
		sDef = sDef	& "			AND A.BASE_YEAR = C.BASE_YEAR"
		sDef = sDef & "			AND A.TAX_DEDU_NUM1 = C.NUM"		

		sDef = sDef & "			LEFT OUTER JOIN TB6008 D"
		sDef = sDef & "			ON A.COM_CODE = D.COM_CODE"
		sDef = sDef & "			AND A.EMP_NO = D.EMP_NO"
		sDef = sDef	& "			AND A.BASE_YEAR = D.BASE_YEAR"
		sDef = sDef & "			AND A.TAX_DEDU_NUM2 = D.NUM"		

		sDef = sDef & " WHERE	1=1									"
		sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'		"
		sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'			"
		sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'		"
		
		sDef = sDef & "	ORDER BY A.E_FILE_YN DESC					"
		sDef = sDef & "			,A.APPLY_YN ASC						"		
		sDef = sDef & "			,A.TAX_DEDU_NUM ASC					"		
		
		
		'RESPONSE.WRITE SDEF
		'Response.end
		
		If Display_OffType = "N" AND PRINT_YN = "N" Then
			call BoraDetailSheetGen	(sDef, BoraInit, 20, 2)    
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


