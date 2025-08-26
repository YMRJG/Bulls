<!--#include file="../../PayCentero/BoraCommon/COMMON/DBConnect.asp"--><!--보라시스템테스트로 인하여 paycentero에있는 소스 사용-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>교육비공제등록</title>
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
			var BoraData = new DataDictionary("D_TB6008_6");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			//관계코드 매핑추가 2010-01-18 권철규
			BoraData.addMapping("S2_RELATION", "RELATION");			
			BoraData.addMapping("S2_HANDI", "HANDI");			
			BoraData.addMapping("S2_NOSCH_CHILD_YN", "NOSCH_CHILD_YN");						
			
//			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,0),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("400");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
}

function beforeSearchData(){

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

function getAgeFromJuminNo(JuminNo){
/*
주민등록번호에서 (만)나이 가져오기
*/

	var BaseYear = getValue("S1_BASE_YEAR")	;
	var JuminNo1 = JuminNo.substring(0,6);
	var JuminNo2 = JuminNo.substring(7,8);
	var BirthYear;
		
	if ( JuminNo2 == "1" || JuminNo2 == "2" || JuminNo2 == "5" || JuminNo2 == "6" ) {
		BirthYear = '19' + JuminNo1.substring(0,2); 
	
	} else {
		BirthYear = '20' + JuminNo1.substring(0,2); 
	}
	
	var Age = parseInt(BaseYear) - parseInt(BirthYear) ;
	return Age;
}


function beforeSendData(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	err_Msg = "";	

		for(var i=1;i<=rcnt;i++){
			var conf = getFieldValue("S2_BORA_CONFIRM",i);
			var mode = getFieldValue("S2_BORA_MODE",i);
			var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);		
			var EduInstitution = getFieldValue("S2_EDU_INSTITUTION",i);
			var jno = getFieldValue("S2_JUMIN_NO",i);	
			var k_name = getFieldValue("S2_K_NAME",i);	
			var Handi_Yn = getFieldValue("S2_HANDI",i);						
			var Regi_No = getFieldValue("S2_REGI_NO",i);									
			var Edu_Amt = delComma(getFieldValue("S2_EDU_AMT",i));												
			var Edu_Amt1 = delComma(getFieldValue("S2_EDU_AMT1",i));															
			var Edu_Amt2 = delComma(getFieldValue("S2_EDU_AMT2",i));
			var Edu_Amt3 = delComma(getFieldValue("S2_EDU_AMT3",i));
			var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
			var apply_yn = getFieldValue("S2_APPLY_YN",i);		
			//관계코드 2010-01-18 권철규
		    var Relation  = getFieldValue("S2_RELATION",i);
		    var Nosch_Child_Yn = getFieldValue("S2_NOSCH_CHILD_YN",i);
		    var bora_ser = getFieldValue("S2_BORA_SER",i); 
			var nts_data_gubun = getFieldValue("S2_NTS_DATA_GUBUN",i);	
			var edu_amt_exc_1 = delComma(getFieldValue("S2_EDU_AMT_EXC_1",i));												
			var edu_amt_exc_2 = delComma(getFieldValue("S2_EDU_AMT_EXC_2",i));		
		    var basic = getFieldValue("S2_BASIC",i); 	
		    var age = getAgeFromJuminNo(jno);		
			var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i); 						    
			
			
			if ( Edu_Amt == "" ) Edu_Amt = "0";
			if ( Edu_Amt1 == "" ) Edu_Amt1 = "0";
			if ( Edu_Amt2 == "" ) Edu_Amt2 = "0";
			if ( edu_amt_exc_1 == "" ) edu_amt_exc_1 = "0";
			if ( edu_amt_exc_2 == "" ) edu_amt_exc_2 = "0";
			if ( Edu_Amt3 == "" ) Edu_Amt3 = "0";
		
			if (Edu_Amt < 0){
				alert("학교제출금액은 마이너스를 입력하실 수 없습니다.");
				document.getElementById("S2_EDU_AMT").focus();
				return;	
			}
		
			if (Edu_Amt1 < 0){
				alert("학원제출금액은 마이너스를 입력하실 수 없습니다.");
				document.getElementById("S2_EDU_AMT1").focus();
				return;	
			}
		
			if (Edu_Amt2 < 0){
				alert("보육시설 제출금액은 마이너스를 입력하실 수 없습니다.");
				document.getElementById("S2_EDU_AMT2").focus();
				return;	
			}
		
			if (edu_amt_exc_1 < 0){
				alert("미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
				document.getElementById("S2_EDU_AMT_EXC_1").focus();
				return;	
			}
		
			if (edu_amt_exc_2 < 0){
				alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
				document.getElementById("S2_EDU_AMT_EXC_2").focus();
				return;	
			}
		
			if (Edu_Amt3 < 0){
				alert("교복구입비는 마이너스를 입력하실 수 없습니다.");
				document.getElementById("S2_EDU_AMT3").focus();
				return;	
			}

			var e_file_Check = "";			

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
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] : 주민번호가 잘못되었습니다.\n\n"															
							}
							
							
							//본인이 아닌경우는 대학원을 선택할 수 없다.
							//본인이 아닌경우는 직업능력훈련을 선택할 수 없다.						
							if( TaxDeduNum != "0" && ((EduInstitution == "A007")||(EduInstitution == "A008"))) {
								e_file_Check = "False"					
								
								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}

								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 대학원 또는 직업훈련 교육비는 근로자 본인만 공제 가능합니다.\n\n"
							}
							
							
							/*
								2010-01-08 권철규 
								직계존속의 경우 재활교육만 등록가능	 
							*/	
							if ((EduInstitution != "A006") && (Relation == "A005" || Relation == "A006" || Relation == "A009" || Relation == "A010" || Relation == "A010" || Relation == "A013" || Relation == "A014" || Relation == "A017" || Relation == "A018" || Relation == "A053" || Relation == "A057" || Relation == "A061" || Relation == "A065" || Relation == "A069" || Relation == "A073" || Relation == "A077" || Relation == "A081")) {
								e_file_Check = "False"		
								
								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}
					
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 직계존속의 경우 장애인 재활교육에 해당하는 경우에만 공제 가능합니다.\n대상이 아닌해당 교육비 내역을 삭제해 주시기 바랍니다.\n\n"											
							}
							
							
							if ((Relation == "A101") && (EduInstitution  != "A006")) {							
								e_file_Check = "False"		
								
								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}
					
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 기초수급자는 재활교육만 선택할 수 있습니다.\n대상이 아닌해당 교육비 내역을 삭제해 주시기 바랍니다.\n\n"			
							}	
							
							
							if ((Relation == "A100") && (EduInstitution  != "A006")) {							
								e_file_Check = "False"		
								
								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}
					
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 기타직계비속은 재활교육만 선택할 수 있습니다.\n대상이 아닌해당 교육비 내역을 삭제해 주시기 바랍니다.\n\n"			
							}	
		
							//재활교육 체크 장애인이 아닌경우 재활교육을 선택할 수 없다.
							if( Handi_Yn != "Y" && EduInstitution == "A006" ) {
								e_file_Check = "False"
								Err_Gubun = "Family";																												
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 재활교육에 해당하는 교육비는 장애인인 경우에만 공제 가능합니다.\n장애인에 해당하는 경우 부양가족 등록에서 장애인에 체크를 하시고 장애인이 아닌 경우 해당 내역을 삭제해 주시기 바랍니다.\n\n"											
							}
							
							
							if (Relation == "A021" || Relation == "A024") {
							
								if (age <= 20 && basic == "N") {
									e_file_Check = "False"
									Err_Gubun = "Family";																													
									err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 만 20이하 자녀의 교육비 공제는 기본공제 대상자에 한해서만 가능합니다.\n기본공제에 해당하는 경우 부양가족 등록에서 기본공제에 체크를 하시고 기본공제 대상자가 아닌 경우 해당 내역을 삭제해 주시기 바랍니다.\n\n"											
								}
							
							}
							
							//취학전  아동 체크
							// 기본공제 대상자에 취학전 아동이 체즈되지 아니하면 취학전 아동을 선택할 수 없다.
							// 보육시설제출금액이 있는경우 인가번호는 필수입력이다(유효성체크) -- 삭제
							if (EduInstitution == "A005" ) {
									if (Nosch_Child_Yn != "Y") {
										e_file_Check = "False"	
										Err_Gubun = "Family";																															
										err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 학원 및 보육시설 교육비는 취학전 아동에 해당하는 경우에만 공제 가능합니다.\n취학전 아동인 경우 부양가족 등록에서 취학전 아동에 체크를 하시고 대상자가\n아닌 경우 해당 내역을 삭제해 주시기 바랍니다.\n\n"
									}
							}
							
							
							if ((eval(Edu_Amt)+eval(Edu_Amt1)+eval(Edu_Amt2)) < eval(edu_amt_exc_1) + eval(edu_amt_exc_2)) {
								e_file_Check = "False"	
								
								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}								
								
								err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 제외금액의 합이 전자파일의 학교/학원/보육시설 제출금의 합을 초과 하였습니다. \n\n"
							}				
							
							
							if (nts_data_gubun == "") {
								e_file_Check = "False"	
								
								if (Err_Gubun == "Family") {
									Err_Gubun = Err_Gubun												
								} else {
									Err_Gubun = "Etc";													
								}								
								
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
						
						if ((jno == "") || (tax_dedu_num == "")) {														
							alert("주민등록 번호는 필수 입력 사항 입니다.")
							document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
							return false;			
						}						
						
						if(Jumin_Check(jno)){
						}else{
							alert("주민번호가 잘못되었습니다");		
							document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
							return false;			
						}
						
						//본인이 아닌경우는 대학원을 선택할 수 없다.
						//본인이 아닌경우는 직업능력훈련을 선택할 수 없다.						
						if( TaxDeduNum != "0" && ((EduInstitution == "A007")||(EduInstitution == "A008"))) {
								alert("대학원 또는 직업훈련 교육비는 근로자 본인만 공제 가능합니다.");
								document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
								return false;			
						}								

						/*									
						//본인이 아닌경우는 대학원을 선택할 수 없다.
						if( TaxDeduNum != "0" && EduInstitution == "A007" ) {
								alert("대학원은 본인만 선택할 수 있습니다.");
								document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
								return false;			
						}
	
						//본인이 아닌경우는 직업능력훈련을 선택할 수 없다.
						if( TaxDeduNum != "0" && EduInstitution == "A008" ) {
							alert("직업능력훈련은 본인만 선택할 수 있습니다.");
							document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
							return false;			
						}
						*/
						/*
							2010-01-08 권철규 
							직계존속의 경우 재활교육만 등록가능	 
						*/	
						
						if ((EduInstitution != "A006") && (Relation == "A005" || Relation == "A006" || Relation == "A009" || Relation == "A010" || Relation == "A010" || Relation == "A013" || Relation == "A014" || Relation == "A017" || Relation == "A018" || Relation == "A053" || Relation == "A057" || Relation == "A061" || Relation == "A065" || Relation == "A069" || Relation == "A073" || Relation == "A077" || Relation == "A081")) {
								alert("직계존속의 경우 장애인 재활교육에 해당하는 경우에만 공제 가능합니다.");
								document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
								return false;			
						}
						
						if ((Relation == "A101") && (EduInstitution  != "A006")) {
							alert("기초수급자는 재활교육만 선택할 수 있습니다.");
							document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();
							return;
						}			
						
						if ((Relation == "A100") && (EduInstitution  != "A006")) {
							alert("기타직계비속은 재활교육만 선택할 수 있습니다.");
							document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();
							return;
						}		
	
						//재활교육 체크 장애인이 아닌경우 재활교육을 선택할 수 없다.
						if( Handi_Yn != "Y" && EduInstitution == "A006" ) {
								alert("재활교육에 해당하는 교육비는 장애인인 경우에만 공제 가능합니다.");
								document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
								return false;			
						}
	
						//취학전  아동 체크
						// 기본공제 대상자에 취학전 아동이 체즈되지 아니하면 취학전 아동을 선택할 수 없다.
						// 보육시설제출금액이 있는경우 인가번호는 필수입력이다(유효성체크) -- 삭제
						if (EduInstitution == "A005" ) {
								if (Nosch_Child_Yn != "Y") {
									alert("학원 및 보육시설 교육비는 취학전 아동에 해당하는 경우에만 공제 가능합니다.\n기본인적 대상자의 취학전 아동으로 체크하신 후 입력하시기 바랍니다.");
									document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
									return false;			
								}
						}


						if ((eval(Edu_Amt)+eval(Edu_Amt1)+eval(Edu_Amt2)) < eval(edu_amt_exc_1) + eval(edu_amt_exc_2)) {
							alert("제외금액의 합이 학교/학원/보육시설 제출금의 합을 초과 하였습니다.");
							document.getElementById("S2_TROW" + i + "_EDU_AMT_EXC_1").focus();		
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

	var BoraData = new DataDictionary("G_FD11016_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	// BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));  
	var DataValue = SelectData(BoraData);
	
	var Edu_Me = SelectValue(DataValue,"EDU_ME");
	var Edu_F = SelectValue(DataValue,"EDU_F");

	if(opener!=null){
		// 본인 교육비
		if (opener.form.EduMe_Cost != null){
			opener.form.EduMe_Cost.value = addComma(Edu_Me);
			if(Edu_Me==0 && Edu_F==0 ){
				opener.form.EduMe_Cost.readOnly = false;
				opener.form.Edu1_Cost.style.borderStyle = "solid";
			}else{
				opener.form.EduMe_Cost.readOnly = true;
				opener.form.EduMe_Cost.style.borderStyle = "none";
			}
		}
		// 가족 교육비		
		if (opener.form.Edu1_Cost != null){
			opener.form.Edu1_Cost.value = addComma(Edu_F);
			if(Edu_Me==0 && Edu_F==0 ){
				opener.form.Edu1_Cost.readOnly = false;
				opener.form.Edu1_Cost.style.borderStyle = "solid";
			}else{
				opener.form.Edu1_Cost.readOnly = true;
				opener.form.Edu1_Cost.style.borderStyle = "none";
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
}
*/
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

function delComma(Amt){

	while(Amt.indexOf(",")!=-1){ 
			Amt= Amt.replace(",",""); 
	}
	
	return Amt;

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
//  2007년 연말정산 추가 2007-11-15 권철규
function Check_Screen(k,c,g,e){

		var EduInstitution = k;	
		var i = c;		
		var gubun = g;			// A010 -- 조회, A020 -- 입력	
		var e_file_yn = e;		//전자파일 여부
	
		 if (EduInstitution == "A005") {
		
			if 	(gubun == "A020") {

					setFieldValue("S2_EDU_AMT1", i, "0");
					setFieldValue("S2_EDU_AMT2", i, "0");
					setFieldValue("S2_EDU_AMT3", i, "0");		
			}
			
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#FFFFFF";
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#FFFFFF";
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#C0C0C0";
	

		} else if (EduInstitution == "A006") {
		
			if 	(gubun == "A020") {

					setFieldValue("S2_EDU_AMT1", i, "0");
					setFieldValue("S2_EDU_AMT2", i, "0");
					setFieldValue("S2_EDU_AMT3", i, "0");		
			}
			
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#C0C0C0";

		// 대학생, 대학원은 학교제출금만 입력허용
		} else if ((EduInstitution == "A001")||(EduInstitution == "A007")) {	
	
			if 	(gubun == "A020") {	

					setFieldValue("S2_EDU_AMT1", i, "0");
					setFieldValue("S2_EDU_AMT2", i, "0");		
					setFieldValue("S2_EDU_AMT3", i, "0");
			}	
				
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#C0C0C0";

		// 초중고는 학교제출금, 교복구입비 입력허용 
		} else if (EduInstitution == "A002") {	

			if 	(gubun == "A020") {	

					setFieldValue("S2_EDU_AMT1", i, "0");
					setFieldValue("S2_EDU_AMT2", i, "0");	
					setFieldValue("S2_EDU_AMT3", i, "0");	
			}	

				document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = false;
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#FFFFFF";
		
		// 직업능력훈련은 학교제출금, 학원제출금 입력허용 	
		} else if (EduInstitution == "A008") {	

			if 	(gubun == "A020") {
			
					setFieldValue("S2_EDU_AMT2", i, "0");	
					setFieldValue("S2_EDU_AMT3", i, "0");	
			}		
				
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = true;				
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = true;
				document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#C0C0C0";			
		}
		

		if (e_file_yn == "Y") {
		
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").disabled = true;
			document.getElementById("S2_TROW" + i + "_EDU_AMT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = true;
			document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;			
			
			document.getElementById("S2_TROW" + i + "_EDU_AMT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#C0C0C0";					

		// 취학전아동, 재활교육은 학교제출금, 학원제출금, 보육시설제출금 모두입력허용 
		} 

}


// 교육구분에 따른 체크
function EDU_DEFAULT() {

		var ele = event.srcElement;
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);
		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		var EDU_INSTITUTION = getFieldValue("S2_EDU_INSTITUTION",RowCnt);
		var NOSCH_CHILD_YN = getFieldValue("S2_NOSCH_CHILD_YN",RowCnt);		
		var HANDI = getFieldValue("S2_HANDI",RowCnt);		
		var TAX_DEDU_NUM = getFieldValue("S2_TAX_DEDU_NUM",RowCnt);						
		var E_FILE_YN = getFieldValue("S2_E_FILE_YN",RowCnt);				
		var RELATION  = getFieldValue("S2_RELATION",RowCnt);				

		// 본인이 아닌경우 대학원, 직업능력훈련을 선택 할 수 없다.
		if (TAX_DEDU_NUM != "0") {
		

				if (EDU_INSTITUTION == "A007") {
				
						alert("대학원은 본인만 선택할 수 있습니다.");
						setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
						return;
				}
		
				if (EDU_INSTITUTION == "A008") {
				
						alert("직업능력훈련은 본인만 선택할 수 있습니다.");
						setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
						return;
				}
		}		
		
		// 재활교육은 장애인만 선택할 수 있다.
		if (EDU_INSTITUTION == "A006") {
		
				if (HANDI != "Y") {
				
						alert("재활교육은 장애인만 선택할 수 있습니다.");
						setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
						return;
				}
		}

		// 교육기관 구분이 취학전 아동인경우 인적공제 대상에 취학전 아동이 
		// 체크 되어야 한다.
		if(EDU_INSTITUTION == "A005"){
		
				if (NOSCH_CHILD_YN != "Y") {
				
					alert("기본인적 대상자 등록 시 취학전 아동으로 체크하지 않으셨습니다.\n기본인적 대상자의 취학전 아동으로 체크하신 후 입력하시기 바랍니다.");
					setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
					return;
				
				}
		}		

		if ((RELATION == "A101") && (EDU_INSTITUTION  != "A006")&& (EDU_INSTITUTION  != "")) {
			alert("기초수급자는 재활교육만 선택할 수 있습니다.");
			setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
			return;
		}	
		
		if ((RELATION == "A100") && (EDU_INSTITUTION  != "A006")&& (EDU_INSTITUTION  != "")) {
			alert("기타직계비속은 재활교육만 선택할 수 있습니다.");
			setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
			return;
		}		

		Check_Screen(EDU_INSTITUTION,RowCnt,"A020",E_FILE_YN);						
}

function afterDataDictionary(){
	EDU_DEFAULT();
}

function afterinitializeScreen(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){
	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").disabled = true;
			document.getElementById("S2_TROW" + i + "_EDU_AMT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_EDU_AMT1").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_EDU_AMT2").readOnly = true;
			document.getElementById("S2_TROW" + i + "_EDU_AMT3").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;			

			
			document.getElementById("S2_TROW" + i + "_EDU_AMT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_EDU_AMT1").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_EDU_AMT2").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_EDU_AMT3").style.background = "#C0C0C0";			
		}
	}

	var Display_OffType = getValue("S1_DISPLAY_OFFTYPE");	
		
	if (Display_OffType == "N") {

			var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		
				for(var i=1;i<=rcnt;i++){
					var conf = getFieldValue("S2_BORA_CONFIRM",i);
					var mode = getFieldValue("S2_BORA_MODE",i);
					var EduInstitution = getFieldValue("S2_EDU_INSTITUTION",i);
					var E_FILE_YN = getFieldValue("S2_E_FILE_YN",i);													
					
					Check_Screen(EduInstitution,i,"A010",E_FILE_YN);		
			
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
}

function afterRowInsert() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
			document.getElementById("S2_TROW" + rcnt + "_EDU_AMT").style.background = "#FFFFFF";
			document.getElementById("S2_TROW" + rcnt + "_EDU_AMT1").style.background = "#FFFFFF";
			document.getElementById("S2_TROW" + rcnt + "_EDU_AMT2").style.background = "#FFFFFF";
			document.getElementById("S2_TROW" + rcnt + "_EDU_AMT3").style.background = "#FFFFFF";			
}

</script>

<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO
	
	'********************************** 교육비 등록 화면제약조건 및 체크로직 ****************************
	' PROGRAMID : FD11016 
	' TARGET TABLE : TB6022
	' 기초자료 등록 화면에서 년도 값이 넘어 오지 않으면 2008로 셋팅한다.
	' 환경설정 -> 기타정보 - > 연말정산 설정 -> 서류제출기한이 지난 경우 교육비 공제내역을 등록 할 수 없다.
	' 연말정산 개인별 서류제출기한 예외처리 TB6026(입력화면 x 개발팀 수기입력) 의 기한이 지나면 교육비 공제내역을 등록 할 수 없다.
	' 소득공제 신고서 출력 시 교육비 공제내역을 등록 할 수 없다.(현재 사용 x)

	' 1차 수정 2007-11-02 권철규 
	' 금액입력 필드 학교제출금액 학원제출금액 으로 분리
	' 학교제출금액 + 학원제출금액의 합이 0일시 입력불가(메세지)
	' 학교제출금액, 학원제출금액 빈값입력시 0으로 강제 치환
	' 대상교육 기관이 대학원, 직업능력 훈련은 본인만 입력가능
	' 대상교육 기관이 재활교육 일시 장애여부가 Y 인 사람만 가능 
	' 대상교육 기관이 취학 전 아동 일 시 만 6세 이하(2001.01.01 이후 출생자)만 가능
	' 대상교육 기관이 취학 전 아동 일시 인가번호(사업자등록번호) 필수 체크 사업자 등록번호 유효성 체크 
	' 대상교육 기관이 취학 전 아동 일시 학원제출비 금액저장 불가능 입력시 0으로 강제 셋팅후 저장 

	' 2차 수정 2007-11-07 권철규 
	' 금액입력 필드 보육시설제출 금액 추가 
	' 학교제출금액 + 학원제출금액+ 보육시설제출금액의 합이 0일시 입력불가(메세지)
	' 학교제출금액, 학원제출금액, 보육시설제출금액 빈값입력시 0으로 강제 치환
	' 대상교육 기관이 취학 전 아동 일 시 부양가족내역의 취학전 아동 Y 인경우만 가능 
	' 대상교육 기관이 취학전 아동일 시 에만 학원제출금액 및 보육시설제출금액 입력가능 
	' 대상교육 기관이 취학 전 아동 일고 보육시설 제출금액이 0이 아닐때 인가번호(사업자등록번호) 필수 체크 사업자 등록번호 유효성 체크 

	' 3차 수정 2007-11-15 권철규 
	' 인허가번호 필드 삭제(관련로직 삭제)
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

	PRINT_YN = "N"
	
	sDef = ""                              
	sDef = sDef & " SELECT	 	''																							AS BORA_CONFIRM	"
	sDef = sDef & "			,''																								AS BORA_MODE	"
	sDef = sDef & "			,1																								AS BORA_SER		"
	sDef = sDef & "			,'"& COM_CODE &"'																				AS COM_CODE		"
	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YEAR	"
'	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YYMM	"
	sDef = sDef & "			,'"& EMP_NO &"'																					AS EMP_NO		"
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'																		AS DISPLAY_OFFTYPE	"	
	sDef = sDef & "			,DBO.F_BEFORE_WORK_TB6006('"& COM_CODE &"', '"& BASE_YEAR &"', '"& EMP_NO &"', '교육비')		AS RMK		"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A030','A010','')	AS ETC_AMT		"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A030','A020','')	AS NTS_AMT		"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A030','A030','')	AS ERR_AMT		"				
	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<body oncontextmenu='return false' ondragstart='return false' onselectstart='return false' BGCOLOR="#FFFFFF" onload="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%'=BoraGetTag(Rs,"BASE_YYMM",1)%>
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
				※학원 교육비는 초등학교 입학 전 아동만 공제 가능하며 기본인적 대상자 등록 화면에서 취학 전 아동에 체크를 하셔야 입력 가능합니다.<br>
				※국세청 자료와 일반자료의 내역을 비교검토하여 동일내역은 한곳의 내용만 입력(국세청 자료 vs 일반자료 中 택1)<br>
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
	</div><br>
<div align="center" ID="S1">
	<TABLE CLASS="BORAWRITETABLE">
		<TR>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:18%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:18%"><%=BoraGetLabel("ERR_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:16%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ERR_AMT",1)%></TD>
		</TR>
	</TABLE>
</div><br>

<div align="center" ID="S2">
	<%	
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.Com_Code 																AS COM_CODE				"
		sDef = sDef & "			,A.Emp_No 																	AS EMP_NO				"
		sDef = sDef & "			,A.Base_Year 																AS BASE_YEAR			"
		sDef = sDef & "			,A.IDX 																		AS IDX					"		
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010')  						AS JUMIN_NO				"
		sDef = sDef & "			,CASE WHEN ISNULL(B.JUMIN_NO,'') = '' THEN ISNULL(A.TAX_DEDU_NAME,'')								"	
		sDef = sDef & "			  	  ELSE ISNULL(B.K_NAME,'')																		"
		sDef = sDef & "			 END 																		AS K_NAME				"
		sDef = sDef & "			,ISNULL(A.EDU_AMT,0)														AS EDU_AMT				"	
		sDef = sDef & "			,ISNULL(A.EDU_AMT1,0)														AS EDU_AMT1				"	
		sDef = sDef & "			,ISNULL(A.EDU_AMT2,0)														AS EDU_AMT2				"			
		sDef = sDef & "			,ISNULL(A.EDU_AMT3,0)														AS EDU_AMT3				"
		
		sDef = sDef & "			,ISNULL(A.EDU_AMT_EXC_1,0)													AS EDU_AMT_EXC_1		"
		sDef = sDef & "			,ISNULL(A.EDU_AMT_EXC_2,0)													AS EDU_AMT_EXC_2		"		
		
		sDef = sDef & "			,ISNULL(B.HANDI,'')															AS HANDI				"				
		sDef = sDef & "			,ISNULL(B.NOSCH_CHILD_YN,'')												AS NOSCH_CHILD_YN		"						
		sDef = sDef & "			,A.TAX_DEDU_NUM																AS TAX_DEDU_NUM			"	
		sDef = sDef & "			,ISNULL(B.RELATION,'')														AS RELATION				"	
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')														AS E_FILE_YN			"				
		sDef = sDef & "			,ISNULL(A.APPLY_YN,'')														AS APPLY_YN				"
		sDef = sDef & "			,ISNULL(B.BASIC,'')															AS BASIC				"		
		If Display_OffType = "N" AND PRINT_YN = "N" Then
			sDef = sDef & "			,ISNULL(A.EDU_INSTITUTION,'')											AS EDU_INSTITUTION 		"	
			sDef = sDef & "			,ISNULL(A.NTS_DATA_GUBUN,'')											AS NTS_DATA_GUBUN		"	
		Else
			sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','133',A.EDU_INSTITUTION) 					AS EDU_INSTITUTION 		" 
			sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','132',A.NTS_DATA_GUBUN) 					AS NTS_DATA_GUBUN 		" 
		End If	

		sDef = sDef & " FROM	TB6022 A	"
		SDEF = SDEF & " 		LEFT OUTER JOIN TB6008 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
		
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


