<!--#include file="../../PayCentero/BoraCommon/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<%
	DIM COM_CODE	,BASE_YEAR	,EMP_NO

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

	DIM JUMIN_NO

	sDef = ""
	sDef = sDef & " SELECT										"
	sDef = sDef & "			A.K_NAME							"
	sDef = sDef & "			,A.RELATION							"
	sDef = sDef & "			,B.SMALL_NAME AS RELATION_NAME		"
	sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(A.JUMIN_NO,'A010') AS JUMIN_NO							"
	sDef = sDef & "			,ISNULL(A.HANDI,'N') AS HANDI		" 
	sDef = sDef & "			,A.BASE_YEAR AS BASE_YEAR			"
	sDef = sDef & "			,A.NUM								"
	sDef = sDef & "	FROM  	TB6008 A							"
	sDef = sDef & "	LEFT OUTER JOIN COMMON.DBO.TB7030 B			"
	sDef = sDef & "	ON B.COM_CODE = 'AAAA'						"
	sDef = sDef & "	AND B.LARGE_CODE = '06'						"
	sDef = sDef & "	AND A.RELATION = B.SMALL_CODE				"
	sDef = sDef & "	WHERE 1=1									"
	sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'		"
	sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'		"
	sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'			"
	sDef = sDef & "	AND A.RELATION IS NOT NULL					"

	Set Rs = Dbcon.Execute (sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then

	While Not Rs.EOF

		JUMIN_NO = JUMIN_NO & replace(Rs("JUMIN_NO"),"-","") +"|"

	Rs.MoveNext
	Wend

	End If 

	Rs.Close 	
%>
<html>
<head>
<title>우리사주조합기부금공제등록</title>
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
			var BoraData = new DataDictionary("D_TB6008_3");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addQuery("(A.RELATION = 'A000')");
			BoraData.addQuery("RELATION IS NOT NULL");
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			
//			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,''),'A010')");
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
function REMOVEHYPEN(el){
	var strNo = el.value;
	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}
	
	el.value = strNo;
	el.select();
}


/*
 자료구분을 국세청을 선택했을 경우에는 기부처의 사업자 번호를 입력하지 않아도 되도록 비활성화 처리
 2010-01-18 권철규 / 안철민
*/
function fnChkKnd(strNo){
	var knd = 0;

	while(strNo.indexOf("-")!=-1){
		strNo= strNo.replace("-","");
	}
	
	if(getValue("S2_DONATION_TYPE")=="A020" && getValue("S2_DONATION_REGI_NO")=="*"){
			knd = 3;
			
	} else if(getValue("S2_E_FILE_YN")=="Y" ){
			knd = 3;
			
	} else {
		if(strNo.length==13){
			if(Jumin_Check(strNo)){
				knd = 1;
			}
		}else if(strNo.length==10){
			if(Regi_Check(strNo)){
				knd = 2;
			}
		}
	}	
	return knd;	
}

