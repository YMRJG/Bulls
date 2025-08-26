<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>우리사주조합기부금등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,SEARCH_GUBUN
	DIM AP_RECV_DATE

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

	EMP_NO =BoraGetValue(BoraInit, "EMP_NO")
	IF EMP_NO = "" THEN 
		EMP_NO = REQUEST("EMP_NO")
	End IF
	
'	EMP_NO = REQUEST("EMP_NO")
'	IF EMP_NO = "" THEN 
'			EMP_NO =BoraGetValue(BoraInit, "EMP_NO")
'	End IF	
	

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

'	Response.Write "BASE_YEAR :" & BASE_YEAR	

'=====================================================================
	DIM JUMIN_NO

	sDef = ""
	sDef = sDef & " SELECT										"
	sDef = sDef & "			A.K_NAME							"
	sDef = sDef & "			,A.RELATION							"
	sDef = sDef & "			,B.SMALL_NAME AS RELATION_NAME		"
	'주민등록 번호 암/복호화 2010-09-03 권철규
	'sDef = sDef & "		,A.JUMIN_NO							"
	sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010') 	AS	JUMIN_NO	"
	sDef = sDef & "			,ISNULL(A.HANDI,'N') AS HANDI		" 
	sDef = sDef & "			,A.BASE_YEAR AS BASE_YEAR			"
	sDef = sDef & "			,A.NUM								"
	sDef = sDef & "	FROM  	TB6004 A							"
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


	sDef = ""                              
	sDef = sDef & " SELECT	 	''			AS BORA_CONFIRM"
	sDef = sDef & "			,''			AS BORA_MODE"
	sDef = sDef & "			,1			AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YYMM"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO"
	sDef = sDef & "			, dbo.F_GETJUMINNO('"& COM_CODE &"','"& EMP_NO &"')		AS JUMIN_NO "	
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A041','A010','')	AS ETC_AMT	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A041','A020','')	AS NTS_AMT	"			

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly


	'********************************** 기부금 등록 화면제약조건 및 체크로직 ****************************
	' PROGRAMID : FD11043 
	' TARGET TABLE : TB6012(기부금명세서)

	' 1차 수정 2007-11-02 양진원
	' 사업자(주민)번호에 공제대상자의 주민번호 입력시 체크 및 제어

	' 2차 수정 2007-11-09 양진원
	' 기부자성명 필드 추가 콤보박스에 본인 성명만 선택할 수 있도록 필수 입력 체크 

	' 3차 수정 2007-11-16 양진원
	' 기부유형 라벨명에 기부금코드값 추가
	' 기부금 유형이 종교단체 기부금일 경우 기부금영수증 일련번호를 필수로 입력


	' 2008년 연말정산 기부금 명세서 변경사항 2008-10-22 양진원
	'	1. 기부금영수증 일련번호 필드 삭제
	'	    >> 연관된  필수입력 체크 로직 삭제
	'	2. 기부금 코드 추가 : 31  ( 공익법인기부신탁 기부금 공제액 )
	'	   >> 화면 코드값 추가, 50% 기부금 공제액으로 합산처리
	'	3. 기부금명세서 양식 수정
	'	4. 디폴트로 5행의 입력행을 만들어 줌
	'	5. 안내문 payroll과 ipayview 일치 시킴
	'*****************************************************************************************************

%>

<script language="javascript">


