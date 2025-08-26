<!--#include file="../../PayCentero/BoraCommon/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>연금계좌공제</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript" src="/Boraj/juminCheck.js"></script>
<script language="javascript">
var err_Msg = "";

/******* 자료사전 *******/
function dataViewerSet(fieldName)
{
		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6008_4");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addQuery("(A.RELATION = 'A000')");						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			
//			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("400");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		
		if(fieldName == "S2_FC_CODE"){
		
			var ele = event.srcElement;
			var SheetNo = BoraScreen.getSheetNo(ele.id);
			var RowCnt = BoraScreen.getRowCnt(ele.id);
			var eleName = ele.id
		
			open("bank_code.asp?FIELD_NAME="+eleName,"xpinfo","width=420,height=620,top=30,scrollbars=yes,center=yes,border=thin,help=yes,status=no,toolbar=no");

			return BoraData;
		}		

}

function beforeSearchData(){
	return true;
}



function beforeSendData(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	err_Msg = "";	
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var idx = getFieldValue("S2_IDX",i);		 
		var jumin = getFieldValue("S2_JUMIN_NO",i);		
		var k_name = getFieldValue("S2_K_NAME",i); 		
		var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);	
		
		var Fc_Code	= getFieldValue("S2_FC_CODE",i);	
		var Finance_Company	= getFieldValue("S2_FINANCE_COMPANY",i);
		var Bank_No	= getFieldValue("S2_BANK_NO",i);	
			
		var tamt = delComma(getFieldValue("S2_PAYMENT",i));			
		var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);				
		var NtsDataGubun = getFieldValue("S2_NTS_DATA_GUBUN",i);	
		
		var tamt_exc_1 = delComma(getFieldValue("S2_PAYMENT_EXC_1",i));		
		var tamt_exc_2 = delComma(getFieldValue("S2_PAYMENT_EXC_2",i));				
				
		var e_file_Check = "";
		
		if ( tamt == "" ) tamt = "0";	
		if ( tamt_exc_1 == "" ) tamt_exc_1 = "0";
		if ( tamt_exc_2 == "" ) tamt_exc_2 = "0";			
		
		if (tamt < 0){
			alert("불입금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT").focus();
			return;	
		}
		
		if (tamt_exc_1 < 0){
			alert("미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT_EXC_1").focus();
			return;	
		}
		
		if (tamt_exc_2 < 0){
			alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT_EXC_2").focus();
			return;	
		}
	
		if ((conf=="Y") || (e_file_yn == "Y")) {
		
	
			//전자파일인 경우.
			if (e_file_yn == "Y") {
			
				e_file_Check = "True"	
				
				//주민번호빈값이고 성명만 있을 경우 저장안함
				if ((jumin == "") && (k_name != "")) {
					e_file_Check = "False"	
					err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 부양가족에 등록되지 않은 대상자가 있습니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"					
				}

				if (jumin != "") {				
				
					//근로자 본인인 경우만 공제대상
					if (TaxDeduNum != 0) {
						e_file_Check = "False"
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 퇴직연금소득공제는 근로자 본인인 경우만 공제 가능 합니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"					
					}								
					
					//퇴직연금구분이 비었을 경우 저장안함
					if (Detail_Gubun == "") {
						e_file_Check = "False"	
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 퇴직연금보험료구분이 선택되지 않은 데이터가 있습니다.\n\n"					
					}
					
					//금융기관코드가 비었을 경우 저장안함
					if (Fc_Code == "") {
						e_file_Check = "False"
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 금융기관코드가 입력되지 않은 데이터가 있습니다.\n\n"	
					}					
					
					//금융기관명이 비었을 경우 저장안함
					if (Finance_Company == "") {
						e_file_Check = "False"
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 금융기관이 입력되지 않은 데이터가 있습니다.\n\n"	
					}						
					
					//계좌번호가 비었을 경우 저장안함
					if (Bank_No == "") {
						e_file_Check = "False"
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 계좌번호가 입력되지 않은 데이터가 있습니다.\n\n"	
					}										
					
					//불입금액 0인경우 저장 안함
					if ((eval(tamt) == 0 )) {
						e_file_Check = "False"	
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 불입금액이 입력되지 않은 데이터가 있습니다.\n\n"						
					}
					
					if (eval(tamt) < eval(tamt_exc_1) + eval(tamt_exc_2)) {
						e_file_Check = "False"	
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 제외금액의 합이 불입금액 금액을 초과 하였습니다. \n\n"
					}					
					
					//국세청 자료구분이 비었을 경우 저장안함
					if (NtsDataGubun == "") {
						e_file_Check = "False"	
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 국세청 자료구분을 등록하여 주시기 바랍니다.\n\n"				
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
			
				if (jumin == "") {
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
				
				if (Detail_Gubun == "") {
					alert("퇴직연금보험료구분은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();		
					return false;			
				} 
				
				if (Fc_Code == "") {
					alert("금융기관코드는 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_FC_CODE").focus();		
					return false;			
				} 						
				
				if (Finance_Company == "") {
					alert("금융기관은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_FINANCE_COMPANY").focus();		
					return false;			
				} 		
				
				if (Bank_No == "") {
					alert("계좌번호는 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_BANK_NO").focus();		
					return false;			
				} 					

				if ((eval(tamt) == 0 )) {
					alert("불입금액은 필수 입력 사항 입니다.");		
					document.getElementById("S2_TROW" + i + "_PAYMENT").focus();		
					return false;		
				}
				
				if (eval(tamt) < eval(tamt_exc_1) + eval(tamt_exc_2)) {
					alert("제외금액의 합이 불입금액을 초과 하였습니다.");		
					document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").focus();		
					return false;										
				}					
				
				if (NtsDataGubun == "") {
					alert("국세청 자료 구분은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();		
					return false;			
				} 				

				setFieldValue("S2_E_FILE_YN", i, "N");	
				setFieldValue("S2_APPLY_YN", i, "Y");				
				
			}// 전자파일 여부 체크 끝 	
			
		} // 수정여부 체크 끝
	}// FOR문 끝
	
	if (err_Msg != "") {
		
		err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg;
		alert(err_Msg);
		return false;
	}
	
	return true;
}
	
function afterDeleteData(){
	meUnload();
	SearchData();
	return true;
}
function afterSendData(){

	meUnload();	
	SearchData();
	return true;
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
		var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
		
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

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){
	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").disabled = true;	
			document.getElementById("S2_TROW" + i + "_FC_CODE").readOnly = true;			
			document.getElementById("S2_TROW" + i + "_FINANCE_COMPANY").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_BANK_NO").readOnly = true;										
			document.getElementById("S2_TROW" + i + "_PAYMENT").readOnly = true;			
			document.getElementById("S2_TROW" + i + "_APPLY_YN").disabled = true;		
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;			
				
//			document.getElementById("S2_TROW" + i + "_FC_CODE").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_FINANCE_COMPANY").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_BANK_NO").style.background = "#C0C0C0";			
			document.getElementById("S2_TROW" + i + "_PAYMENT").style.background = "#C0C0C0";			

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
	MakeDisable();
}

function MakeDisable()
{
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=rcnt;i++){
	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);	
		var DETAIL_GUBUN = getFieldValue("S2_DETAIL_GUBUN",i);
		 if (DETAIL_GUBUN == "A030") {		
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").style.background = "#C0C0C0";	

		} else {
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").style.background = "#ffffff";
		}
	}
}

function afterRowInsert() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
//	document.getElementById("S2_TROW" + rcnt + "_FC_CODE").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_FINANCE_COMPANY").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_BANK_NO").style.background = "#FFFFFF";			
	document.getElementById("S2_TROW" + rcnt + "_PAYMENT").style.background = "#FFFFFF";			

	
}

