<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>보험료공제등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">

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
		BASE_YEAR = "2010"
	END IF	
		
	SEARCH_GUBUN =BoraGetValue(BoraInit, "SEARCH_GUBUN") 	
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = REQUEST("SEARCH_GUBUN")
	END IF
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = "A001"
	END IF
	
	sDef = ""                              
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM"
	sDef = sDef & "			,''					AS BORA_MODE"
	sDef = sDef & "			,1					AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO"
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A010','A010','')		AS ETC_AMT	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A010','A020','')		AS NTS_AMT	"		
	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly


	'********************************** 보험료 등록 화면제약조건 및 체크로직 ****************************
	' PROGRAMID : FD11035 
	' TARGET TABLE : TB6015(보험료세부내역)
	' 기초자료 등록 화면에서 년도 값이 넘어 오지 않으면 2008로 셋팅한다.

	' 1차 수정 2007-11-02 양진원
	' 기본공제대상자만 조회리스트에 보여준다.
	' 장애인전용보험료는 장애인으로 체크된 인원만 입력(계약자 or 피보험자)할 수 있도록 체크 및 제어
	' 주민번호, 성명은 계약자주민번호, 계약자, 피보험자주민번호, 피보험자로 필드를 분리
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
			BoraData.addCondition(new Condition("Isnull(A.BASIC,'N')", OPERATION_EQUALS, "'Y'"));