/******* 자료사전 *******/
function dataViewerSet(fieldName)
{
		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_1");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addQuery("(A.RELATION = 'A000')");
			BoraData.addQuery("RELATION IS NOT NULL");
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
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
function REMOVEHYPEN(el){
	var strNo = el.value;
	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}
	
	el.value = strNo;
	el.select();
}
function fnChkKnd(strNo){
	var knd = 0;

	while(strNo.indexOf("-")!=-1){
		strNo= strNo.replace("-","");
	}
	
	if(getValue("S2_DONATION_TYPE")=="A020" && getValue("S2_DONATION_REGI_NO")=="*"){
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
	

	/*
		사업자 등록번호 체크 회피로직 방지룰 추가.
		2010-02-04 권철규 
		-- 사업자 번호를  0으로 채우면 체크룰을 회피 할수 있었으나 이를 막기 위해 사업자 번호를 0으로 채울시 
		   잘못된 사업자 번호로 인정 경고메세지를 보여준다. 
	*/	

	if (strNo == "0000000000") {
		knd = 0;
	}
	
	if (strNo == "000000000"){
		knd = 0;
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
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var donation_amt = delComma(getFieldValue("S2_DONATION_AMT",i));	
		var donation_amt_exc_1 = delComma(getFieldValue("S2_DONATION_AMT_EXC_1",i));
		var donation_amt_exc_2 = delComma(getFieldValue("S2_DONATION_AMT_EXC_2",i));	
		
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
		
		
		if(conf=="Y"){
			var rno = getFieldValue("S2_DONATION_REGI_NO",i);
			var DONATIONTYPE = getFieldValue("S2_DONATION_TYPE",i);
			var TAX_DEDU_NUM = getFieldValue("S2_TAX_DEDU_NUM",i);
			var NTS_DATA_GUBUN = getFieldValue("S2_NTS_DATA_GUBUN",i);															
			
				//	기부금 유형이 정치자금 기부금일 경우 본인만 입력 할 수 있다 2009-02-03 양진원
				if (DONATIONTYPE=="A020" && TAX_DEDU_NUM != 0) {
					alert("기부유형이 정치자금 기부금일 경우는 본인만 입력할 수 있습니다.");
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}
				
				if (DONATIONTYPE=="A042" && TAX_DEDU_NUM != 0) {
					alert("기부유형이 우리사주조합 기부금일 경우는 본인만 입력할 수 있습니다.");
					document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
					return false;			
				}
				
				if (eval(donation_amt) < (eval(donation_amt_exc_1) + eval(donation_amt_exc_2))) {
					alert("기타 제외금액이 기부금 금액을 초과 하였습니다.");
					document.getElementById("S2_TROW" + i + "_DONATION_AMT_EXC_2").focus();
					return false;
				}									
				
/*
			var DONATIONNUM = getFieldValue("S2_DONATION_NUM",i);
					기부금 유형이 종교단체 기부금일 경우 기부금영수증 일련번호를 필수로 입력 2007-11-16 양진원
					기부금 영수증 일련번호 필드 삭제 2008-10-22 양진원
				if (DONATIONTYPE=="A041" && DONATIONNUM == "") {
					alert("기부유형이 종교단체 기부금일 경우는 기부금영수증 일련번호를 입력하셔야 합니다.");
					document.getElementById("S2_TROW" + i + "_DONATION_NUM").focus();		
					return false;			
				}
*/
				//	사업자(주민)번호에 공제대상자의 주민번호 입력시 체크 및 제어 2007-11-02 양진원
				//	tb6008의 주민번호를 얻어온다
				var Check_Jumin_No = "<%=JUMIN_NO%>";
				var val = rno.replace("-","");
				//  전달된 인자(Check_Jumin_No)를 "|"로 구분하여 배열처리한다.
			    var	newCheck_Jumin_No = new Array();
				newCheck_Jumin_No = Check_Jumin_No.split("|");
			    var tempjumin;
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
				if 	(DONATIONTYPE != "A020") {
	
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
						alert("사업자(주민)번호가 잘못되었습니다.");
						document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").focus();
						return false;
					}


				}	// 사업자 등록번호 체크 끝.. 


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
	var BoraData = new DataDictionary("G_FD11003_2");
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
	var dcost6 = SelectValue(DataValue,"DONATION6");	
	
	if(opener!=null){
		if (opener.form.Donation1 != null){
			opener.form.Donation1.value = addComma(dcost1);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0 && dcost6==0){
				opener.form.Donation1.readOnly = false;
				opener.form.Donation1.style.borderStyle = "solid";
			}else{
				opener.form.Donation1.readOnly = true;
				opener.form.Donation1.style.borderStyle = "none";
			}
		}	
		if (opener.form.Donation2 != null){
			opener.form.Donation2.value = addComma(dcost2);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0 && dcost6==0){
				opener.form.Donation2.readOnly = false;
				opener.form.Donation2.style.borderStyle = "solid";
			}else{
				opener.form.Donation2.readOnly = true;
				opener.form.Donation2.style.borderStyle = "none";
			}			
		}	
		if (opener.form.Donation3 != null){
			opener.form.Donation3.value = addComma(dcost3);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0 && dcost6==0){
				opener.form.Donation3.readOnly = false;
				opener.form.Donation3.style.borderStyle = "solid";
			}else{
				opener.form.Donation3.readOnly = true;
				opener.form.Donation3.style.borderStyle = "none";
			}			
		}		
		if (opener.form.Donation4 != null){
			opener.form.Donation4.value = addComma(dcost4);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0 && dcost6==0){
				opener.form.Donation4.readOnly = false;
				opener.form.Donation4.style.borderStyle = "solid";
			}else{
				opener.form.Donation4.readOnly = true;
				opener.form.Donation4.style.borderStyle = "none";
			}			
		}		
		if (opener.form.Donation5 != null){
			opener.form.Donation5.value = addComma(dcost5);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0 && dcost6==0){
				opener.form.Donation5.readOnly = false;
				opener.form.Donation5.style.borderStyle = "solid";
			}else{
				opener.form.Donation5.readOnly = true;
				opener.form.Donation5.style.borderStyle = "none";
			}			
		}						
		if (opener.form.Donation6 != null){
			opener.form.Donation6.value = addComma(dcost6);
			if(dcost1==0 && dcost2==0 && dcost3==0 && dcost4==0 && dcost5==0 && dcost6==0){
				opener.form.Donation6.readOnly = false;
				opener.form.Donation6.style.borderStyle = "solid";
			}else{
				opener.form.Donation6.readOnly = true;
				opener.form.Donation6.style.borderStyle = "none";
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

 ==>> 해당로직 삭제 전체 매체 신고시 국세청 자료도 사업자 등록번호 필수 입력 	



function DATADEFAULT() {

		var ele = event.srcElement;
		
		//alert (ele.id)
		
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);

		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
		
		//var DONATIONTYPE = getValue("S2_DONATION_TYPE");

		var NTS_DATA_GUBUN = getFieldValue("S2_NTS_DATA_GUBUN",RowCnt);	
		var DONATIONTYPE = getFieldValue("S2_DONATION_TYPE",RowCnt);			

		if(NTS_DATA_GUBUN == "A020"){
		
			setFieldValue("S2_DONATION_REGI_NO", RowCnt, "*");
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = "true";
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#C0C0C0";

		} else if ((NTS_DATA_GUBUN != "A020")&&(DONATIONTYPE != "A020")) {
		
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt + "_DONATION_REGI_NO").style.background = "#FFFFFF";
		}
}

