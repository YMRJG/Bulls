<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>교육비등록</title>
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
//			존속계열 제외 왜?
			BoraData.addQuery("(A.RELATION NOT IN ('A005','A006','A009','A010','A013','A014','A017','A018','A053','A057','A061','A065','A069','A073','A077','A081','A101') OR HANDI = 'Y' )");
			//2009-12-29 연말정산 수정분
			//교육비 공제 입력 시 주민번호로 20세 이하 인 사람은 부양가족 등록의 기본공제에 체크되어 있는 사람만 등록,저장 하도록 설정.
			//BoraData.addQuery("'Y' = CASE  WHEN (SUBSTRING(JUMIN_NO,8,1) IN ('3','4','7','8') OR LEFT(JUMIN_NO,6) >= '890101') AND ISNULL(RELATION,'') IN ('A021','A024') AND ISNULL(BASIC,'') = 'N' THEN 'N' ELSE 'Y' END");
			//'주민등록 번호 암/복호화 2010-09-03 권철규 
			//BoraData.addQuery("'Y' = CASE  WHEN  (COMMON.DBO.F_YEAR_AGE_CALCU(LEFT(A.BASE_YEAR,4),JUMIN_NO) < = 20) AND ISNULL(RELATION,'') IN ('A021','A024') AND ISNULL(BASIC,'') = 'N' THEN 'N' ELSE 'Y' END");
			BoraData.addQuery("'Y' = CASE  WHEN  (COMMON.DBO.F_YEAR_AGE_CALCU(LEFT(A.BASE_YEAR,4),COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(JUMIN_NO,0),'A010')) < = 20) AND ISNULL(RELATION,'') IN ('A021','A024') AND ISNULL(BASIC,'') = 'N' THEN 'N' ELSE 'Y' END");			
			BoraData.addQuery("'Y' = CASE  WHEN ISNULL(RELATION,'') IN ('A001') AND ISNULL(BASIC,'') = 'N' THEN 'N' ELSE 'Y' END");
			/*AND	#Y# = CASE  WHEN ISNULL(RELATION,##) IN (#A001#) AND ISNULL(BASIC,##) = #N# THEN #N# ELSE #Y# END
			2009-12-07 권철규 
			특별공제 관련 로직수정 	 			
			BoraData.addQuery("(Isnull(A.WITH_GUBUN,'N') NOT IN ('N') OR EDU_YN = 'Y' )");
			*/			
			
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			//관계코드 매핑추가 2010-01-14 권철규
			BoraData.addMapping("S2_RELATION", "RELATION");			
			BoraData.addMapping("S2_HANDI", "HANDI");	
			BoraData.addMapping("S2_NOSCH_CHILD_YN", "NOSCH_CHILD_YN");				
			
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
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);

		var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);		
		var EduInstitution = getFieldValue("S2_EDU_INSTITUTION",i);
		var jno = getFieldValue("S2_JUMIN_NO",i);			
		var Handi_Yn = getFieldValue("S2_HANDI",i);						
		var Regi_No = getFieldValue("S2_REGI_NO",i);	
	    var Nosch_Child_Yn = getFieldValue("S2_NOSCH_CHILD_YN",i);
		//관계코드 2010-01-14 권철규
	    var Relation  = getFieldValue("S2_RELATION",i);
		var Edu_Amt = delComma(getFieldValue("S2_EDU_AMT",i));												
		var Edu_Amt1 = delComma(getFieldValue("S2_EDU_AMT1",i));															
		var Edu_Amt2 = delComma(getFieldValue("S2_EDU_AMT2",i));
		var Edu_Amt3 = delComma(getFieldValue("S2_EDU_AMT3",i));
		var edu_amt_exc_1 = delComma(getFieldValue("S2_EDU_AMT_EXC_1",i));
		var edu_amt_exc_2 = delComma(getFieldValue("S2_EDU_AMT_EXC_2",i));
		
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

		if(conf=="Y"){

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
			
			/*
				2010-01-08 권철규 
				직계존속의 경우 재활교육만 등록가능	 
			*/	
			if ((EduInstitution != "A006") && (Relation == "A005" || Relation == "A006" || Relation == "A009" || Relation == "A010" || Relation == "A010" || Relation == "A013" || Relation == "A014" || Relation == "A017" || Relation == "A018" || Relation == "A053" || Relation == "A057" || Relation == "A061" || Relation == "A065" || Relation == "A069" || Relation == "A073" || Relation == "A077" || Relation == "A081")) {
					alert("직계존속의 경우 재활교육만 등록할 수 있습니다.");
					document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
					return false;			
			}
			
		
			if( Relation == "A101" && EduInstitution != "A006" ) {
					alert("기초수급자는 재활교육만 선택할 수 있습니다..");
					document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
					return false;			
			}
			
			
			//재활교육 체크
			if( Handi_Yn != "Y" && EduInstitution == "A006" ) {
					alert("재활교육은 장애인만 선택할 수 있습니다.");
					document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
					return false;			
			}

				//취학전  아동 체크
				// 기본공제 대상자에 취학전 아동이 체즈되지 아니하면 취학전 아동을 선택할 수 없다.
				// 보육시설제출금액이 있는경우 인가번호는 필수입력이다(유효성체크)
				if (EduInstitution == "A005" ) {
				
						if (Nosch_Child_Yn != "Y") {
						
							alert("기본인적 대상자 등록 시 취학전 아동으로 체크하지 않으셨습니다.\n기본인적 대상자의 취학전 아동으로 체크하신 후 입력하시기 바랍니다.");
							document.getElementById("S2_TROW" + i + "_EDU_INSTITUTION").focus();		
							return false;			
						
						}
				}
				
				if ((eval(Edu_Amt)+eval(Edu_Amt1)+eval(Edu_Amt2)) < eval(edu_amt_exc_1) + eval(edu_amt_exc_2)) {
					alert("제외금액의 합이 학교/학원/보육시설 제출금의 합을 초과 하였습니다.");
					document.getElementById("S2_TROW" + i + "_EDU_AMT_EXC_1").focus();		
					return false;			
				}				


			/*
				// 금액입력체크 
				if (parseInt(Edu_Amt) + parseInt(Edu_Amt1) + parseInt(Edu_Amt2) == 0) {
					alert("학교제출금액 과 학원제출금액 중 하나의 금액을 입력하셔야 합니다.");
					document.getElementById("S2_TROW" + i + "_EDU_AMT").focus();		
					return false;			
				}
			
			*/
			}
		}	
			
		var s3_conf = getValue("S3_BORA_CONFIRM");
	
		if (s3_conf == "Y"){
			after_EditSendData();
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
	var BoraData = new DataDictionary("G_FD11006_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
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
//주민번호 체크
function Jumin_Check(Jumin_No){
	var juminCheckYn = true;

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

function delComma(Amt){

	while(Amt.indexOf(",")!=-1){ 
			Amt= Amt.replace(",",""); 
	}
	return Amt;
}

//  화면 필드 음영,ReadOnly control
//  2007년 연말정산 추가 2007-11-15 권철규
function Check_Screen(k,c,g,e){

		var EduInstitution = k;	
		var i = c;		
		var gubun = g;			// A010 -- 조회, A020 -- 입력	
		var e_file_yn = e;		//전자파일 여부		
	
		// 취학전아동, 재활교육은 학교제출금, 학원제출금, 보육시설제출금 모두입력허용 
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
		var e_file_yn = getFieldValue("S2_E_FILE_YN",RowCnt);							
		var RELATION = getFieldValue("S2_RELATION",RowCnt);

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
		if(EDU_INSTITUTION=="A005"){
		
				if ((NOSCH_CHILD_YN != "Y") && (RELATION != "A000")) {
				
					alert("기본인적 대상자 등록 시 취학전 아동으로 체크하지 않으셨습니다.\n기본인적 대상자의 취학전 아동으로 체크하신 후 입력하시기 바랍니다.");
					setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
					return;
				
				}
				
				if (RELATION == "A000") {
				
					alert("근로자 본인은 취학전아동 입력이 불가합니다.");
					setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
					return;
				
				}
		}

		if ((RELATION == "A101") && (EDU_INSTITUTION  != "A006")&& (EDU_INSTITUTION  != "")) {
			alert("기초수급자는 재활교육만 선택할 수 있습니다.");
			setFieldValue("S2_EDU_INSTITUTION", RowCnt, "");
			return;
		}	
		
		Check_Screen(EDU_INSTITUTION,RowCnt,"A020",e_file_yn);						
}

function afterDataDictionary(){
	EDU_DEFAULT();
}

function afterinitializeScreen(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

		for(var i=1;i<=rcnt;i++){
	
			var conf = getFieldValue("S2_BORA_CONFIRM",i);
			var mode = getFieldValue("S2_BORA_MODE",i);
			var EduInstitution = getFieldValue("S2_EDU_INSTITUTION",i);
			var e_file_yn = getFieldValue("S2_E_FILE_YN",i);										
			Check_Screen(EduInstitution,i,"A010",e_file_yn);		
			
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
			}	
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
	document.getElementById("S2_TROW"+rcnt+"_MODIFY_YN").innerHTML = "<img border=0 src=../images/Modify_btn2.gif>"
	document.getElementById("S2_TROW" + rcnt + "_EDU_AMT").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_EDU_AMT1").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_EDU_AMT2").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_EDU_AMT3").style.background = "#FFFFFF";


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
			BoraData.addPara("PROGRAM_NAME","FD06012");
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
	
	'********************************** 교육비 등록 화면제약조건 및 체크로직 ****************************
	' PROGRAMID : FD11036 
	' TARGET TABLE : TB6016
	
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
	'*****************************************************************************************************	
	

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
		BASE_YEAR = "2012"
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
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM		"
	sDef = sDef & "			,''					AS BORA_MODE		"
	sDef = sDef & "			,1					AS BORA_SER			"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE			"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR		"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO			"
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A030','A010','')	AS ETC_AMT	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A030','A020','')	AS NTS_AMT	"		
	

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
				<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>
				※주민번호 입력란을 더블클릭하시면 등록된 대상자를 선택하실 수 있습니다.<br>				
				※학원 교육비는 초등학교 입학 전 아동만 공제 가능하며 기본인적 대상자 등록 화면에서 취학 전 아동에 체크를 하셔야 입력 가능합니다.<br>
				※국세청 자료와 일반자료의 내역을 비교검토하여 동일내역은 한곳의 내용만 입력(국세청 자료 vs 일반자료 中 택1)<br>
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
</div>
<br>
<div align="center" ID="S1">
	<TABLE CLASS="BORAWRITETABLE">
		<TR>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:20%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:30%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:20%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:30%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
		</TR>
	</TABLE>
</div><br>
<div align="center" ID="S2">
	<%	
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.Com_Code 														AS  COM_CODE				"
		sDef = sDef & "			,A.Emp_No 															AS  EMP_NO					"
		sDef = sDef & "			,A.Base_Year 														AS  BASE_YEAR				"
		sDef = sDef & "			,A.IDX 																AS  IDX						"		
		'주민등록 번호 암/복호화 2010-09-03 권철규
		'sDef = sDef & "		,B.JUMIN_NO  								AS  JUMIN_NO				"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(B.JUMIN_NO,0),'A010') 	AS	JUMIN_NO	"		
		sDef = sDef & "			,B.K_NAME  															AS  K_NAME					"
		sDef = sDef & "			,A.EDU_INSTITUTION 													AS	EDU_INSTITUTION 		"	
		sDef = sDef & "			,ISNULL(A.EDU_AMT,0)												AS  EDU_AMT					"
		sDef = sDef & "			,ISNULL(A.EDU_AMT1,0)												AS  EDU_AMT1				"	
		sDef = sDef & "			,ISNULL(A.EDU_AMT2,0)												AS  EDU_AMT2				"			
		sDef = sDef & "			,ISNULL(A.EDU_AMT3,0)												AS  EDU_AMT3				"
		sDef = sDef & "			,A.TAX_DEDU_NUM														AS  TAX_DEDU_NUM			"				
		sDef = sDef & "			,A.NTS_DATA_GUBUN 													AS  NTS_DATA_GUBUN			"	
'		sDef = sDef & "			,ISNULL(A.REGI_NO,'')												AS  REGI_NO					"		
		sDef = sDef & "			,ISNULL(B.HANDI,'')													AS  HANDI					"						
		sDef = sDef & "			,ISNULL(B.NOSCH_CHILD_YN,'')										AS  NOSCH_CHILD_YN			"								
		sDef = sDef & "			,ISNULL(B.RELATION,'')												AS  RELATION				"								
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')						AS E_FILE_YN				"	
		sDef = sDef & "			,ISNULL(A.EDU_AMT_EXC_1,0)					AS EDU_AMT_EXC_1			"
		sDef = sDef & "			,ISNULL(A.EDU_AMT_EXC_2,0)					AS EDU_AMT_EXC_2			"		
		sDef = sDef & "			,CASE 	WHEN ISNULL(A.EDU_AMT,0)+ISNULL(A.EDU_AMT1,0)+ISNULL(A.EDU_AMT2,0)+ISNULL(A.EDU_AMT3,0) - ISNULL(A.EDU_AMT_EXC_1,0) - ISNULL(A.EDU_AMT_EXC_2,0) <> ISNULL(A.I_EDU_AMT,0) THEN '<img border=0 src=../images/Modify_btn.gif>'					"
		sDef = sDef & "			        ELSE '<img border=0 src=../images/Modify_btn2.gif>' END AS	MODIFY_YN	"
		sDef = sDef & "			,ISNULL(A.EXCEPTION_AMT1,0)						AS  EXCEPTION_AMT1				"			

		sDef = sDef & "			,ISNULL(A.E_EDU_AMT,0)						AS  E_EDU_AMT					"
		sDef = sDef & "			,ISNULL(A.E_EDU_AMT1,0)						AS  E_EDU_AMT1				"	
		sDef = sDef & "			,ISNULL(A.E_EDU_AMT2,0)						AS  E_EDU_AMT2				"			


		sDef = sDef & "			,ISNULL(A.I_EDU_AMT,0)						AS  I_EDU_AMT					"
		sDef = sDef & "			,ISNULL(A.I_EDU_AMT1,0)						AS  I_EDU_AMT1				"	
		sDef = sDef & "			,ISNULL(A.I_EDU_AMT2,0)						AS  I_EDU_AMT2				"			
		sDef = sDef & "			,ISNULL(A.I_EDU_AMT3,0)						AS  I_EDU_AMT3				"

		sDef = sDef & " FROM	TB6016 A						"
		SDEF = SDEF & " 		LEFT OUTER JOIN TB6004 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND (													"
		sDef = sDef & "				('"& SEARCH_GUBUN &"' = 'A001' AND 1 = 1 )		"
		sDef = sDef & "				OR 												"
		sDef = sDef & "				('"& SEARCH_GUBUN &"' = 'A002' AND ISNULL(A.EDU_AMT,0)+ISNULL(A.EDU_AMT1,0)+ISNULL(A.EDU_AMT2,0)+ISNULL(A.EDU_AMT3,0) - ISNULL(A.EDU_AMT_EXC_1,0) - ISNULL(A.EDU_AMT_EXC_2,0) <> ISNULL(A.I_EDU_AMT,0))	"
		sDef = sDef & "			)													"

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

<%=BoraGetTag(Rs,"WORKER_EDUME_COST",3)%>
<%=BoraGetTag(Rs,"WORKER_EDU1_COST",3)%>

<%=BoraGetTag(Rs,"WORKER",3)%>

<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
<%=BoraGetTag(Rs,"ADDDOCU_EDU_COST",3)%>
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
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="2">교육비공제</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">본인교육비</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"EDUME_COST",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_EDUME_COST",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%=BoraGetTag(Rs,"NOTE_EDUME_COST",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_EDUME_COST",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">가족교육비</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"EDU1_COST",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_EDU1_COST",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%=BoraGetTag(Rs,"NOTE_EDU1_COST",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_EDU1_COST",3)%></TD>	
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