//주민번호 클릭시 호출되는 함수
function AUTOHYPEN(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship,allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 6) {
			el.value = el.value + "-";
		}
	}
	return;
}

/*//주민번호 체크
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
}*/
function Check_Screen(k,c,g,e){

		var detailgubun = k;	
		var i = c;		
		var gubun = g;			// A010 -- 조회, A020 -- 입력	
		var e_file_yn = e;		//전자파일 여부
	
		 if (detailgubun == "A030") {		
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").style.background = "#C0C0C0";	

		} else {
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").style.background = "#ffffff";
		}

		if (e_file_yn == "Y") {
//		
//			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
//			document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").disabled = true;
//			document.getElementById("S2_TROW" + i + "_EDU_AMT").readOnly = true;
//			document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = true;	
//			document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = true;
//			document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = true;	
//			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;			
			
//			document.getElementById("S2_TROW" + i + "_EDU_AMT").style.background = "#C0C0C0";
//			document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#C0C0C0";
//			document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#C0C0C0";
//			document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#C0C0C0";					

		// 취학전아동, 재활교육은 학교제출금, 학원제출금, 보육시설제출금 모두입력허용 
		} 

}


// 교육구분에 따른 체크
function ANNUITY_DEFAULT() {

		var ele = event.srcElement;
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);
		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		var DETAIL_GUBUN = getFieldValue("S2_DETAIL_GUBUN",RowCnt);
		var E_FILE_YN = getFieldValue("S2_E_FILE_YN",RowCnt);				
		Check_Screen(DETAIL_GUBUN,RowCnt,"A020",E_FILE_YN);						
}