*/


// 정치자금
function DONATIONDEFAULT() {

		var ele = event.srcElement;
		
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);

		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

		//var DONATIONTYPE = getValue("S2_DONATION_TYPE");

		var DONATIONTYPE = getFieldValue("S2_DONATION_TYPE",RowCnt);
		var TAX_DEDU_NUM = getFieldValue("S2_TAX_DEDU_NUM",RowCnt);
		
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
		var DONATION_AMT2 = getFieldValue("S2_DONATION_AMT2",i);
		if(conf=="Y"){

			setFieldValue("S2_BORA_MODE", i, "UPD");
			setFieldValue("S2_DONATION_AMT", i, DONATION_AMT2);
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

function DONATION_YYMM(){

	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	var FieldValue = getFieldValue(ele.name, RowCnt);
	var	BASE_YEAR = getValue("S1_BASE_YEAR");
	var DONATION_YYMM = getFieldValue("S2_DONATION_YYMM",RowCnt);
		BASE_YEAR = BASE_YEAR.substring(0,4);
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


function afterinitializeScreen()
{

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.

	var RowCnt_basic = 5;
	var RowCnt = getCurrentRowCnt(2);
	var RowCnt2 = RowCnt_basic - parseInt(RowCnt);
	var RowCnt_focus = parseInt(RowCnt) + 1;

	if (RowCnt < RowCnt_basic) 
	{	
		for(var kk = 1; kk <= RowCnt2; kk++)
		{
			BoraTable.RowInsert(2);
		}
		if(RowCnt == 1)
		{
			document.getElementById("S2_TROW"+"1"+"_JUMIN_NO").focus();
		}else{
			document.getElementById("S2_TROW"+RowCnt_focus+"_JUMIN_NO").focus();
		}
	}		
	
	for(var i=1;i<=rcnt;i++)
	{

//	var NTS_DATA_GUBUN = getFieldValue("S2_NTS_DATA_GUBUN",i);
//		if(NTS_DATA_GUBUN == "A020")

		var DONATIONTYPE = getFieldValue("S2_DONATION_TYPE",i);
		var S2_E_FILE_YN = getFieldValue("S2_E_FILE_YN",i);
		if(S2_E_FILE_YN == "Y")
		{
			document.getElementById("S2_TROW" + i + "_K_NAME").readOnly = true;
			document.getElementById("S2_TROW" + i + "_K_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_YYMM").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_YYMM").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_CNT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_CNT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_AMT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_AMT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_TYPE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_TYPE").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").readOnly = true;
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").style.background = "#C0C0C0";
		}
		else if(DONATIONTYPE == "A020")
		{
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DONATION_REGI_NO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_DONATION_NAME").style.background = "#C0C0C0";
		}	
	}
	
	return;

}


function afterRowInsert() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	document.getElementById("S2_TROW"+rcnt+"_MODIFY_YN").innerHTML = "<img border=0 src=../images/Modify_btn2.gif>"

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
			BoraData.addPara("PROGRAM_NAME","FD06014");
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

<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"BASE_YYMM",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"JUMIN_NO",1)%>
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
<!--		2014-12-08 연말정산 전산 테스트 중 제거 요청
				※정치자금 기부금은 근로자 본인 기부금만 소득공제 대상입니다.<br>
				※정치자금 기부금은 사업자번호, 기부처를 입력하지 않습니다.<br>