//			BoraData.addCondition(new Condition("Isnull(A.WITH_GUBUN,'N')", OPERATION_EQUALS, "'Y'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			BoraData.addMapping("S2_HANDI", "HANDI");			
			
			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}

		if(fieldName == "S2_JUMIN_NO1"){
			var BoraData = new DataDictionary("D_TB6004_1");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addCondition(new Condition("Isnull(A.BASIC,'N')", OPERATION_EQUALS, "'Y'"));
//			BoraData.addCondition(new Condition("Isnull(A.WITH_GUBUN,'N')", OPERATION_EQUALS, "'Y'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO1", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME1", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM1", "NUM");
			BoraData.addMapping("S2_HANDI1", "HANDI");
			
			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}

		if(fieldName == "S2_JUMIN_NO2"){
			var BoraData = new DataDictionary("D_TB6004_1");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addCondition(new Condition("Isnull(A.BASIC,'N')", OPERATION_EQUALS, "'Y'"));
//			BoraData.addCondition(new Condition("Isnull(A.WITH_GUBUN,'N')", OPERATION_EQUALS, "'Y'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO2", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME2", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM2", "NUM");
			BoraData.addMapping("S2_HANDI2", "HANDI");
			
			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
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
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		
		if(conf=="Y"){
			var jno = getFieldValue("S2_JUMIN_NO",i);
			var ndg = getFieldValue("S2_NTS_DATA_GUBUN",i);
			var eia = getFieldValue("S2_ETC_INSU_AMT",i);
			var hia = getFieldValue("S2_HANDI_INSU_AMT",i);
			var handi = getFieldValue("S2_HANDI",i);
			var handi1 = getFieldValue("S2_HANDI1",i);
			var handi2 = getFieldValue("S2_HANDI2",i);			
			var Tax_Dedu_Num = getFieldValue("S2_TAX_DEDU_NUM",i);			
			var Tax_Dedu_Num1 = getFieldValue("S2_TAX_DEDU_NUM1",i);			
			var Tax_Dedu_Num2 = getFieldValue("S2_TAX_DEDU_NUM2",i);												

			
			while(eia.indexOf(",")!=-1){
			eia = eia.replace(",","");
			}
			while(hia.indexOf(",")!=-1){
			hia = hia.replace(",","");
			}
			
			if (Tax_Dedu_Num == "") {
				setFieldValue("S2_TAX_DEDU_NUM", i, "-1");
			}
			

			if (Tax_Dedu_Num1 == "") {
				setFieldValue("S2_TAX_DEDU_NUM1", i, "-1");
			}


			if (Tax_Dedu_Num2 == "") {
				setFieldValue("S2_TAX_DEDU_NUM2", i, "-1");
			}


			if(Jumin_Check(jno)){
			}else{
				alert("주민번호가 잘못되었습니다");		
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
				return false;			
			}
			
			if(ndg == ""){
				alert("국세청자료 선택은 필수입니다");		
				document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();		
				return false;			
			}
			
			//장애인전용보험료는 비장애인은 등록 할 수 없음.
			//연말정산 수정사항 2010-01-14 권철규 
			//변경전 : 계약자나 피보험자 모두가 비 장애인일 시  장애인 전용보험 입력 할 수 없음(계약자가 장애인이고 피보험자가 장애인이 아니여도 장애인 전용보험 등록 할 수 있음)
			//변경후 : 피보험자가 장애인이 아니면 장애인 전용보험을 등록 할 수  없다.  
//			if(handi == "N" && handi1 == "N" && eval(hia) != 0){
				if ((handi1 != "") && (handi2 != "")) {

					if((handi1 == "N" || handi2 == "N") && eval(hia) != 0){			
						alert("장애인전용보험료는 비장애인은 등록 할 수 없습니다.");
						document.getElementById("S2_TROW" + i + "_HANDI_INSU_AMT").focus();
						return false;
					}

				} else if ((handi1 != "") && (handi2 == "")) {					
				

					if((handi1 == "N") && eval(hia) != 0){			
						alert("장애인전용보험료는 비장애인은 등록 할 수 없습니다.");
						document.getElementById("S2_TROW" + i + "_HANDI_INSU_AMT").focus();
						return false;
					}
				}


			//일반보험료 또는 장애인전용 둘중하나에는 금액이 존재해야 함.
			//if( eval(eia) + eval(hia) == 0 ) {
			//	alert("일반보험료 또는 장애인전용 둘 중 한곳은 보험료 금액을 입력하여야 합니다.");		
			//	document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT").focus();		
			//	return false;			
			//}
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
	var BoraData = new DataDictionary("G_FD11005_1");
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
  
//주민번호 체크
function Jumin_Check(Jumin_No){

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

function afterinitializeScreen(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	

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
	document.getElementById("S2_TROW" + rcnt + "_ETC_INSU_AMT").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_HANDI_INSU_AMT").style.background = "#FFFFFF";
	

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
			BoraData.addPara("PROGRAM_NAME","FD06010");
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
<BODY BGCOLOR="#FFFFFF" onload="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
</div>
<div CLASS="BUTTON_DIV">
<table width=100%>
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL">
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
	</TR>
</TABLE>
</div><br>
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
		sDef = sDef & " SELECT	"
		sDef = sDef & " 		 A.COM_CODE							"
		sDef = sDef & " 		,A.EMP_NO							"
		sDef = sDef & " 		,A.BASE_YEAR						"
		sDef = sDef & " 		,A.IDX								"
		sDef = sDef & " 		,A.ETC_INSU_AMT						"
		sDef = sDef & " 		,A.HANDI_INSU_AMT					"
		sDef = sDef & " 		,A.NTS_DATA_GUBUN					"
		sDef = sDef & " 		,A.TAX_DEDU_NUM						"
		sDef = sDef & " 		,A.TAX_DEDU_NUM1					"
		sDef = sDef & " 		,B.HANDI							"
		sDef = sDef & " 		,C.HANDI		AS	HANDI1			"
		sDef = sDef & " 		,B.K_NAME							"
		sDef = sDef & " 		,B.JUMIN_NO							"
		sDef = sDef & " 		,C.K_NAME		AS	K_NAME1			"
		sDef = sDef & " 		,C.JUMIN_NO	AS	JUMIN_NO1			"
		sDef = sDef & " 		,D.K_NAME		AS	K_NAME2			"
		sDef = sDef & " 		,D.JUMIN_NO		AS	JUMIN_NO2		"	
		sDef = sDef & " 		,D.HANDI		AS	HANDI2			"	
		sDef = sDef & " 		,A.TAX_DEDU_NUM2					"				
		sDef = sDef & "			,ISNULL(A.E_ETC_INSU_AMT,0)												AS E_ETC_INSU_AMT		"		
		sDef = sDef & "			,ISNULL(A.I_ETC_INSU_AMT,0)												AS I_ETC_INSU_AMT		"				
		sDef = sDef & "			,ISNULL(A.E_HANDI_INSU_AMT,0)											AS E_HANDI_INSU_AMT		"		
		sDef = sDef & "			,ISNULL(A.I_HANDI_INSU_AMT,0)											AS I_HANDI_INSU_AMT		"				
		'2010-11-19 권철규 제외금액 추가
		sDef = sDef & "			,ISNULL(A.EXCEPTION_AMT1,0)			AS	EXCEPTION_AMT1	"		
		sDef = sDef & "			,ISNULL(A.EXCEPTION_AMT2,0)			AS	EXCEPTION_AMT2	"	
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')		AS E_FILE_YN						"											
		sDef = sDef & " FROM	TB6015 A							"
		sDef = sDef & "			LEFT OUTER JOIN TB6004 B			"
		sDef = sDeF & "			ON A.COM_CODE		= B.COM_CODE	"
		sDef = sDeF & "			AND A.EMP_NO		= B.EMP_NO		"
		sDef = sDef	& "			AND A.BASE_YEAR		= B.BASE_YEAR	"
		sDef = sDef & "			AND A.TAX_DEDU_NUM	= B.NUM			"
		sDef = sDef & "			LEFT OUTER JOIN TB6004 C			"
		sDef = sDeF & "			ON A.COM_CODE		= C.COM_CODE	"
		sDef = sDeF & "			AND A.EMP_NO		= C.EMP_NO		"
		sDef = sDef	& "			AND A.BASE_YEAR		= C.BASE_YEAR	"
		sDef = sDef & "			AND A.TAX_DEDU_NUM1	= C.NUM			"

		sDef = sDef & "			LEFT OUTER JOIN TB6004 D"
		sDef = sDef & "			ON A.COM_CODE = D.COM_CODE"
		sDef = sDef & "			AND A.EMP_NO = D.EMP_NO"
		sDef = sDef	& "			AND A.BASE_YEAR = D.BASE_YEAR"
		sDef = sDef & "			AND A.TAX_DEDU_NUM2 = D.NUM"		
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"

		sDef = sDef & "		AND (('"& SEARCH_GUBUN &"' = 'A001' AND 1 = 1 ) OR ('"& SEARCH_GUBUN &"' = 'A002' AND ISNULL(A.ETC_INSU_AMT,0)+ISNULL(A.HANDI_INSU_AMT,0) <> ISNULL(A.I_ETC_INSU_AMT,0)+ISNULL(A.I_HANDI_INSU_AMT,0)))	"

		sDef = sDef & "	ORDER BY A.E_FILE_YN 						"
		sDef = sDef & "			,A.TAX_DEDU_NUM 					"					

		call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)    

%>
</div>

<BR>
<div CLASS="BUTTON_DIV">
	<table width=100%>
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
<%

Rs.Close


	SDEF = ""	
	SDEF = SDEF & " EXEC P_FD06010_A002 					"
	SDEF = SDEF & " 		 @COM_CODE = '"& COM_CODE &"'	"
	SDEF = SDEF & " 		,@BASE_YEAR = '"& BASE_YEAR &"'	"
	SDEF = SDEF & " 		,@EMP_NO = '"& EMP_NO &"'		"		


	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>


<DIV STYLE="DISPLAY:NONE">

<%=BoraGetTag(Rs,"BORA_CONFIRM",3)%>
<%=BoraGetTag(Rs,"BORA_MODE",3)%>
<%=BoraGetTag(Rs,"BORA_SER",3)%>

<%=BoraGetTag(Rs,"BASE_YEAR",3)%>
<%=BoraGetTag(Rs,"EMP_NO",3)%>
<%=BoraGetTag(Rs,"K_NAME",3)%>

<%=BoraGetTag(Rs,"WORKER_ETC_INSUR",3)%>
<%=BoraGetTag(Rs,"WORKER_HANDI_INSUR",3)%>

<%=BoraGetTag(Rs,"WORKER",3)%>

<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
</DIV>

<DIV class="MASTER_DIV" align='center' id="S3">

<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:700" border="1" bordercolor="#C3C3C3">
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%;  HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">변경전금액</TD>				
		<TD STYLE="WIDTH:50%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">정정사유</TD>						
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">입력자</TD>
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">추가서류</TD>				
	</TR>	
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER" rowspan="2">보험료공제</TD>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">보장성보험</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"ETC_INSU_AMT",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:50%"><%=BoraGetTag(Rs,"NOTE_ETC_INSUR",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_ETC_INSUR",3)%></TD>		
		<TD ALIGN="CENTER"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%" rowspan="2"><%=BoraGetTag(Rs,"ADDDOCU_INSUR",3)%></TD>		
	</TR>
	<TR>
		<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#C6D9ED" ALIGN="CENTER">장애인보험</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HANDI_INSU_AMT",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:50%"><%=BoraGetTag(Rs,"NOTE_HANDI_INSUR",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HANDI_INSUR",3)%></TD>		
	</TR>
</TABLE>
</DIV>


<%
	Call BoraScreenInfo(3,1)
%>


<div CLASS="BUTTON_DIV">
	<table width=100%>
		<TR>
			<TD align="right">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
		</TR>
	</TABLE>
</div>

<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>