function ADDHYPEN(el){
	var knd;
	var strNo = el.value;
	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}
	if(strNo.length==0){
		return;
	}
	
	var knd = fnChkKnd(strNo);
	
	if (strNo == "000000000") {
		knd=0
	} 
	
	if (strNo == "0000000000") { 
		knd=0	
	}

	if(knd==0){
		alert("사업자(주민)번호가 잘못되었습니다.");
		el.focus();
		el.select();
	}else if(knd==1){//주민번호
		strNo = strNo.substring(0,6) + "-" + strNo.substring(6,13);
	}else if(knd==2){//사업자번호
		strNo = strNo.substring(0,3) + "-" + strNo.substring(3,5) + "-" + strNo.substring(5,10);
	}else if(knd==3){
		return;
	}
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
	err_Msg = "";	
	
	for(var i=1;i<=rcnt;i++){

		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var rno = getFieldValue("S2_DONATION_REGI_NO",i);
		var k_name = getFieldValue("S2_K_NAME",i);		
		var bora_ser = getFieldValue("S2_BORA_SER",i);		
		var jno = getFieldValue("S2_JUMIN_NO",i);				
		var donation_type = getFieldValue("S2_DONATION_TYPE",i);
		var nts_data_gubun = getFieldValue("S2_NTS_DATA_GUBUN",i);	
		var tax_dedu_num = getFieldValue("S2_TAX_DEDU_NUM",i);	 
		var donation_cnt = delComma(getFieldValue("S2_DONATION_CNT",i));	 		
		var donation_amt = delComma(getFieldValue("S2_DONATION_AMT",i));	

		var Check_Jumin_No = "<%=JUMIN_NO%>";
		var Relation = getFieldValue("S2_RELATION",i);	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		var apply_yn = getFieldValue("S2_APPLY_YN",i);	
		var donation_yymm = getFieldValue("S2_DONATION_YYMM",i);	
		
		var donation_amt_exc_1 = delComma(getFieldValue("S2_DONATION_AMT_EXC_1",i));
		var donation_amt_exc_2 = delComma(getFieldValue("S2_DONATION_AMT_EXC_2",i));	
		var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i); 	
    var basic = getFieldValue("S2_BASIC",i); 				

		var e_file_Check = "";		
    	var tempjumin = "";		

		if (donation_cnt == "") donation_cnt = 0 ;	
		if (donation_amt == "") donation_amt = 0 ;		
		if (donation_amt_exc_1 == "") donation_amt_exc_1 = 0;
		if (donation_amt_exc_2 == "") donation_amt_exc_2 = 0;	
		
		if (donation_amt < 0){
			alert("금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_DONATION_AMT").focus();
			return;	
		}
		
		if (donation_amt_exc_2 < 0){
			alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_DONATION_AMT_EXC_2").focus();
			return;	
		}
		
		if ((conf=="Y") || (e_file_yn == "Y")) {
/*
			var DONATIONNUM = getFieldValue("S2_DONATION_NUM",i);
					기부금 유형이 종교단체 기부금일 경우 기부금여수증 일련번호를 필수로 입력 2007-11-16 양진원
					기부금 영수증 일련번호 필드 삭제 2008-10-22 양진원
				if (DONATIONTYPE=="A041" && DONATIONNUM == "") {
					alert("기부유형이 종교단체 기부금일 경우는 기부금영수증 일련번호를 입력하셔야 합니다.");
					document.getElementById("S2_TROW" + i + "_DONATION_NUM").focus();		
					return false;			
				}
*/
				//	사업자(주민)번호에 공제대상자의 주민번호 입력시 체크 및 제어 2007-11-02 양진원
				//	tb6008의 주민번호를 얻어온다



			//전자파일인 경우.
			if (e_file_yn == "Y") {
			
				e_file_Check = "True"	

				if ((jno == "") && (k_name != "")) {
					e_file_Check = "False"	
					Err_Gubun = "Family";							
					err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 대상자중 부양가족에 등록되지 않은 대상자가 있습니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"
				}

				if (jno != "") {
				
					if(Jumin_Check(jno)){
					}else{
						e_file_Check = "False"	
						Err_Gubun = "Family";							
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 주민번호가 잘못되었습니다.\n\n"															
					}

			

					// 2011년 연말정산 변경사항 2012-01-16 정원식/유금연
					// 기본공제 대상자가 아니거나 , 관계가 기타,기초수급자,위탁아동인 경우는 오류
					if (basic != "Y" || ( Relation == "A100" && Relation != "A101" && Relation != "A102") ) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 근로자 본인 및 [기타,기초수급자,위탁아동]을 제외한 기본공제 대상자의 기부금만 공제대상 입니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"
	
					}				


					// 2011년 연말정산 변경사항 2012-01-16 정원식/유금연
					// 기부유형 중 우리사주조합 기부금도 본인만 등록가능해야 함.	
					if ((donation_type == "A020" || donation_type == "A042") && tax_dedu_num != 0) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 정치자금 또는 우리사주조합 기부금은 근로자 본인만 공제 가능 합니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"
	
					}		
					

					if (donation_type == "") {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 기부유형을 등록하여 주시기 바랍니다.\n\n"
					}				
	
					if (rno == "") {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}


						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자(주민)번호를 등록하여 주시기 바랍니다.\n\n"
					}				
		
					var val = rno.replace("-","");
					//  전달된 인자(Check_Jumin_No)를 "|"로 구분하여 배열처리한다.
				    var	newCheck_Jumin_No = new Array();
					newCheck_Jumin_No = Check_Jumin_No.split("|");
				   
				    for(var j= 0;  j <  newCheck_Jumin_No.length; j++)
				    {
						tempjumin=newCheck_Jumin_No[j];
					   	if (tempjumin==val)
						{
							e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}


							err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자(주민)번호에 공제대상자의 주민번호는 입력 하실 수 없습니다.\n\n"
				    	}
					}
		
					// 저장전 기부처 사업자 등록번호 체크(정치 기부금은 체크 하지 않는다. 
					if 	(donation_type == "A020!") {
		
						var chk_knd = "";
						var Be_Rno = rno;
	
						while(Be_Rno.indexOf("-")!=-1){
							Be_Rno = Be_Rno.replace("-","");
						}
						
						
						if(Be_Rno.length==13){
						
							if(Jumin_Check(Be_Rno)){
								chk_knd = 1;
							} else {
								chk_knd = 0;			
							}	
				
						}else if(Be_Rno.length==10){
	
							if(Regi_Check(Be_Rno)){
								chk_knd = 2;
							} else {
								chk_knd = 0;						
							}
							
						} else {
						
							chk_knd = 0;											
						}

						//회피로직 체크
						if (Be_Rno == "0000000000") {
							chk_knd = 0;	
						} 
						if (Be_Rno == "000000000"){
							chk_knd = 0;														
						} 

			
						if(chk_knd == 0){
							e_file_Check = "False"	

							if (Err_Gubun == "Family") {
								Err_Gubun = Err_Gubun												
							} else {
								Err_Gubun = "Etc";													
							}

							err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자(주민)번호가 잘못되었습니다.\n\n"
						}
	
	
					}	// 사업자 등록번호 체크 끝.. 
					
					if (donation_cnt == 0) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 건수를 등록하여 주시기 바랍니다.\n\n"
					}				
					
					if (donation_amt == 0) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 금액을 등록하여 주시기 바랍니다.\n\n"
					}				
	
					if (eval(donation_amt) < (eval(donation_amt_exc_1) + eval(donation_amt_exc_2))) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 기타 제외금액이 기부금 금액을 초과 하였습니다.\n\n"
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
				
				if ((donation_type == "A020" || donation_type == "A042") && tax_dedu_num != 0) {
					alert("기부유형이 정치자금 또는 우리사주조합 기부금일 경우는 본인만 입력할 수 있습니다.");
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}				
				

				var val = rno.replace("-","");
				//  전달된 인자(Check_Jumin_No)를 "|"로 구분하여 배열처리한다.
			    var	newCheck_Jumin_No = new Array();
				newCheck_Jumin_No = Check_Jumin_No.split("|");
			   
			    for(var j= 0;  j <  newCheck_Jumin_No.length; j++)
			    {
					tempjumin=newCheck_Jumin_No[j];
				   	if (tempjumin==val)
					{
						alert("공제대상자의 주민번호는 입력 하실 수 없습니다. ");
					    return false;
			    	}
				}
				
				
				// 저장전 기부처 사업자 등록번호 체크(정치 기부금은 체크 하지 않는다. 
				if 	((donation_type != "A020")) {
	
					var chk_knd = "";
					var Be_Rno = rno;

					while(Be_Rno.indexOf("-")!=-1){
						Be_Rno = Be_Rno.replace("-","");
					}
					

					
					if(Be_Rno.length==13){
					
						if(Jumin_Check(Be_Rno)){
							chk_knd = 1;
						} else {
							chk_knd = 0;			
						}	
			
					}else if(Be_Rno.length==10){

						if(Regi_Check(Be_Rno)){
							chk_knd = 2;
						} else {
							chk_knd = 0;						
						}
						
					} else {
					
						chk_knd = 0;											
					}
					
					//회피로직 체크
					if (Be_Rno == "0000000000") {
						chk_knd = 0;	
					} else if (Be_Rno == "000000000"){
						chk_knd = 0;																				
					} 					
		
					if(chk_knd == 0){
						alert("사업자(주민)번호가 잘못되었습니다.");
						document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").focus();
						return false;
					}

				}	// 사업자 등록번호 체크 끝.. 
				
				if (eval(donation_amt) < (eval(donation_amt_exc_1) + eval(donation_amt_exc_2))) {
					alert("기타 제외금액이 기부금 금액을 초과 하였습니다.");
					document.getElementById("S2_TROW" + i + "_DONATION_AMT_EXC_2").focus();
					return false;
				}									

				setFieldValue("S2_APPLY_YN", i, "Y");									

			}// 전자파일 여부 끝.
		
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
	var BoraData = new DataDictionary("G_FD11013_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	BoraData.addPara("PARA2",getValue("S1_EMP_NO"));
	var DataValue = SelectData(BoraData);
	
	var dcost1 = SelectValue(DataValue,"DONATION1");
	var dcost2 = SelectValue(DataValue,"DONATION2");
	var dcost3 = SelectValue(DataValue,"DONATION3");
	var dcost4 = SelectValue(DataValue,"DONATION4");
	var dcost5 = SelectValue(DataValue,"DONATION5");
	
	if(opener!=null){
		if (opener.form.Donation1 != null){
			opener.form.Donation1.value = addComma(dcost1);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0){
				opener.form.Donation1.readOnly = false;
				opener.form.Donation1.style.borderStyle = "solid";
			}else{
				opener.form.Donation1.readOnly = true;
				opener.form.Donation1.style.borderStyle = "none";
				
			}
		}	
		if (opener.form.Donation2 != null){
			opener.form.Donation2.value = addComma(dcost2);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0){
				opener.form.Donation2.readOnly = false;
				opener.form.Donation2.style.borderStyle = "solid";
			}else{
				opener.form.Donation2.readOnly = true;
				opener.form.Donation2.style.borderStyle = "none";
			}			
		}	
		if (opener.form.Donation3 != null){
			opener.form.Donation3.value = addComma(dcost3);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0){
				opener.form.Donation3.readOnly = false;
				opener.form.Donation3.style.borderStyle = "solid";
			}else{
				opener.form.Donation3.readOnly = true;
				opener.form.Donation3.style.borderStyle = "none";
			}			
		}		
		if (opener.form.Donation4 != null){
			opener.form.Donation4.value = addComma(dcost4);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0){
				opener.form.Donation4.readOnly = false;
				opener.form.Donation4.style.borderStyle = "solid";
			}else{
				opener.form.Donation4.readOnly = true;
				opener.form.Donation4.style.borderStyle = "none";
			}			
		}		
		if (opener.form.Donation5 != null){
			opener.form.Donation5.value = addComma(dcost5);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0){
				opener.form.Donation5.readOnly = false;
				opener.form.Donation5.style.borderStyle = "solid";
			}else{
				opener.form.Donation5.readOnly = true;
				opener.form.Donation5.style.borderStyle = "none";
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


/*
 자료구분을 국세청을 선택했을 경우에는 기부처의 사업자 번호를 입력하지 않아도 되도록 비활성화 처리
 2010-01-18 권철규 / 안철민
 
 2011-01-05 국세청 자료구분 선택시 기부처 사업자등록 번호 입력 자류 로직 삭제.
 ==>> 반드시 입력

function DATADEFAULT() {

		var ele = event.srcElement;
		
		//alert (ele.id)
		
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);

		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		
		//var DONATIONTYPE = getValue("S2_DONATION_TYPE");

		var NTS_DATA_GUBUN = getFieldValue("S2_NTS_DATA_GUBUN",RowCnt);		
		var DONATIONTYPE = getFieldValue("S2_DONATION_TYPE",RowCnt);	
		var E_FILE_YN = getFieldValue("S2_E_FILE_YN",RowCnt);			

		if (E_FILE_YN == "Y") {
		
			document.getElementById("S2_TROW" + RowCnt + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_TYPE").disabled = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_YYMM").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = true;	
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_CNT").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_AMT").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_NTS_DATA_GUBUN").disabled = true;
			
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_YYMM").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_CNT").style.background = "#C0C0C0";			
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_AMT").style.background = "#C0C0C0";						
		

		} else if(NTS_DATA_GUBUN == "A020"){
		
			setFieldValue("S2_DONATION_REGI_NO", RowCnt, "*");
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = "true";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#C0C0C0";

		} else if ((NTS_DATA_GUBUN != "A020")&&(DONATIONTYPE != "A020")) { 
		
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#FFFFFF";
		}

}

*/
function DONATIONDEFAULT() {

		var ele = event.srcElement;
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);
		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

		var DONATIONTYPE = getFieldValue("S2_DONATION_TYPE",RowCnt);
		var RELATION = getFieldValue("S2_RELATION",RowCnt);
		var TAX_DEDU_NUM = getFieldValue("S2_TAX_DEDU_NUM",RowCnt);

		var E_FILE_YN = getFieldValue("S2_E_FILE_YN",RowCnt);		
		
		var NTS_DATA_GUBUN = getFieldValue("S2_NTS_DATA_GUBUN",RowCnt);					
		
		
		if((TAX_DEDU_NUM != 0) && ((DONATIONTYPE == "A020")||(DONATIONTYPE == "A042"))){
			alert("정치자금 및 우리사주조합은 본인만 선택할 수 있습니다.");
			setFieldValue("S2_DONATION_TYPE", RowCnt, "");
			return;
		}

		  if(DONATIONTYPE=="A020"){
		  
			setFieldValue("S2_DONATION_REGI_NO", RowCnt, "*");
			setFieldValue("S2_DONATION_NAME", RowCnt, "*");					

			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = "true";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").readOnly = "true";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").style.background = "#C0C0C0";
			
		} else {
		
			setFieldValue("S2_DONATION_REGI_NO", RowCnt, "");
			setFieldValue("S2_DONATION_NAME", RowCnt, "");		

			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#FFFFFF";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").style.background = "#FFFFFF";

		}
		
		if (E_FILE_YN == "Y") {
		

			document.getElementById("S2_TROW" + RowCnt + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_TYPE").disabled = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_YYMM").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = true;	
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_CNT").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_AMT").readOnly = true;
			document.getElementById("S2_TROW" + RowCnt + "_NTS_DATA_GUBUN").disabled = true;
			
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_YYMM").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_CNT").style.background = "#C0C0C0";			
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_AMT").style.background = "#C0C0C0";								

		}
		
		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
		for(var i=1;i<=rcnt;i++){

		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var rno = getFieldValue("S2_DONATION_REGI_NO",i);
		var k_name = getFieldValue("S2_K_NAME",i);		
		var bora_ser = getFieldValue("S2_BORA_SER",i);		
		var jno = getFieldValue("S2_JUMIN_NO",i);				
		var donation_type = getFieldValue("S2_DONATION_TYPE",i);
		var nts_data_gubun = getFieldValue("S2_NTS_DATA_GUBUN",i);	
		var tax_dedu_num = getFieldValue("S2_TAX_DEDU_NUM",i);	 
		var donation_cnt = delComma(getFieldValue("S2_DONATION_CNT",i));	 		
		var donation_amt = delComma(getFieldValue("S2_DONATION_AMT",i));	

		var Check_Jumin_No = "<%=JUMIN_NO%>";
		var Relation = getFieldValue("S2_RELATION",i);	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		var apply_yn = getFieldValue("S2_APPLY_YN",i);	
		var donation_yymm = getFieldValue("S2_DONATION_YYMM",i);	
		
		var donation_amt_exc_1 = delComma(getFieldValue("S2_DONATION_AMT_EXC_1",i));
		var donation_amt_exc_2 = delComma(getFieldValue("S2_DONATION_AMT_EXC_2",i));	
		var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i); 	
   		var basic = getFieldValue("S2_BASIC",i); 				

		var e_file_Check = "";		
    	var tempjumin = "";		

		if (donation_cnt == "") donation_cnt = 0 ;	
		if (donation_amt == "") donation_amt = 0 ;		
		if (donation_amt_exc_1 == "") donation_amt_exc_1 = 0;
		if (donation_amt_exc_2 == "") donation_amt_exc_2 = 0;	
		
		if ((conf=="Y") || (e_file_yn == "Y")) {

			//전자파일인 경우.
			if (e_file_yn == "Y") {
			
				e_file_Check = "True"	

				if ((jno == "") && (k_name != "")) {
					e_file_Check = "False"	
					Err_Gubun = "Family";							
					err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 대상자중 부양가족에 등록되지 않은 대상자가 있습니다.\n부양가족을 먼저 등록해 주시거나 해당 내역을 삭제해 주시기 바랍니다.\n\n"
				}

				if (jno != "") {
				
					if(Jumin_Check(jno)){
					}else{
						e_file_Check = "False"	
						Err_Gubun = "Family";							
						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 주민번호가 잘못되었습니다.\n\n"															
					}

			

					// 2011년 연말정산 변경사항 2012-01-16 정원식/유금연
					// 기본공제 대상자가 아니거나 , 관계가 기타,기초수급자,위탁아동인 경우는 오류
					if (basic != "Y" || ( Relation == "A100" && Relation != "A101" && Relation != "A102") ) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 근로자 본인 및 [기타,기초수급자,위탁아동]을 제외한 기본공제 대상자의 기부금만 공제대상 입니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"
	
					}				


					// 2011년 연말정산 변경사항 2012-01-16 정원식/유금연
					// 기부유형 중 우리사주조합 기부금도 본인만 등록가능해야 함.	
					if ((donation_type == "A020" || donation_type == "A042") && tax_dedu_num != 0) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 정치자금 또는 우리사주조합 기부금은 근로자 본인만 공제 가능 합니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"
	
					}		
					

					if (donation_type == "") {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 기부유형을 등록하여 주시기 바랍니다.\n\n"
					}				
	
					if (rno == "") {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}


						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자(주민)번호를 등록하여 주시기 바랍니다.\n\n"
					}				
		
					var val = rno.replace("-","");
					//  전달된 인자(Check_Jumin_No)를 "|"로 구분하여 배열처리한다.
				    var	newCheck_Jumin_No = new Array();
					newCheck_Jumin_No = Check_Jumin_No.split("|");
				   
				    for(var j= 0;  j <  newCheck_Jumin_No.length; j++)
				    {
						tempjumin=newCheck_Jumin_No[j];
					   	if (tempjumin==val)
						{
							e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}


							err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자(주민)번호에 공제대상자의 주민번호는 입력 하실 수 없습니다.\n\n"
				    	}
					}
		
					// 저장전 기부처 사업자 등록번호 체크(정치 기부금은 체크 하지 않는다. 
					if 	(donation_type != "A020") {
		
						var chk_knd = "";
						var Be_Rno = rno;
	
						while(Be_Rno.indexOf("-")!=-1){
							Be_Rno = Be_Rno.replace("-","");
						}
						
						
						if(Be_Rno.length==13){
						
							if(Jumin_Check(Be_Rno)){
								chk_knd = 1;
							} else {
								chk_knd = 0;			
							}	
				
						}else if(Be_Rno.length==10){
	
							if(Regi_Check(Be_Rno)){
								chk_knd = 2;
							} else {
								chk_knd = 0;						
							}
							
						} else {
						
							chk_knd = 0;											
						}

						//회피로직 체크
						if (Be_Rno == "0000000000") {
							chk_knd = 0;	
						} 
						if (Be_Rno == "000000000"){
							chk_knd = 0;														
						} 

			
						if(chk_knd == 0){
							e_file_Check = "False"	

							if (Err_Gubun == "Family") {
								Err_Gubun = Err_Gubun												
							} else {
								Err_Gubun = "Etc";													
							}

							err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 사업자(주민)번호가 잘못되었습니다.\n\n"
						}
	
	
					}	// 사업자 등록번호 체크 끝.. 
					
					if (donation_cnt == 0) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 건수를 등록하여 주시기 바랍니다.\n\n"
					}				
					
					if (donation_amt == 0) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 금액을 등록하여 주시기 바랍니다.\n\n"
					}				
	
					if (eval(donation_amt) < (eval(donation_amt_exc_1) + eval(donation_amt_exc_2))) {
						e_file_Check = "False"	

						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}

						err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 기타 제외금액이 기부금 금액을 초과 하였습니다.\n\n"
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
				
				if ((donation_type == "A020" || donation_type == "A042") && tax_dedu_num != 0) {
					alert("기부유형이 정치자금 또는 우리사주조합 기부금일 경우는 본인만 입력할 수 있습니다.");
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}				
				
				// 저장전 기부처 사업자 등록번호 체크(정치 기부금은 체크 하지 않는다. 
				if 	((donation_type != "A020")) {
	
					var chk_knd = "";
					var Be_Rno = rno;

					while(Be_Rno.indexOf("-")!=-1){
						Be_Rno = Be_Rno.replace("-","");
					}
					

					
					if(Be_Rno.length==13){
					
						if(Jumin_Check(Be_Rno)){
							chk_knd = 1;
						} else {
							chk_knd = 0;			
						}	
			
					}else if(Be_Rno.length==10){

						if(Regi_Check(Be_Rno)){
							chk_knd = 2;
						} else {
							chk_knd = 0;						
						}
						
					} else {
					
						chk_knd = 0;											
					}
					
					//회피로직 체크
					if (Be_Rno == "0000000000") {
						chk_knd = 0;	
					} else if (Be_Rno == "000000000"){
						chk_knd = 0;																				
					} 					

				}	// 사업자 등록번호 체크 끝..
			}// 전자파일 여부 끝.
		} // 수정여부 체크 끝	
	}	// FOR문 끝
	return;
}