-->
				<!--※기부년월 및 사업자(주민)번호는 "-" 자동으로 입력됩니다.<br>-->
				※기부년월 및 사업자(주민)번호는 "-" 없이 숫자만 입력하시기 바랍니다.<br>
				
			
				</font>
				<font color="red">
<!--		2014-12-08 연말정산 전산 테스트 중 제거 요청
				※주민등록번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
				※처리 결과가 "오류" 및 "공백"인 금액은 소득공제신고서 출력및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>				
				※ 국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
-->
		        ※ 기타(회사지원 등)금액은 기타제외금액 항목에 입력하여 주시기 바랍니다.  
				</font>				
			</td>
		</TR>			
	</TABLE>
</div>
<br>
<div align="center" ID="S1">
	<TABLE CLASS="BORAWRITETABLE">
		<TR>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:25%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:25%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
		</TR>
	</TABLE>
</div><br>
<div align="center" ID="S2">
	<%	
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.COM_CODE								"
		sDef = sDef & "			,A.BASE_YEAR							"
		sDef = sDef & "			,A.EMP_NO								"
		sDef = sDef & "			,A.IDX									"
		''주민등록 번호 암/복호화 2010-09-03 권철규
		'sDef = sDef & "		,A.JUMIN_NO								"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(B.JUMIN_NO,''),'A010') 	AS	JUMIN_NO	"				
		sDef = sDef & "			,B.K_NAME								"
		sDef = sDef & "			,A.REGI_NO								"
		sDef = sDef & "			,A.COM_NAME								"
		''주민등록 번호 암/복호화 2010-09-03 권철규
		'sDef = sDef & "		,A.DONATION_REGI_NO						"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.DONATION_REGI_NO,''),'A010') 	AS	DONATION_REGI_NO	"				
		sDef = sDef & "			,A.DONATION_NAME						"
		sDef = sDef & "			,A.DONATION_YYMM						"
		sDef = sDef & "			,A.DONATION_TYPE						"
		sDef = sDef & "			,A.DONATION_CNT							"
		sDef = sDef & "			,A.DONATION_AMT							"
		sDef = sDef & "			,A.NTS_DATA_GUBUN						"		
		sDef = sDef & "			,A.DONATIONER							"
'		sDef = sDef & "			,A.DONATION_NUM							"
		sDef = sDef & "			,A.TAX_DEDU_NUM							"		
		sDef = sDef & "			,ISNULL(A.DONATION_AMT_EXC_1,0)												AS DONATION_AMT_EXC_1	"
		sDef = sDef & "			,ISNULL(A.DONATION_AMT_EXC_2,0)												AS DONATION_AMT_EXC_2	"
		sDef = sDef & "			,ISNULL(A.E_DONATION_AMT,0) 		AS	E_DONATION_AMT	"		
		sDef = sDef & "			,ISNULL(A.I_DONATION_AMT,0) 		AS	I_DONATION_AMT	"		
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')				AS 	E_FILE_YN		"								
		sDef = sDef & "			,CASE WHEN ISNULL(A.DONATION_AMT,0) - ISNULL(A.DONATION_AMT_EXC_1,0) - ISNULL(A.DONATION_AMT_EXC_2,0) <> ISNULL(A.I_DONATION_AMT,0) THEN '<img border=0 src=../images/Modify_btn.gif>' ELSE '<img border=0 src=../images/Modify_btn2.gif>' END AS	MODIFY_YN	"
		sDef = sDef & " FROM	TB6012 A	"
		sDef = sDef & " 		LEFT OUTER JOIN TB6004 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"				
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.DONATION_TYPE IN ('A042')"
		sDef = sDef & "		AND (('"& SEARCH_GUBUN &"' = 'A001' AND 1 = 1 ) OR ('"& SEARCH_GUBUN &"' = 'A002' AND ISNULL(A.DONATION_AMT,0) - ISNULL(A.DONATION_AMT_EXC_1,0) - ISNULL(A.DONATION_AMT_EXC_2,0)  <> ISNULL(A.I_DONATION_AMT,0)))	"
									
		'response.write  sDef 

		call BoraDetailSheetGen	(sDef, BoraInit, 31, 2)    

	%>