function afterDataDictionary(){
	ANNUITY_DEFAULT();
}


</script>

<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,SEARCH_GUBUN
	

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
		BASE_YEAR = "2014"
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
	sDef = sDef & "			 ISNULL(Agreement_MT,'N') AS AGREEMENT_MT "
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
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM		"
	sDef = sDef & "			,''					AS BORA_MODE		"
	sDef = sDef & "			,1					AS BORA_SER			"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE			"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR		"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YYMM		"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO			"
	sDef = sDef & "			, DBO.F_BEFORE_WORK_TB6006('"& COM_CODE &"', '"& BASE_YEAR &"', '"& EMP_NO &"', '퇴직연금')	AS RMK"	
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'		AS DISPLAY_OFFTYPE"
	
	'각 금액별 합계금액 보여줌 -이웅-
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A060','A010','A010')		AS ETC_AMT	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A060','A020','A010')		AS NTS_AMT	"
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A060','A030','A010')		AS ERR_AMT	"	
	'If UCase(session("userid"))="IAMJH" THEN
	'response.write sDef
	'End IF
	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<body oncontextmenu='return false' ondragstart='return false' onselectstart='return false' BGCOLOR="#FFFFFF" onLoad="initializeScreen();" oncontextmenu='return false' ondragstart='return false' onselectstart='return false'>
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"BASE_YYMM",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"DISPLAY_OFFTYPE",1)%>
</div>
<div CLASS="BUTTON_DIV">
<%	If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>
	<table class="BORABUTTONTABLE">
		<TR>
			<TD ALIGN="RIGHT">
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
								   ※퇴직연금보험료공제 등록은 본인에 한해서만 등록 할 수 있습니다.<br>
								   ※주민번호 입력란을 더블클릭 하시면 등록된 대상자를 선택하실 수 있습니다.<br>									   
								   ※연금저축공제는 2001.01.01 이후 가입한 연금에 대한 공제입니다.<br>									   
			   </font>
				<font color="red">									   
								   ※주민번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
								   ※처리결과가 "오류" 및 "공백"인 금액은 소득공제신고서 출력 및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>									   									   												   
						           ※국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
						           ※2014년도 미근로기간에 납입(사용)한 금액과 기타(회사지원 등)금액은 해당 제외금액 항목에 입력하여 주시기 바랍니다.<br>
			   </font>						   
			</td>
		</TR>	
	</table>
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
	</table>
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
	</table>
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
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:16%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:17%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:16%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:17%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:17%"><%=BoraGetLabel("ERR_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:17%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ERR_AMT",1)%></TD>
		</TR>
	</TABLE>