function Regi_Check1(vencod) { 
        var sum = 0; 
        var getlist =new Array(10); 
        var chkvalue =new Array("1","3","7","1","3","7","1","3","5"); 
        for(var i=0; i<10; i++) { getlist[i] = vencod.substring(i, i+1); } 
        for(var i=0; i<9; i++) { sum += getlist[i]*chkvalue[i]; } 
        sum = sum + parseInt((getlist[8]*5)/10); 
        sidliy = sum % 10; 
        sidchk = 0; 
        if(sidliy != 0) { sidchk = 10 - sidliy; } 
        else { sidchk = 0; } 
        if(sidchk != getlist[9]) { return false; } 
        return true; 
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

function DONATION_YYMM(){

	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	var FieldValue = getFieldValue(ele.name, RowCnt);
	var	BASE_YEAR = getValue("S1_BASE_YEAR");
	var DONATION_YYMM = getFieldValue("S2_DONATION_YYMM",RowCnt);
		DONATION_YYMM = DONATION_YYMM.substring(0,4);

		if((DONATION_YYMM!="")&&(DONATION_YYMM!=BASE_YEAR)){
			alert("기부년월은 당해년도("+BASE_YEAR+"년)만 입력 하실 수 있습니다.");
			document.getElementById("S2_TROW"+RowCnt+"_DONATION_YYMM").value="";
			document.getElementById("S2_TROW"+RowCnt+"_DONATION_YYMM").focus();
		}else{
	        return true; 
		}
}

function delComma(Amt){

	while(Amt.indexOf(",")!=-1){ 
			Amt= Amt.replace(",",""); 
	}
	return Amt;
}


/*
 자료구분을 국세청을 선택했을 경우에는 기부처의 사업자 번호를 입력하지 않아도 되도록 비활성화 처리
 2010-01-18 권철규 / 안철민
*/
function afterinitializeScreen(){


	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	for(var i=1;i<=rcnt;i++){
	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_TYPE").disabled = true;
			document.getElementById("S2_TROW" + i + "_DONATION_YYMM").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_CNT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_AMT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;
			
			document.getElementById("S2_TROW" + i + "_DONATION_YYMM").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_CNT").style.background = "#C0C0C0";			
			document.getElementById("S2_TROW" + i + "_DONATION_AMT").style.background = "#C0C0C0";						
		}
	}



	var Display_OffType = getValue("S1_DISPLAY_OFFTYPE");			
	
	if (Display_OffType == "N") {

	
			var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		
				for(var i=1;i<=rcnt;i++){
		
		
					var DONATIONTYPE = getFieldValue("S2_DONATION_TYPE",i);
					var NTS_DATA_GUBUN = getFieldValue("S2_NTS_DATA_GUBUN",i);		
					var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
			
					 if(DONATIONTYPE=="A020"){
		
						document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").readOnly = "true";
						document.getElementById("S2_TROW" + i + "_DONATION_NAME").readOnly = "true";
						document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").style.background = "#C0C0C0";
						document.getElementById("S2_TROW" + i + "_DONATION_NAME").style.background = "#C0C0C0";
						
						
					} else {
			
						document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").readOnly = false;
						document.getElementById("S2_TROW" + i + "_DONATION_NAME").readOnly = false;
						document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").style.background = "#FFFFFF";
						document.getElementById("S2_TROW" + i+ "_DONATION_NAME").style.background = "#FFFFFF";
					}
					
					

		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_TYPE").disabled = true;
			document.getElementById("S2_TROW" + i + "_DONATION_YYMM").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_CNT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_AMT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;
			
			document.getElementById("S2_TROW" + i + "_DONATION_YYMM").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_CNT").style.background = "#C0C0C0";			
			document.getElementById("S2_TROW" + i + "_DONATION_AMT").style.background = "#C0C0C0";						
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

}

function afterRowInsert() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	document.getElementById("S2_TROW" + rcnt + "_DONATION_REGI_NO").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_DONATION_NAME").style.background = "#FFFFFF";

	document.getElementById("S2_TROW" + rcnt + "_DONATION_YYMM").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_DONATION_CNT").style.background = "#FFFFFF";			
	document.getElementById("S2_TROW" + rcnt + "_DONATION_AMT").style.background = "#FFFFFF";						
}

function CHECK_Donation_Num(el) {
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


</script>

<%	
	DIM DISPLAY_OFFTYPE,PRINT_YN

	'********************************** 기부금 등록 화면제약조건 및 체크로직 ****************************
	' PROGRAMID : FD11013 
	' TARGET TABLE : TB6013(기부금명세서ipayview)
	' 기초자료 등록 화면에서 년도 값이 넘어 오지 않으면 2007로 셋팅한다.
	' 환경설정 -> 기타정보 - > 연말정산 설정 -> 서류제출기한이 지난 경우 기부금 공제내역을 등록 할 수 없다.

	' 1차 수정 2007-11-02 양진원
	' 사업자(주민)번호에 공제대상자의 주민번호 입력시 체크 및 제어

	' 2차 수정 2007-11-09 양진원
	' 기부자성명 필드 추가 콤보박스에 본인 성명만 선택할 수 있도록 필수 입력 체크 

	' 3차 수정 2007-11-16 양진원
	' 기부유형 라벨명에 기부금코드값 추가
	' 기부금 유형이 종교단체 기부금일 경우 기부금여수증 일련번호를 필수로 입력

	' 2008년 연말정산 기부금 명세서 변경사항 2008-10-22 양진원
	'	1. 기부금영수증 일련번호 필드 삭제
	'	    >> 연관된  필수입력 체크 로직 삭제
	'	2. 기부금 코드 추가 : 31  ( 공익법인기부신탁 기부금 공제액 )
	'	   >> 화면 코드값 추가, 50% 기부금 공제액으로 합산처리
	'	3. 기부금명세서 양식 수정
	'	4. 디폴트로 5행의 입력행을 만들어 줌
	'	5. 안내문 payroll과 ipayview 일치 시킴
	'*****************************************************************************************************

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
	sDef = sDef & " SELECT	 	''																							AS BORA_CONFIRM	"
	sDef = sDef & "			,''																								AS BORA_MODE	"
	sDef = sDef & "			,1																								AS BORA_SER		"
	sDef = sDef & "			,'"& COM_CODE &"'																				AS COM_CODE		"
	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YEAR	"
	sDef = sDef & "			,'"& BASE_YEAR &"'																				AS BASE_YYMM	"
	sDef = sDef & "			,'"& EMP_NO &"'																					AS EMP_NO		"
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'																		AS DISPLAY_OFFTYPE	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A040','A010','')	AS ETC_AMT		"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A040','A020','')	AS NTS_AMT		"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A040','A030','')	AS ERR_AMT		"				
	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>

<body oncontextmenu='return false' ondragstart='return false' onselectstart='return false' BGCOLOR="#FFFFFF" onload="initializeScreen();" oncontextmenu='return false' ondragstart='return false' onselectstart='return false'> 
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
<table align=center><tr><td>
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
				※정치자금 기부금은 근로자 본인 기부금만 소득공제 대상입니다.<br>
				※정치자금 기부금은 사업자번호, 기부처를 입력하지 않습니다.<br>
				<!--※기부년월 및 사업자(주민)번호는 "-" 자동으로 입력됩니다.<br>-->
				※기부년월 및 사업자(주민)번호는 "-" 없이 숫자만 입력하시기 바랍니다.<br>
				
			
				</font>
				<font color="red">
				※주민등록번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
				※처리 결과가 "오류" 및 "공백"인 금액은 소득공제신고서 출력및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>				
				※ 국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
		        ※ 기타(회사지원 등)금액은 기타제외금액 항목에 입력하여 주시기 바랍니다.  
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

</td></tr><tr><td>

<div align="center" ID="S2">
	<%	
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.COM_CODE																							"
		sDef = sDef & "			,A.BASE_YEAR																						"
		sDef = sDef & "			,A.EMP_NO																							"
		sDef = sDef & "			,A.IDX																								"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(B.JUMIN_NO,'A010')						AS JUMIN_NO				"
		sDef = sDef & "			,CASE WHEN ISNULL(B.JUMIN_NO,'') = '' THEN ISNULL(A.TAX_DEDU_NAME,'')								"	
		sDef = sDef & "			  	  ELSE ISNULL(B.K_NAME,'')																		"
		sDef = sDef & "			 END 																		AS K_NAME				"
		sDef = sDef & "			,A.REGI_NO																							"
		sDef = sDef & "			,A.COM_NAME																							"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(A.DONATION_REGI_NO,'A010')				AS DONATION_REGI_NO		"
		sDef = sDef & "			,A.DONATION_NAME																					"
		sDef = sDef & "			,A.DONATION_YYMM																					"
		sDef = sDef & "			,ISNULL(A.DONATION_CNT,0)													AS DONATION_CNT			"
		sDef = sDef & "			,ISNULL(A.DONATION_AMT,0)													AS DONATION_AMT			"
		sDef = sDef & "			,ISNULL(A.DONATION_AMT_EXC_1,0)												AS DONATION_AMT_EXC_1	"
		sDef = sDef & "			,ISNULL(A.DONATION_AMT_EXC_2,0)												AS DONATION_AMT_EXC_2	"
		sDef = sDef & "			,A.DONATIONER																						"
		sDef = sDef & "			,A.TAX_DEDU_NUM																						"
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')														AS E_FILE_YN			"
		sDef = sDef & "			,ISNULL(A.APPLY_YN,'')														AS APPLY_YN				"
		sDef = sDef & "			,ISNULL(B.RELATION,'')														AS RELATION				"		
		sDef = sDef & "			,ISNULL(B.BASIC,'')																AS BASIC				"				
		
		If Display_OffType = "N" AND PRINT_YN = "N" Then	
			sDef = sDef & "			,A.DONATION_TYPE																				"
			sDef = sDef & "			,A.NTS_DATA_GUBUN																				"				
		Else		
			sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','65',DONATION_TYPE) 						AS DONATION_TYPE 		"	
			sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','132',NTS_DATA_GUBUN) 					AS NTS_DATA_GUBUN 		"										
		End If 
		
		sDef = sDef & " FROM	TB6013 A																							"
		SDEF = SDEF & " 		LEFT OUTER JOIN TB6008 B 																			"
		SDEF = SDEF & " 		ON A.COM_CODE = B.COM_CODE 																			"	
		SDEF = SDEF & " 		AND A.EMP_NO = B.EMP_NO 																			"
		SDEF = SDEF & " 		AND A.BASE_YEAR = B.BASE_YEAR 																		"	
		SDEF = SDEF & " 		AND A.TAX_DEDU_NUM = B.NUM 																			"		
		sDef = sDef & " WHERE	1=1																									"
		sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'																		"
		sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'																			"
		sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'																		"
		sDef = sDef & "		AND A.DONATION_TYPE = 'A042'			"
		
		sDef = sDef & "	ORDER BY A.E_FILE_YN DESC																					"
		sDef = sDef & "			,A.APPLY_YN ASC																						"		
		sDef = sDef & "			,A.TAX_DEDU_NUM ASC																					"				

'RESPONSE.WRITE SDEF

		If Display_OffType = "N" AND PRINT_YN = "N" Then
			call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)    
		ELSE
			call BoraLISTSheet(sDef, BoraInit, 10, 2)
		END IF

	%>
</div>
</td></tr></table>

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

<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>