</div>
<BR>
<div CLASS="BUTTON_DIV">
	<table width=100%>
		<TR>
			<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
			<TD align="right">
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
			<% Else %>
			<TD align="right">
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


<%=BoraGetTag(Rs,"WORKER_DONATION5",3)%>
<%=BoraGetTag(Rs,"WORKER_DONATION1",3)%>
<%=BoraGetTag(Rs,"WORKER_DONATION2",3)%>
<%=BoraGetTag(Rs,"WORKER_DONATION2_1",3)%>
<%=BoraGetTag(Rs,"WORKER_DONATION3",3)%>
<%=BoraGetTag(Rs,"WORKER_DONATION4",3)%>
<%=BoraGetTag(Rs,"WORKER_DONATION6",3)%>
<%=BoraGetTag(Rs,"WORKER_DONATION_ETC",3)%>

<%=BoraGetTag(Rs,"WORKER",3)%>

<%=BoraGetTag(Rs,"DONATION_ETC",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION_ETC",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION_ETC",3)%>


<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
<%=BoraGetTag(Rs,"ADDDOCU_DONATION",3)%>

<%=BoraGetTag(Rs,"DONATION5",3)%>
<%=BoraGetTag(Rs,"PAY_DONATION5",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION5",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION5",3)%>
<%=BoraGetTag(Rs,"DONATION1",3)%>
<%=BoraGetTag(Rs,"PAY_DONATION1",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION1",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION1",3)%>
<%=BoraGetTag(Rs,"DONATION2",3)%>
<%=BoraGetTag(Rs,"PAY_DONATION2",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION2",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION2",3)%>

<%=BoraGetTag(Rs,"DONATION2_1",3)%>
<%=BoraGetTag(Rs,"PAY_DONATION2_1",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION2_1",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION2_1",3)%>

<%=BoraGetTag(Rs,"DONATION6",3)%>
<%=BoraGetTag(Rs,"PAY_DONATION6",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION6",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION6",3)%>

<%=BoraGetTag(Rs,"DONATION4",3)%>
<%=BoraGetTag(Rs,"PAY_DONATION4",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION4",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION4",3)%>

<%=BoraGetTag(Rs,"DONATION3",3)%>
<%=BoraGetTag(Rs,"PAY_DONATION3",3)%>
<%=BoraGetTag(Rs,"NOTE_DONATION3",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_DONATION3",3)%>
</div>
<!--
<DIV class="MASTER_DIV" align='center' id="S3">
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:800" border="1" bordercolor="#C3C3C3">
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경전금액</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경후금액</TD>
		<TD STYLE="WIDTH:42%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정정사유</TD>	
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">입력자</TD>
	</TR>
-->	
	<!--<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="7">기부금</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정치자금<br>기부금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"DONATION5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_DONATION5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_DONATION5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_DONATION5",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">법정<br>
		기부금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"DONATION1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_DONATION1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_DONATION1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_DONATION1",3)%></TD>	
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">특례<br>
		기부금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"DONATION2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_DONATION2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_DONATION2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_DONATION2",3)%></TD>	
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">공익법인<br>신탁특례<br>기부금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"DONATION2_1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_DONATION2_1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_DONATION2_1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_DONATION2_1",3)%></TD>		
	</TR>-->
<!--
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="1">기부금</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">우리사주<br>조합<br>기부금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"DONATION3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_DONATION3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_DONATION3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_DONATION3",3)%></TD>
	</TR>
-->
	<!--<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">종교단체 외<br>지정<br>기부금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"DONATION6",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_DONATION6",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_DONATION6",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_DONATION6",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">종교단체<br>지정<br>기부금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"DONATION4",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_DONATION4",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_DONATION4",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_DONATION4",3)%></TD>
	</TR>-->
<!--
</TABLE>
</DIV>
-->

<%
	Call BoraScreenInfo(3,1)
%>
<!--
<div CLASS="BUTTON_DIV" align='center'>
<table STYLE="WIDTH:100%">
	<TR>
			<%' If (AP_RECV_DATE < Left(Now(),10) AND (UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" OR UCASE(LEFT(Session("User_Id"),7)) = "PAYTEMP")) OR (UCASE(Session("User_Id")) <> "PAYTEMP31" OR UCASE(Session("User_Id")) <> "PAYTEMP32" OR UCASE(Session("User_Id")) <> "PAYTEMP33" OR UCASE(Session("User_Id")) <> "PAYTEMP34") Then %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<%' Else %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick="javascript:SendData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<%' End If %>
	</TR>
</TABLE>
</div>
-->
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