</div><br>
<div align="center" ID="S2">
	<%	

		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.COM_CODE																AS COM_CODE				"
		sDef = sDef & "			,A.EMP_NO																AS EMP_NO				"
		sDef = sDef & "			,A.BASE_YEAR															AS BASE_YEAR			"
		sDef = sDef & "			,A.IDX																	AS IDX					"
		sDef = sDef & "			,ISNULL(A.DATA_GUBUN,'')												AS DATA_GUBUN			"
		
		'주민등록번호,성명 추가 - 이웅 -2010.12.21-		
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(B.JUMIN_NO,''),'A010')			AS JUMIN_NO				"
		sDef = sDef & "			,CASE WHEN ISNULL(B.JUMIN_NO,'') = '' THEN ISNULL(A.TAX_DEDU_NAME,'') 							"
		sDef = sDef & "				  ELSE ISNULL(B.K_NAME,'') 																	"
		sDef = sDef & "			END																		AS K_NAME				"
		sDef = sDef & "			,A.TAX_DEDU_NUM															AS TAX_DEDU_NUM			"				
				
		sDef = sDef & "			,ISNULL(A.FC_CODE,'')													AS FC_CODE				"						
		sDef = sDef & "			,ISNULL(A.FINANCE_COMPANY,'')											AS FINANCE_COMPANY		"
		sDef = sDef & "			,ISNULL(A.BANK_NO,'')													AS BANK_NO				"
		If Display_OffType = "N" AND PRINT_YN = "N" Then		
			sDef = sDef & "		,ISNULL(A.PAY_SEQ,'')													AS PAY_SEQ				"
		ELSE
			sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','205',ISNULL(A.PAY_SEQ,''))				AS PAY_SEQ				"
		END IF
		sDef = sDef & "			,ISNULL(A.PAYMENT,0)													AS PAYMENT				"
		sDef = sDef & "			,ISNULL(A.DEDU_AMT,0)													AS DEDU_AMT				"	
		
		'전자파일,반영여부 추가 -이웅-2010.12.21-
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')													AS E_FILE_YN			"
		sDef = sDef & "			,ISNULL(A.APPLY_YN,'')													AS APPLY_YN				"
		
		If Display_OffType = "N" AND PRINT_YN = "N" Then		
			sDef = sDef & "		,ISNULL(A.DETAIL_GUBUN,'')												AS DETAIL_GUBUN			"
			sDef = sDef & "		,ISNULL(A.NTS_DATA_GUBUN,'')											AS NTS_DATA_GUBUN 		"							
		ELSE
			sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','202',ISNULL(A.DETAIL_GUBUN,''))			AS DETAIL_GUBUN			"
			sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','132',ISNULL(A.NTS_DATA_GUBUN,''))		AS NTS_DATA_GUBUN 		" 						
		END IF		
		
		sDef = sDef & "			,ISNULL(A.PAYMENT_EXC_1,0)												AS PAYMENT_EXC_1		"		
		sDef = sDef & "			,ISNULL(A.PAYMENT_EXC_2,0)												AS PAYMENT_EXC_2		"						
								
		sDef = sDef & " FROM	TB6028 A							"
		sDef = sDef & " LEFT OUTER JOIN TB6008 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"								
		sDef = sDef & " WHERE	1 = 1								"
		sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'		"
		sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'			"
		sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'		"
		sDef = sDef & "	AND 	((A.DATA_GUBUN = 'A010' ) OR (A.DATA_GUBUN = 'A060' AND A.DETAIL_GUBUN = 'A030' ))			"
		
		sDef = sDef & "	ORDER BY A.E_FILE_YN 						"
		sDef = sDef & "			,A.APPLY_YN 						"		
		sDef = sDef & "			,A.TAX_DEDU_NUM 					"									

		If Display_OffType = "N" AND PRINT_YN = "N" Then
			call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)    
		ELSE
			call BoraLISTSheet(sDef, BoraInit, 10, 2)
		END IF   

	%>
</div>
<BR>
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


