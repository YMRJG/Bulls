$(function() {

  // 레이어.공통.종료
  $("#idLayerDestroyTrigger").click(function(){
    $.fn.layerProcDelete();
    return ;
  });

});

//#######
// 사용자 함수
//#######
//C.F. Get ADD Employee Select Info
$.fn.getEmployeeSelectProc = function(val){
//  alert("getEmployeeSelectProc::" + val);
  if(val == ""){
    alert("사원추가에 필요한 정보가 없습니다.   ");
    return false;
  }
  var arrEmployeeList = val;
  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntGetEmployeeProcAjax.php",
    dataType : "json",
    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "arrEmployeeList": arrEmployeeList,
      "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['result'] == '1'){
//        alert('OK: rtnEMPLCODE:' + returnData['rtnEmployeeData']);
        $.fn.setAddEmployeeInList(returnData['rtnEmployeeData']);
      }else{
        alert("로딩실패(MSG:" + returnData['result'] + " :: " + returnData['rtnEmployeeData'] + ")");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.1" + error);
    }
  });

  return;
}
//C.F. Get ADD Employee Select Info
$.fn.getDayWorkerSelectProc = function(val){
//  alert("getDayWorkerSelectProc::" + val);
  if(val == ""){
    alert("사원추가에 필요한 정보가 없습니다.   ");
    return false;
  }
  var arrEmployeeList = val;
  $.ajax({
    type : "POST", 
    // 사원 추가 proc 같이 사용
    url : "/pzPayment/php/inPaymentMntGetEmployeeProcAjax.php",
//    url : "/pzPayment/php/inPaymentMntGetDayWorkerProcAjax.php",
    dataType : "json",
    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "arrEmployeeList": arrEmployeeList,
      "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['result'] == '1'){
//        alert('OK: rtnEMPLCODE:' + returnData['rtnDayWorkerData']);
        $.fn.setAddDayWorkerInList(returnData['rtnEmployeeData']);
      }else{
        alert("로딩실패(MSG:" + returnData['result'] + " :: " + returnData['rtnEmployeeData'] + ")");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.2" + error);
    }
  });

  return;
}

//C.F. Get Employee Select pay, tax Info
$.fn.getEmployeePaymentTaxSelectProc = function(val) {
//  alert(val);// ulEmplIndxNo
  if(val == ""){
    alert("선택된 사원이 없습니다.   ");
    return false;
  }
  //귀속년월.차수
  var setPmsvTurm = $("#frmPmsvTurmYYYY").val() + $("#frmPmsvTurmMM").val() + $("#frmPmsvTurmCh").val();
  var setEmplIndx = val.replace("ulEmplIndxNo", "");

  // 2015-04-29 추가, 고객 요청으로 정산기간 범위 근태기록 자동 계산, 정산기간 조절 가능
  var setPmsvGvdS = $("#frmPmsvGvdS").val();
  var setPmsvGvdE = $("#frmPmsvGvdE").val();

//  window.console.log(setPmsvGvdS+ " :: " + setPmsvGvdE);

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntGetEmployeeTaxProcAjax.php",
    dataType : "json",
    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "setPmsvTurm": setPmsvTurm,
      "setPmsvType": setPmsvType,
      "setEmplIndx": setEmplIndx,
      "setPmsvGvdS": setPmsvGvdS,
      "setPmsvGvdE": setPmsvGvdE,
      "setChkMd5": setChkMd5
    },


    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert('OK: rtnEMPLCODE:' + rtnArrValue['rtnEmployeeData']);
        $.fn.setEmployeePaymentTaxSelected(rtnArrValue['rtnValue']);
      }else{
        alert("오류 메시지(:MSG[" + rtnArrValue['rtnFlag'] + "] :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.3" + error);
    }
  });
  return;
}

//C.F. Get Employee Select pay, tax Info
$.fn.getEmployeePaymentTaxSelectProcIng = function(val) {
//  console.log(val);// ulEmplIndxNo
  if(val == ""){
    alert("선택된 사원이 없습니다.   ");
    return false;
  }
  //귀속년월.차수
  var setPmsvTurm = $("#frmPmsvTurmYYYY").val() + $("#frmPmsvTurmMM").val() + $("#frmPmsvTurmCh").val();
  var setEmplIndx = val.replace("ulEmplIndxNo", "");

  // 2015-04-29 추가, 고객 요청으로 정산기간 범위 근태기록 자동 계산, 정산기간 조절 가능
  var setPmsvGvdS = $("#frmPmsvGvdS").val();
  var setPmsvGvdE = $("#frmPmsvGvdE").val();

//  window.console.log(setPmsvGvdS+ " :: " + setPmsvGvdE);

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntGetEmployeeTaxProcAjaxIng.php",
    dataType : "json",
    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "setPmsvTurm": setPmsvTurm,
      "setPmsvType": setPmsvType,
      "setEmplIndx": setEmplIndx,
      "setPmsvGvdS": setPmsvGvdS,
      "setPmsvGvdE": setPmsvGvdE,
      "setChkMd5": setChkMd5
    },


    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert('OK: rtnEMPLCODE:' + rtnArrValue['rtnEmployeeData']);
        $.fn.setEmployeePaymentTaxSelected(rtnArrValue['rtnValue']);
      }else{
        alert("오류 메시지(:MSG[" + rtnArrValue['rtnFlag'] + "] :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.4" + error);
    }
  });
  return;
}


//C.F. Get DayWorkingInMonth Select pay, tax Info
$.fn.getDayWorkingInMonthNTaxSelectProc = function(val){
//  alert(val);return;// ulEmplIndxNo
  if(val == ""){
    alert("선택된 사원이 없습니다.   ");
    return false;
  }
  //귀속년월.차수
  var setPmsvTurm = $("#frmPmsvTurmYYYY").val() + $("#frmPmsvTurmMM").val() + $("#frmPmsvTurmCh").val();
  var setEmplIndx = val.replace("ulEmplIndxNo", "");
  // 2015-12-29 정산기간 설정
  var setPmsvGvdS = $("#frmPmsvGvdS").val();
  var setPmsvGvdE = $("#frmPmsvGvdE").val();

  
//  alert(setPmsvTurm + " :: " + setEmplIndx + " :: " + setPmsvType); return;

  var setUrlAjax = "/pzPayment/php/inPaymentMntDayWorkerGetTaxProcAjax.php";

  $.ajax({
    type : "POST", 
    url : setUrlAjax,
    dataType : "json",
//    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "setPmsvTurm": setPmsvTurm,
      "setEmplIndx": setEmplIndx,
      "setPmsvGvdS": setPmsvGvdS,
      "setPmsvGvdE": setPmsvGvdE,
      "setChkMd5": setChkMd5
    },


    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert('OK: rtnEMPLCODE:' + rtnArrValue['rtnValue']);
        $.fn.setWorkingInDayPaymentTaxSelected(rtnArrValue['rtnValue']);
      }else{
        // 근무일 테이블 초기화
        $.fn.setWorkingInDayPaymentTaxInit();
        alert("" + rtnArrValue['rtnValue'] + "");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.5" + error);
    }
  });
  return;
}

//C.F. 공제항목.국민연금 계산 //기준소득액 * 4.5%
$.fn.getNationalPensionAccount = function(paymentBasicAmount, isEmp4Inco){
  // 2015-09-18 두루누리 사회보험 지원
  var setEmp4Duru = 0;
  if ($("#frmEmp4Duru").length == 1) setEmp4Duru = $("#frmEmp4Duru").val();


/*
// 2016-06-27
2012년 7월 ~ 2013년 6월
상한액 - 국민연금 기준소득월액 3,890,000 = 계산 세액 175,050
하한액 - 국민연금 기준소득월액 240,000 = 계산 세액 10,800

2013년 7월 ~ 2014년 6월
상한액 - 국민연금 기준소득월액 3,980,000 = 계산 세액 179,100
하한액 - 국민연금 기준소득월액 250,000 = 계산 세액 11,250

2014년 7월 ~ 2015년 6월
상한액 - 국민연금 기준소득월액 4,080,000 = 계산 세액 183,600
하한액 - 국민연금 기준소득월액 260,000 = 계산 세액 11,700

2015년 7월 ~ 2016년 6월
상한액 - 국민연금 기준소득월액 4,210,000 = 계산 세액 189,450
하한액 - 국민연금 기준소득월액 270,000 = 계산 세액 12,150

2016년 7월 ~ 2017년 6월
상한액 - 국민연금 기준소득월액 4,340,000 = 계산 세액 195,300
하한액 - 국민연금 기준소득월액 280,000 = 계산 세액 12,600
*/

  // 국민연금 기준소득월액 상하한액 조정 기준 날짜
  var setYYYYMM = $("#frmPmsvTurmYYYY").val() + "" + $("#frmPmsvTurmMM").val();
  var setMinPBA = 0, setMinPBATax = 0;
  var setMaxPBA = 0, setMaxPBATax = 0;
  if(setYYYYMM < 201307) {
    setMinPBA  =   240000; //24만원
    setMaxPBA = 3890000; //389만원
    setMinPBATax =    10800; // 하한액
    setMaxPBATax = 175050;  // 상한액
  }
  else if(setYYYYMM >= 201307 && setYYYYMM < 201407) {
    setMinPBA  =   250000; //25만원
    setMaxPBA = 3980000; //398만원
    setMinPBATax =    11250;  // 하한액
    setMaxPBATax = 179100;  // 상한액
  }
  else if(setYYYYMM >= 201407 && setYYYYMM < 201507) {
    setMinPBA  =   260000; //26만원
    setMaxPBA = 4080000; //408만원 
    setMinPBATax =    11700;  // 하한액
    setMaxPBATax = 183600;  // 상한액 
  }
  else if(setYYYYMM >= 201507 && setYYYYMM < 201607) {
    setMinPBA  =   270000; //27만원
    setMaxPBA = 4210000; //421만원
    setMinPBATax =    12150;  // 하한액
    setMaxPBATax = 189450;  // 상한액 
  }
  else {  /* 2016년 7월 ~ 2017년 6월 */
    setMinPBA  =   280000; //28만원
    setMaxPBA = 4340000; //434만원
    setMinPBATax =    12600;  // 하한액
    setMaxPBATax = 195300;  // 상한액 
  }
  // http://www.nps.or.kr/jsppage/business/insure_cal.jsp
  // 기준소득월액 = 소득월액에서 천원 미만 절사한 금액
  /*
  2016-01-21 김동현과장 요청
  국민연금 기준소득월액이 있을 경우 100단위 절사 * 4.5%
  국민연금 기준소득월액이 없을 경우 과세합계 * 4.5%
  */
  if (isEmp4Inco == "true") 
    paymentBasicAmount = $.fn.getNumberFloor(paymentBasicAmount, 3);
  else 
    paymentBasicAmount = paymentBasicAmount;

  if (typeof(paymentBasicAmount) == "undefined" || paymentBasicAmount <= 0){
    getNPA = 0;
    return parseInt(getNPA);
  }else if(paymentBasicAmount >= 0 && paymentBasicAmount <= setMinPBA){
    paymentBasicAmount = setMinPBA;
  }else if(paymentBasicAmount >= setMaxPBA){
    paymentBasicAmount = setMaxPBA;
  }
  getNPA = paymentBasicAmount * 0.045;
  // 2015-09-18 두루누리 사회보험 지원 50% 감면
  //if (setEmp4Duru == 1) getNPA = getNPA * 0.50;
  
  if (setEmp4Duru == 1) getNPA = getNPA * 0.60;  // 2016-02-02 기존가입 근로자 40%
  else if (setEmp4Duru == 2) getNPA = getNPA * 0.40;  // 2016-02-02 신규가입 근로자 60%

  return parseInt(getNPA);
}

//C.F. 공제항목.건강보험(장기요양보험) 계산
// 보수월액 * 2.945%
// 2015-01-09 2015년 1월 2.997% -> 3.035% 변경
$.fn.getHealthInsuranceAccount = function(paymentBasicAmount, getDedSCut002){  
  var setYYYYMM = $("#frmPmsvTurmYYYY").val() + "" + $("#frmPmsvTurmMM").val();
  var getHIA = new Array();
  if (typeof(paymentBasicAmount) == "undefined" || paymentBasicAmount <= 0){
    getHIA[0] = 0;
    getHIA[1] = 0;
    return getHIA;
  }
//  alert(paymentBasicAmount + " :: " + paymentBasicAmount * 0.02945 + " :: " + parseInt(paymentBasicAmount * 0.02945));
  // 2016-01-05 인상 전 6.07%(3.035% / 3.035%) -> 인상 후 6.12%(3.06% / 3.06%)
  if (setYYYYMM >= 201601) getHIA[0] = parseInt(paymentBasicAmount * 0.0306);
  else  getHIA[0] = parseInt(paymentBasicAmount * 0.03035);
//  alert(getHIA[0]);

//  getHIA[1] = parseInt(getHIA[0] * 2 * 0.03275);
  // 2016-02-01 장기요양보험은 건강보험 최종값(절사 이후) 값의 6.55%
  getHIA[1] = parseInt($.fn.getNumberFloor(getHIA[0], getDedSCut002) * 2 * 0.03275);
  
//console.log("R: " + getHIA[0] + " :: " + getHIA[0] * 2 * 0.03275);
  return getHIA;
}

//C.F. 공제항목.고용보험 계산 [근로자] //보수월액 * 0.65%
$.fn.getUnEmploymentInsuranceAccount = function(paymentBasicAmount) {
  if (typeof(paymentBasicAmount) == "undefined" || paymentBasicAmount <= 0) {
    getUEIA = 0;
    return parseInt(getUEIA);
  }  
  // 2015-09-18 두루누리 사회보험 지원
  var setEmp4Duru = 0;
  if ($("#frmEmp4Duru").length == 1) setEmp4Duru = $("#frmEmp4Duru").val();

  getUEIA = paymentBasicAmount * 0.0065;
  
  // 2015-09-18 두루누리 사회보험 지원 50% 감면
//  if (setEmp4Duru == 1) getUEIA = getUEIA * 0.50;
  if (setEmp4Duru == 1) getUEIA = getUEIA * 0.60;  // 2016-02-02 기존가입 근로자 40%
  else if (setEmp4Duru == 2) getUEIA = getUEIA * 0.40;  // 2016-02-02 신규가입 근로자 60%

//  console.log("고용보험//근로자: " + setEmp4Duru + " :: " + getUEIA);

  return parseInt(getUEIA);
}


// 2015-09-21 고용보험 사업주 요율계산
// 사용처가 여러곳이라 별도 함수 생성
$.fn.getInsuranceRate = function(setEmployeeCount){
//### 고용보험 ###
//# 사업주 : (보수월액 * 0.65%) + (보수월액 * 고용안정, 직업능력 개발사업 요율)요율
//## 고용안정, 직업능력 개발사업 ##
//# 150인 미만 기업                               0.25%
//# 150인 이상(우선지원 대상기업)          0.45%
//# 150인 이상 ~ 1,000인 미만 기업       0.65%
//# 1,000인 이상 기업, 국가지방자치단체  0.85%
  var persentRate = 0;
  if(setEmployeeCount > 0 && setEmployeeCount < 150)
    persentRate = 0.0025;
//  else if(setEmployeeCount >= 150 && setEmployeeCount < 1000)  // 150인 이상(우선지원 대상기업) 0.45%
//    persentRate = 0.0045;
  else if(setEmployeeCount >= 150 && setEmployeeCount < 1000)
    persentRate = 0.0065;
  else if(setEmployeeCount >= 1000)
    persentRate = 0.0085;
  return persentRate;
}

//C.F. 공제항목.고용보험 계산 [사업주] //보수월액 * 0.65%
$.fn.getUnEmploymentInsuranceCeoAccount = function(paymentBasicAmount, setEmployeeCount) {
  if (typeof(setEmployeeCount) == "undefined" || setEmployeeCount <= 0){
    getUECIA = 0;
    alert("사원 수가 " + setEmployeeCount+ " 입니다.   사원관리 후 다시 시도해 주세요.   ");
    return parseInt(getUECIA);
  }  
  if (typeof(paymentBasicAmount) == "undefined" || paymentBasicAmount <= 0){
    getUECIA = 0;
    return parseInt(getUECIA);
  }
  // 2015-09-18 두루누리 사회보험 지원
  var setEmp4Duru = 0;
  if ($("#frmEmp4Duru").length == 1) setEmp4Duru = $("#frmEmp4Duru").val();

  var persentRate = 0;
  persentRate = $.fn.getInsuranceRate(setEmployeeCount);

  getUECIA = (paymentBasicAmount * 0.0065) + (paymentBasicAmount * persentRate);
  
  // 2015-09-18 두루누리 사회보험 지원 50% 감면
//  if (setEmp4Duru == 1) getUECIA = getUECIA * 0.50;
  if (setEmp4Duru == 1) getUECIA = getUECIA * 0.60;  // 2016-02-02 기존가입 근로자 40%
  else if (setEmp4Duru == 2) getUECIA = getUECIA * 0.40;  // 2016-02-02 신규가입 근로자 60%

//  console.log("고용보험//사업주: " + setEmp4Duru + " :: " + getUECIA);

  return parseInt(getUECIA);
}

//C.F. 공제항목.소득세 계산 //근로소득간이세액표 적용
$.fn.getIncomeTaxAccount = function(setPaymentMonth, setDependentFamilyCount){
  var getITA = new Array();
  if(setPaymentMonth <= 0) return getITA[0] = 0;

  // 세액표버전 구분
  var setTaxYYYYMM = $("#frmPmsvTurmYYYY").val() + "" + $("#frmPmsvTurmMM").val();

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntGetIncomeTaxAccountProcAjax.php",
    dataType : "json",
    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "setPaymentMonth": setPaymentMonth,
      "setDependentFamilyCount": setDependentFamilyCount,
      "setTaxYYYYMM": setTaxYYYYMM, // 2014-02-27 추가 적용 세액표버전 구분
      "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['rtnFlag'] == '1'){
//        alert('OK: ' + returnData['rtnValue']);
        $.fn.setDisIncomeTaxEtc(returnData['rtnValue']);
      }else{
        alert("오류메시지(MSG:" + returnData['rtnFlag'] + " :: " + returnData['rtnValue'] + ")");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.6" + error);
    }
  });
  return getITA;
}

// 2015-07-16 C.F. 공제항목.소득세 계산 //근로소득간이세액표 적용 세액요율 선택
$.fn.getIncomeTaxAccount201507 = function(setPaymentMonth, setDependentFamilyCount, setEmp4TxRt){
  var getITA = new Array();
  if(setPaymentMonth <= 0) return getITA[0] = 0;

  // 세액표버전 구분
  var setTaxYYYYMM = $("#frmPmsvTurmYYYY").val() + "" + $("#frmPmsvTurmMM").val();

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntGetIncomeTaxAccountProcAjax.php",
    dataType : "json",
    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "setPaymentMonth": setPaymentMonth,
      "setDependentFamilyCount": setDependentFamilyCount,
      "setTaxYYYYMM": setTaxYYYYMM, // 2014-02-27 추가 적용 세액표버전 구분
      "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['rtnFlag'] == '1'){
//        alert('OK: ' + returnData['rtnValue']);
        // 2015-07-16 갑근세.근로소득세 세액 요율 적용
//console.log("R: " + returnData['rtnValue']);
//console.log("R: " + returnData['rtnValue'] * setEmp4TxRt / 100);
        $.fn.setDisIncomeTaxEtc(returnData['rtnValue'] * setEmp4TxRt / 100);
      }else{
        alert("오류메시지(MSG:" + returnData['rtnFlag'] + " :: " + returnData['rtnValue'] + ")");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.7" + error);
    }
  });
  return getITA;
}

//C.F. 공제항목.소득세 계산(사업소득)##########################
$.fn.getCompanyIncomeTaxAccount = function(givesTotal){
//  alert(givesTotal);
  var getCITA = new Array();
  if(givesTotal <= 0) return getCITA[0] = 0;

  getCITA[0] = parseInt(givesTotal * 0.03);
  getCITA[1] = parseInt(givesTotal * 0.003);
  
  return getCITA;  
}


// 급여사원테이블 저장
$.fn.setPaymentTableSave = function() {
  if($('#table_dil_data ul').length < 1){ // || $('#table_dil_data ul.sell_bg').length < 1
    alert("급여를 저장할 사원이 없습니다.   ");
    return;
  }

  //[employee.index, giveAmount, deduAmount, realAmount]
  var arrPaymentTableData = new Array();
  var employeeIndex, thisIdx;
  $('#table_dil_data ul').each(function(key) {
    var arrSubPaymentTableData = new Array();
    employeeIndex = $(this).attr("id").replace("ulEmplIndxNo", "");
    arrSubPaymentTableData.push(employeeIndex, key); //2차배열
//    alert($(this).hasClass("sell_bg"));
    if($(this).hasClass("sell_bg") == true){
      thisIdx = employeeIndex;
    }

    arrPaymentTableData.push(arrSubPaymentTableData);  //1차배열
  });

//alert(thisIdx);
//  alert(arrPaymentTableData.length + " :: " + arrPaymentTableData[0] + " :: " + arrPaymentTableData[1]);

//alert($("#frmPaymentInputTable input").length);
//  var fields = $("#frmPaymentInputTable input").serializeArray();
  var fields = $("#frmPaymentInputTable input").serialize();
//  alert(fields);return;

if ($("#frmEmp4Duru").val() == 1) {
//  alert("#: " + $("#frmDedu004Ceo").val()); return;
}
//alert(setPmsvType);
  // POST 배열 전송 설정
  $.ajaxSettings.traditional = true;
  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntSaveProcAjax.php",
    dataType : "json",
    // 서버로 전송할 데이터
    data : {
      "setArrPaymentTableData": arrPaymentTableData.join("^"),//sort

      "setThisIdx": thisIdx,
      "setPmsvTurmYYYY": $("#frmPmsvTurmYYYY").val(),
      "setPmsvTurmMM": $("#frmPmsvTurmMM").val(),
      "setPmsvTurmCh": $("#frmPmsvTurmCh").val(),
      "setPmsvGvdS": $("#frmPmsvGvdS").val(),
      "setPmsvGvdE": $("#frmPmsvGvdE").val(),
      "setPmsvPayD": $("#frmPmsvPayD").val(),
      "setArrPaymentFormGroup": fields,
// 4대보험 사업주 납부 금액
      "setPmscNtPn": $("#frmDedu001").val(),        // 국민연금
      "setPmscHlIs": $("#frmDedu002").val(),         // 건강보험
      "setPmscLtIs": $("#frmDedu003").val(),         // 장기요양보험
      "setPmscUeIs": $("#frmDedu004Ceo").val(),  // 고용보험
      "setEmp4Duru": $("#frmEmp4Duru").val(),  // 2015-09-18 두루누리 사회보험 지원
      "setGivesTotal": $.fn.commaDel($("#disGivesTotal").text()),
      "setDedusTotal": $.fn.commaDel($("#disDedusTotal").text()),
      "setdisRealPayment": $.fn.commaDel($("#disRealPayment").text()),

      "setPmsvType": setPmsvType, //소득구분

      "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['result'] == '1'){
        alert('저장 되었습니다.   ');
        $.fn.paymentInit();
      }else{
        alert("오류 메시지(:MSG[" + returnData['result'] + "] :: " + returnData['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.8" + error);
    }
  });

  return;
}


// 일용직급여사원테이블 저장
$.fn.setPaymentTableSaveDayWorker = function() {
  if($('#table_dil_data ul').length < 1){ // || $('#table_dil_data ul.sell_bg').length < 1
    alert("급여를 저장할 사원이 없습니다.   ");
    return;
  }

  //[employee.index, giveAmount, deduAmount, realAmount]
  var arrPaymentTableData = new Array();
  var employeeIndex, thisIdx;
  $('#table_dil_data ul').each(function(key){
    var arrSubPaymentTableData = new Array();
    employeeIndex = $(this).attr("id").replace("ulEmplIndxNo", "");
    arrSubPaymentTableData.push(employeeIndex, key); //2차배열
//    alert($(this).hasClass("sell_bg"));
    if($(this).hasClass("sell_bg") == true){
      thisIdx = employeeIndex;
    }

    arrPaymentTableData.push(arrSubPaymentTableData);  //1차배열
  });

//alert(thisIdx);
//  alert(arrPaymentTableData.length + " :: " + arrPaymentTableData[0] + " :: " + arrPaymentTableData[1]);

//alert($("#frmPaymentInputTable input").length);
//  var fields = $("#frmPaymentInputTable input").serializeArray();
  var fields = $("#frmPaymentInputTable input").serialize();
  fields = fields.replace(/frmDwsv/g, "");
//  alert(fields);return;

//alert(setPmsvType);
  // POST 배열 전송 설정
  $.ajaxSettings.traditional = true;
  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntSaveDayWorkerProcAjax.php",
    dataType : "json",
    // 서버로 전송할 데이터
    data : {
      "setArrPaymentTableData": arrPaymentTableData.join("^"),//sort

      "setThisIdx": thisIdx,
      "setPsdwTurmYYYY": $("#frmPmsvTurmYYYY").val(),
      "setPsdwTurmMM": $("#frmPmsvTurmMM").val(),
      "setPsdwTurmCh": $("#frmPmsvTurmCh").val(),
      "setPsdwGvdS": $("#frmPmsvGvdS").val(),
      "setPsdwGvdE": $("#frmPmsvGvdE").val(),
      "setPsdwPayD": $("#frmPmsvPayD").val(),
      "setArrPaymentFormGroup": fields,
      "setGivesTotal": $.fn.commaDel($("#disGivesTotal").text()),
      "setDedusTotal": $.fn.commaDel($("#disDedusTotal").text()),
      "setdisRealPayment": $.fn.commaDel($("#disRealPayment").text()),

      "setPmscNtPn": $("#frmDedu001").val(),
      "setPmscHlIs": $("#frmDedu002").val(),
      "setPmscLtIs": $("#frmDedu003").val(),
      "setPmscUeIs": $("#frmDedu004").val(),
//      "setPmscUeIs": parseInt(Number($.fn.commaDel($("#frmDedu004").val())) / 2),
//      "setPmsvType": setPmsvType, //소득구분

      "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['result'] == '1'){
        alert('저장 되었습니다.   ');
        $.fn.paymentInit();
      }else{
        alert("오류 메시지(:MSG[" + returnData['result'] + "] :: " + returnData['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.9" + error);
    }
  });

  return;
}


//C.F. 급여테이블 사원 삭제(개별/전체)000000000
$.fn.setPaymSaveDelete = function(employeeIndex){
  if(employeeIndex != "all") thisIdx = employeeIndex.replace("ulEmplIndxNo", "");
  else thisIdx = employeeIndex;

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntDeleteProcAjax.php",
    dataType : "json",
    // 서버로 전송할 데이터
    data : {
      "setThisIdx": thisIdx,
      "setPmsvTurmYYYY": $("#frmPmsvTurmYYYY").val(),
      "setPmsvTurmMM": $("#frmPmsvTurmMM").val(),
      "setPmsvTurmCh": $("#frmPmsvTurmCh").val(),
      "setPmsvType": setPmsvType, //소득구분
      "setChkMd5": setChkMd5
    },
    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert('OK: ' + rtnArrValue['rtnValue']);
        $.fn.disPmsvSaveDeleteResult(rtnArrValue['rtnValue']);
      }else{
        alert("오류메시지(:MSG:" + rtnArrValue['rtnFlag'] + " :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.10" + error);
    }
  });
  return ;
}


//C.F. 급여테이블 일용직 사원 삭제(개별/전체)99999999
$.fn.setPaymSaveDayWorkerDelete = function(employeeIndex){
  if(employeeIndex != "all") thisIdx = employeeIndex.replace("ulEmplIndxNo", "");
  else thisIdx = employeeIndex;

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentMntDeleteDayWorkerProcAjax.php",
    dataType : "json",

    // 서버로 전송할 데이터
    data : {
      "setThisIdx": thisIdx,
      "setPmsvTurmYYYY": $("#frmPmsvTurmYYYY").val(),
      "setPmsvTurmMM": $("#frmPmsvTurmMM").val(),
      "setPmsvTurmCh": $("#frmPmsvTurmCh").val(),
      "setPmsvType": setPmsvType, //소득구분
      "setChkMd5": setChkMd5
    },
    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert('OK: ' + rtnArrValue['rtnValue']);
        $.fn.disPmsvSaveDeleteDayWorkerResult(rtnArrValue['rtnValue']);
      }else{
        alert("오류메시지(:MSG:" + rtnArrValue['rtnFlag'] + " :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.11" + error);
    }
  });
  return ;
}

// 급여 종합정보 계산 & 노출(이미지숫자) 
$.fn.setPaymentInfoTotal = function(){
//  alert($('#table_dil_data ul').length + " :: 계산");
  var setBoardRowTotalCount = 0, setBoardGiveTotal = 0, setBoardDeduTotal = 0, setRealPaymentTotal = 0;
  setFullCount = $(".clsTableRealAmount").length;
  for (var i = 0; i < setFullCount; i++){
//    alert($(".clsTableRealAmount").eq(i).text());
    if($.fn.commaDel($(".clsTableRealAmount").eq(i).text()) != 0){
      setBoardRowTotalCount++;
      setBoardGiveTotal += Number($.fn.commaDel($(".clsTableGiveAmount").eq(i).text()));
      setBoardDeduTotal += Number($.fn.commaDel($(".clsTableDeduAmount").eq(i).text()));
      setRealPaymentTotal += Number($.fn.commaDel($(".clsTableRealAmount").eq(i).text()));
    }
  }
//  alert(parseInt(setBoardRowTotalCount) + " :: " + setBoardGiveTotal + " :: " + setBoardDeduTotal + " :: " + setRealPaymentTotal);
  $(".section01 span").html($.fn.charNumToImageNumType2($.setComma(setBoardRowTotalCount)));
  $(".section02 span").html($.fn.charNumToImageNumType2($.setComma(setBoardGiveTotal)));
  $(".section03 span").html($.fn.charNumToImageNumType2($.setComma(setBoardDeduTotal)));
  $(".section04 span").html($.fn.charNumToImageNumType2($.setComma(setRealPaymentTotal)));
  return;
}

$.fn.charNumToImageNumType2 = function(strNumber){
  var imgNum = "", changeTmp = "", strNumber = strNumber + "";
  for(i=0; i < strNumber.length; i++){
    changeTmp = strNumber.substring(i, i+1);
    if (changeTmp == ",") imgNum += "<img src=\"/_commonImg/no_dot.png\" width=\"8\" height=\"20\">";
    else if (changeTmp == "-") imgNum += "<img src=\"/_commonImg/no_minus.png\" width=\"12\" height=\"20\">";
    else imgNum += "<img src=\"/_commonImg/no_0" + changeTmp + ".png\" width=\"12\" height=\"20\">";
  }
  return imgNum;
}


//C.F. Get PayslipLineS Select Payslip Info
$.fn.setPayslipLineSelectInfoProc = function(val){
//  alert(val);// ulEmplIndxNo
  if(val == ""){
    alert("선택된 사원이 없습니다.   ");
    return false;
  }
  //귀속년월.차수
  var setPmsvTurm = $("#frmPmsvTurmYYYY").val() + $("#frmPmsvTurmMM").val() + $("#frmPmsvTurmCh").val();
  var setPmsvIndx = val.replace("ulPaymSaveNo", "");
//  alert(setPmsvTurm + " :: " + setPmsvIndx); return;
  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentPayslipGetPaidInfoProcAjax.php",
    dataType : "json",
    target : "_blank",
    // 서버로 전송할 데이터
    data : {
      "setPmsvTurm": setPmsvTurm,
      "setPmsvIndx": setPmsvIndx,
      "setChkMd5": setChkMd5
    },


    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert('OK: ' + rtnArrValue['rtnValue']);
//      console.log(rtnArrValue['rtnValue']);
        $.fn.setPayslipLineSelected(rtnArrValue['rtnValue']);
      }else{
        alert("오류 메시지(:MSG[" + rtnArrValue['rtnFlag'] + "] :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.12" + error);
    }
  });
  return;
}

// 급여이체 양식 저장
$.fn.PaymentTransferSaveProc = function(usedId){
  var rtnVal = "";
  var setUsedId = usedId;
  var setPmtsName = $("#frmPmtsName").val();
  var setGPTFields = $(".GPT").serialize();
  var setGPCFields = $(".GPC").serialize();

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentTransferSaveProc.php",
    dataType : "json",
    async : false,
    // 서버로 전송할 데이터
    data : {
      "setUsedId": setUsedId,
      "setPmtsName": setPmtsName,
      "setGPTFields": setGPTFields,
      "setGPCFields": setGPCFields,
      "setChkMd5": setChkMd5
    },
    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert("OK? " + rtnArrValue['rtnValue']);
//        return rtnArrValue['rtnValue'];
        rtnVal = rtnArrValue['rtnValue'];
      }else{
        alert("오류 메시지(:MSG[" + rtnArrValue['rtnFlag'] + "] :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.13" + error);
    }
  });
  return { 'rtnVal': rtnVal };
}

// 급여이체 양식 삭제
$.fn.setPmtsItemDeleteProc = function(usedId){
  var rtnVal = "";
  var setUsedId = usedId;
  
  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentTransferDeleteProc.php",
    dataType : "json",
    async : true,
    // 서버로 전송할 데이터
    data : {
      "setUsedId": setUsedId,
      "setChkMd5": setChkMd5
    },
    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
        alert("급여 이체양식이 삭제 되었습니다.   ");
        $.fn.disPmtsItemSelectBoxReload("selPmtsNameSaved");
        $.fn.disPmtsItemSelectBoxReload("selPaymTranForm");
      }else{
        alert("오류 메시지(:MSG[" + rtnArrValue['rtnFlag'] + "] :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.14" + error);
    }
  });
  return ;
}

// 급여이체 양식 선택상자 생성(리로드)
$.fn.disPmtsItemSelectBoxReload = function(targetId){
  objSelectID = "#" + targetId;
  optGroupLabel = "급여이체 양식";
  colCode = "PMTSINDX";
  colName = "PMTSNAME";

  var preSelectVal = $(objSelectID).val();
  $(objSelectID).empty().data('options');
  $(objSelectID).append("<option>Loading...</option>");


  var disPmtsItemJson = "/pzPayment/php/inPaymentTransferSelectBoxProc.php";

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentTransferSelectBoxProc.php",
    dataType : "json",
    async : false,
    // 서버로 전송할 데이터
    data : {
        "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['result'] == 'success'){
        $(objSelectID).empty().data('options');
//        var optgroup = $('<optgroup>');
//        optgroup.attr("label", "급여이체 양식 선택");

        for (var i = 0; i < returnData['arrData'][colCode].length; i++){          
            var option = $("<option></option>");
            option.val(returnData['arrData'][colCode][i]);
            option.text(returnData['arrData'][colName][i]);
            $(objSelectID).append(option);
//            optgroup.append(option);
        }
//        $(objSelectID).append(optgroup);
        $(objSelectID).val(preSelectVal).attr("selected", "selected");
        $(objSelectID).msDropDown();
      }else{
        alert('읽기실패(MSG:' + returnData['result'] + ')');
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해 주세요.15" + error);
    }
  });

  return;
}

// 선택 된 급여이체 양식 정보(아이템)를 구함
$.fn.getPmtsItemsProc = function(setPmtsId){
  var rtnVal = "";
  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentTransferGetPmtsItemProc.php",
    dataType : "json",
    async : false,
    // 서버로 전송할 데이터
    data : {
      "setPmtsIndx": setPmtsId,
      "setChkMd5": setChkMd5
    },
    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
        rtnVal = rtnArrValue['rtnValue'];
      }else{
        alert("오류 메시지(:MSG[" + rtnArrValue['rtnFlag'] + "] :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.16" + error);
    }
  });
//  alert(rtnVal);
  return { 'rtnV': rtnVal };
};

$.fn.getPaymentTransferData = function(){
  var rtnVal = "";
  var setPmsvTurmYYYY = $("#frmPmsvTurmYYYY option:selected").val();
  var setPmsvTurmMM = $("#frmPmsvTurmMM option:selected").val();
  var setPmsvTurmCh = $("#frmPmsvTurmCh option:selected").val();
  var setPaymTranForm = $("#selPaymTranForm option:selected").val();
  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentTransferGetListProc.php",
    dataType : "json",
    async : false,
    // 서버로 전송할 데이터
    data : {
      "setPmsvTurmYYYY": setPmsvTurmYYYY,
      "setPmsvTurmMM": setPmsvTurmMM,
      "setPmsvTurmCh": setPmsvTurmCh,
      "setPaymTranForm": setPaymTranForm,
      "setChkMd5": setChkMd5
    },
    success:function(rtnArrValue){
      if (rtnArrValue['rtnFlag'] == '1'){
//        alert(rtnArrValue['rtnValue']);
        rtnVal = rtnArrValue['rtnValue'];
      }else{
        alert("오류 메시지(:MSG[" + rtnArrValue['rtnFlag'] + "] :: " + rtnArrValue['rtnValue'] + ":)");
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해주세요.17" + error);
    }
  });
  return { 'rtnVal': rtnVal };
};

// 급여대장::삭제::All DATA 삭제
$.fn.paymentRegisterListDel = function(setPmttTurm){
  if ($.isNumeric(setPmttTurm) === false){
    alert("유효하지 않은 데이터 입니다.   "); return;
  }

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentRegisterListDelProc.php",
    dataType : "json",
    async : false,
    // 서버로 전송할 데이터
    data : {
        "setPmttTurm": setPmttTurm,
        "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['rtnFlag'] == 1){
        alert('삭제 되었습니다.   ');
        window.location.reload();return;
      }else{
        alert('삭제실패(MSG:' + returnData['rtnValue'] + ')');
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해 주세요.18" + error);
    }
  });
  return;
};


// 2016-05-12 귀속연월 별 급여지급정보 저장
$.fn.setPayGiveInfoIns = function() {
  var setPmsvTurmYYYY = $("#frmPmsvTurmYYYY option:selected").val();
  var setPmsvTurmMM = $("#frmPmsvTurmMM option:selected").val();
  var setPmsvTurmCh = $("#frmPmsvTurmCh option:selected").val();
  var setPmsvTurm = setPmsvTurmYYYY + "" + setPmsvTurmMM + "" + setPmsvTurmCh;
  if ($.isNumeric(setPmsvTurm) === false || setPmsvTurm.length != 8){
    alert("귀속연월.차수가 유효하지 않습니다.   "); return;
  }

  var setPmsvGvdS = $("#frmPmsvGvdS").val();
  var setPmsvGvdE = $("#frmPmsvGvdE").val();
  var setPmsvPayD = $("#frmPmsvPayD").val();
  // 함수 호출전 유효성 검사 완료 됨.

  $.ajax({
    type : "POST", 
    url : "/pzPayment/php/inPaymentPayInfoInsProc.php",
    dataType : "json",
    async : false,
    // 서버로 전송할 데이터
    data : {
        "setPmsvTurm": setPmsvTurm,
        "setPmsvGvdS": setPmsvGvdS,
        "setPmsvGvdE": setPmsvGvdE,
        "setPmsvPayD": setPmsvPayD,
        "setChkMd5": setChkMd5
    },
    success:function(returnData){
      if (returnData['result'] == 1){
        alert('정산기간 및 급여지급일이 수정되었습니다.   ');
      }else{
        alert('저장실패(MSG:' + returnData['rtnValue'] + ')');
      }
    },
    error:function(request, error){
      alert("통신오류가 발생하였습니다. 재시도 해 주세요.19" + error);
    }
  });
  return;
};


// 레이어.공통.생성
$.fn.layerProcCreate = function(val){  
  var curTimeStamp = $.now();

  var setIfrmSrc, setPositionAT, setWidth, setHeight;
  // default
  setPositionAT = "center middle";
  setWidth = 681;
  setHeight = 524;
  setIfrmSrc = "/pzPayment/ifrm/ifrmEmployeeSelect.php?setPmsvType=" + val;
  if (val == "psel0" || val == "psel1") setIfrmSrc += "&selEmplStat=1";  // 급여입력.일반소득이면

  var urlType = ""; // PDF  
  if(val == "paymentRegisterPdf") {
    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inPaymentRegisterListProcPdf.php?frmPmttYear=" + $("#frmPmttYear").val()+"&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
  }
  else if(val == "paymentRegisterInListPdf") {  // 목록 페이지에서 상세 급여대장 인쇄
    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inPaymentRegisterDetailProcPdf.php";
    setIfrmSrc += "?setPmttTurm=" + $("#frmPmttTurm").val();
    setIfrmSrc += "&setPmsvType=emCo";
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
  }
  else if(val == "paymentRegisterDetailPdf") {  // 급여대장
    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inPaymentRegisterDetailProcPdf.php";
    setIfrmSrc += "?setPmttTurm=" + $("#noDisPmttTurm").val();
    setIfrmSrc += "&setPmsvType="+$("#frmPmsvType option:selected").val();
    setIfrmSrc += "&setDprtCode="+$("#frmDprtCode option:selected").val();
    setIfrmSrc +="&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;

  }
  else if(val == "paymentRegisterDetail4InsuPdf") {  // 급여대장 4대보험(근로자/사업자)
    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inPaymentRegisterDetail4InsuProcPdf.php";
    setIfrmSrc += "?setPmttTurm=" + $("#noDisPmttTurm").val();
    setIfrmSrc += "&setPmsvType="+$("#frmPmsvType option:selected").val();
    setIfrmSrc += "&setDprtCode="+$("#frmDprtCode option:selected").val();
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
  }
  else if(val == "printPayslipInfoPdf") {  // 급여명세서 출력
    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;
    if($("#frmSelectedId").val() == "") {
      alert("급여정보가 없습니다.   "); return;
    }
    setIfrmSrc = "/pzPayment/php/inPaymentPayslipProcPdf.php";
    setIfrmSrc += "?setPmsvTurmYYYY=" + $("#frmPmsvTurmYYYY").val();
    setIfrmSrc += "&setPmsvTurmMM=" + $("#frmPmsvTurmMM").val();
    setIfrmSrc += "&setPmsvTurmCh=" + $("#frmPmsvTurmCh").val();
    setIfrmSrc += "&setSelectedId=" + $("#frmSelectedId").val();
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
    setIfrmSrc += "&setIsUsedLogoImg=" + $("#frmIsUsedLogoImg").val();
    setIfrmSrc += "&setIsUsedStampImg=" + $("#frmIsUsedStampImg").val();
  }
  else if(val == "printPayslipInfoPdfMT") {  // 급여명세서 출력

      // 사원목록 체크 유무
      var arrEmployeeList = new Array; var selId = "";

      //alert($("#table_dil_data input:checkbox:checked").length);
      $("#table_dil_data input:checkbox:checked").each(function() {
        if($(this).is(":checked") === true){
//          alert("CK: " + $(this).attr("id"));
          arrEmployeeList.push($(this).attr("id").replace("grpPayslipInfoId", ""));
        }
      });

      if($("#table_dil_data ul.sell_bg").length > 0) {
        selId = $("#table_dil_data ul.sell_bg").attr("id");
      }
      if(selId != "") arrEmployeeList.push($("#table_dil_data ul.sell_bg").attr("id").replace("ulPaymSaveNo", ""));

      if(arrEmployeeList == ""){
        alert("사원목록에서 적용할 사원을 체크해 주세요.   ");
        return false;
      }

//    arrEmployeeList += "END";
//    arrEmployeeList = arrEmployeeList.replace("^END","");
//    alert(arrEmployeeList);
//    return;

    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;

//    console.log(val);
//    alert("pos: printPayslipInfoPdfMT"); return;
    setIfrmSrc = "/pzPayment/php/inPaymentPayslipProcPdfMT.php";
    setIfrmSrc += "?setPmsvTurmYYYY=" + $("#frmPmsvTurmYYYY").val();
    setIfrmSrc += "&setPmsvTurmMM=" + $("#frmPmsvTurmMM").val();
    setIfrmSrc += "&setPmsvTurmCh=" + $("#frmPmsvTurmCh").val();
    setIfrmSrc += "&setSelectedId=" + $("#frmSelectedId").val();
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
    setIfrmSrc += "&setIsUsedLogoImg=" + $("#frmIsUsedLogoImg").val();
    setIfrmSrc += "&setIsUsedStampImg=" + $("#frmIsUsedStampImg").val();
    setIfrmSrc += "&arrEmployeeList=" + arrEmployeeList;
  }
  else if(val == "paymentTransferPdf") {  // 급여이체 신청 출력
    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inPaymentTransferProcPdf.php";
    setIfrmSrc += "?setPmsvTurmYYYY=" + $("#frmPmsvTurmYYYY").val();
    setIfrmSrc += "&setPmsvTurmMM=" + $("#frmPmsvTurmMM").val();
    setIfrmSrc += "&setPmsvTurmCh=" + $("#frmPmsvTurmCh").val();
    setIfrmSrc += "&setPaymTranForm=" + $("#selPaymTranForm option:selected").val();
    setIfrmSrc += "&setPaymTranTitle=" + encodeURI($("#selPaymTranForm option:selected").text());
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;

  }
  else if(val == "paymentPayItemPdf") {  // 항목별 대장 출력
    urlType = "PDF";
    setWidth = 1200;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inPaymentPayItemProcPdf.php";
    setIfrmSrc += "?setPmitYyMmS=" + $("#frmPmitYyMmS").val();
    setIfrmSrc += "&setPmitYyMmE=" + $("#frmPmitYyMmE").val();
    setIfrmSrc += "&setPmitCode=" + $("#selPmitCode option:selected").val();
    setIfrmSrc += "&setPmitText=" + encodeURI($("#selPmitCode option:selected").text());
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
//    alert(setIfrmSrc); return;
  }
  else if(val == "paymentPayListPdf") {  // 사원별 급여내역 출력
    urlType = "PDF";
    setWidth = 1160;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inPaymentPayListProcPdf.php";
    setIfrmSrc += "?setSearchEmplName=" + encodeURI($("#frmSearchEmplName").val());
    setIfrmSrc += "&setEmplIndx=" + $("#frmEmplIndx").val();
    setIfrmSrc += "&setEmplCode=" + $("#frmEmplCode").val();
    setIfrmSrc += "&setPmitYyMmS=" + $("#frmPmitYyMmS").val();
    setIfrmSrc += "&setPmitYyMmE=" + $("#frmPmitYyMmE").val();
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
//    alert(setIfrmSrc); return;
  }
  else if(val == "4InsureListPdf") {  // 4대보험 공제내역 출력
    urlType = "PDF";
    setWidth = 1160;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/in4InsureListProcPdf.php";
    setIfrmSrc += "?setPmsvTurmYYYY=" + $("#frmPmsvTurmYYYY").val();
    setIfrmSrc += "&setPmsvTurmMM=" + $("#frmPmsvTurmMM").val();
    setIfrmSrc += "&setPmsvTurmCh=" + $("#frmPmsvTurmCh").val();
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
//    alert(setIfrmSrc); return;
  }
  else if(val == "dayWorkePayslipSendPdf" || val == "dayWorkePayslipSavePdf") {  // 일용근로소득 지급명세서 출력

    // 2014-10-08 목록에서 전체선택 시 빈 레코드의 선택 박스도 인식되서 제거함
    var GEI = "";
    $(".grpCheck input:checkbox:checked").each(function(){
      if($(this).attr("id") != "grpEmplIndx") GEI += $(this).attr("id").replace("grpEmplIndx", "") + "|";
    });

    if($('.grpCheck ul.sell_bg').length > 0){
      if($(".grpCheck ul.sell_bg").attr("id") != "ulEmplIndx") GEI += $(".grpCheck ul.sell_bg").attr("id").replace("ulEmplIndx", "") + "|";
    }    
//    alert("체크: " + GEI); return;

    urlType = "PDF";
    setWidth = 970;
    setHeight = 674;
    setIfrmSrc = "/pzPayment/php/inDayWorkerPayslipSendProcPdf.php";
    if(val == "dayWorkePayslipSavePdf") setIfrmSrc = "/pzPayment/php/inDayWorkerPayslipSaveProcPdf.php";
    setIfrmSrc += "?setGiveYYYY=" + $("#selGiveYYYY").val();
    setIfrmSrc += "&setGiveQT=" + $("#selGiveQT").val();
    setIfrmSrc += "&setSendDay=" + $("#frmSendDay").val();
    setIfrmSrc += "&setType=" + $("#frmType").val();
    setIfrmSrc += "&setGEI=" + GEI;
    setIfrmSrc += "&setChkMd5=" + setChkMd5;
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;

  }
  else if(val == "signBoxsInit"){
    setWidth = 650;
    setHeight = 223;
    setIfrmSrc = "/pzPayment/ifrm/ifrmSignBoxsInit.php?setSnBxForm=F004";  // 급여대장
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
  }
  else if(val == "signBoxsPaymTran"){
    setWidth = 650;
    setHeight = 223;
    setIfrmSrc = "/pzPayment/ifrm/ifrmSignBoxsInit.php?setSnBxForm=F006";  // 급여이체 양식
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
  }
  else if(val == "signBoxsPaymItem"){
    setWidth = 650;
    setHeight = 223;
    setIfrmSrc = "/pzPayment/ifrm/ifrmSignBoxsInit.php?setSnBxForm=F007";  // 항목별 대장
    setIfrmSrc += "&curTimeStamp=" + curTimeStamp;
  }
  else{ // 일반

    // SMS 발송 :: 급여명세서
    if(val == "SMSPayslip") {      
      var selId = $('#frmSelectedId').val();

      setWidth = 553;
      setHeight = 574;
//      setIfrmSrc = "/pzPayment/ifrm/ifrmSMSPayslip.php";  // SMS 급여명세서
      setIfrmSrc = "/pzPayment/ifrm/ifrmSMSPayslipNew.php";  // SMS 급여명세서
      setIfrmSrc += "?setPmsvIndx=" + selId;
      setIfrmSrc += "&setChkMd5=" + setChkMd5;
    }
    else if(val == "EmailPayslip") {  // Email 급여명세서
      var selId = $('#frmSelectedId').val();
      setWidth = 467;
      setHeight = 521;
      setIfrmSrc = "/pzPayment/ifrm/ifrmEmailPayslip.php";
      setIfrmSrc += "?setPmsvIndx=" + selId;
      setIfrmSrc += "&setChkMd5=" + setChkMd5;
    }
    else if(val == "EmailAllPayslip") {  // 다중 Email 급여명세서 발송
      var selId = $('#frmSelectedId').val();
      setWidth = 467;
      setHeight = 574;
      setIfrmSrc = "/pzPayment/ifrm/ifrmEmailPayslipAll.php";
      setIfrmSrc += "?setPmsvIndx=" + selId;
      setIfrmSrc += "&setChkMd5=" + setChkMd5;
    }
    else if (val == "tipPaymentMnt"){  // 급여입력/관리 TIP 레이어
      setWidth = 550;
      setHeight = 500;
      setIfrmSrc = "/pzPayment/ifrm/ifrmTipPaymentMnt.php";
    }
    else if (val == "tipPayDayWorkerMnt"){  // 급여입력/관리(일용직) TIP 레이어
      setWidth = 550;
      setHeight = 500;
      setIfrmSrc = "/pzPayment/ifrm/ifrmTipPayDayWorkerMnt.php";
    }
    else if (val == "tipPaymentTransfer"){  // 이체양식 항목설정 TIP 레이어
      setWidth = 550;
      setHeight = 500;
      setIfrmSrc = "/pzPayment/ifrm/ifrmTipPaymentTransfer.php";
    }    
    else if (val == "payListEmployee"){  // 2015-08-11 사원별 급여내역
      setWidth = 638;
      setHeight = 524;
      setIfrmSrc = "/pzPayment/ifrm/ifrmEmployeeSelectInPayList.php";
      setIfrmSrc += "?setSearchEmplName=" + $("#frmSearchEmplName").val();
    }
    else {
      //psel(setPmsvType) 신규사원 디폴트  
      var frmPmsvTurm = '', frmPmsvTurmNType = '';
      frmPmsvTurm = $("#frmPmsvTurmYYYY").val() + $("#frmPmsvTurmMM").val() + $("#frmPmsvTurmCh").val();
     
      frmPmsvTurmNType = $("#frmPmsvTurmYYYY").val() + $("#frmPmsvTurmMM").val() + $("#frmPmsvTurmCh").val() + setPmsvType;
    }
  //alert(frmPmsvTurmNType.length);

    if (val == "dayWorkerAdd"){  // 일용직 근무자 추가
      if(frmPmsvTurm.length !== 8) {
        alert("귀속년수, 차수를 확인해 주세요.   "); return;
      }
      setIfrmSrc = "/pzPayment/ifrm/ifrmDayWorkerSelect.php";
    }else if (val == "prePaymentLoadWorker"){
      if(frmPmsvTurm.length !== 8) {
        alert("귀속년수, 차수를 확인해 주세요.   "); return;
      }
  //    alert(setPmsvType);
      setWidth = 217;
      setHeight = 137;
      setIfrmSrc = "/pzPayment/ifrm/ifrmPrePaymentDayWorkerData.php";
    }
    else if (val == "dedSItem"){
      if(frmPmsvTurm.length !== 8) {
        alert("귀속년수, 차수, 소득구분을 확인해 주세요.   "); return;
      }
      setWidth = 400;
      setHeight = 302;
      setIfrmSrc = "/pzPayment/ifrm/ifrmDedSItemChange.php?setPmsvTurm=" + frmPmsvTurm;
    }
    else if (val == "givSItem"){
      if(frmPmsvTurm.length !== 8) {
        alert("귀속년수, 차수, 소득구분을 확인해 주세요.   "); return;
      }
      setWidth = 396;
      setHeight = 428;
      setIfrmSrc = "/pzPayment/ifrm/ifrmGivSItemChange.php?setPmsvTurm=" + frmPmsvTurm;
    }
    else if (val == "dedSItemDev"){  // Dev
      if(frmPmsvTurm.length !== 8) {
        alert("귀속년수, 차수, 소득구분을 확인해 주세요.   "); return;
      }
      setWidth = 400;
      setHeight = 302;
      setIfrmSrc = "/pzPayment/ifrm/ifrmDedSItemChangeDev.php?setPmsvTurm=" + frmPmsvTurm;
    }
    else if (val == "givSItemDev"){  // Dev
      if(frmPmsvTurm.length !== 8) {
        alert("귀속년수, 차수, 소득구분을 확인해 주세요.   "); return;
      }
      setWidth = 396;
      setHeight = 428;
      setIfrmSrc = "/pzPayment/ifrm/ifrmGivSItemChangeDev.php?setPmsvTurm=" + frmPmsvTurm;
    }
    else if (val == "prePaymentLoad0" || val == "prePaymentLoad1"){
      if(frmPmsvTurmNType.length !== 9) {
        alert("귀속년수, 차수, 소득구분을 확인해 주세요.   "); return;
      }
  //    alert(setPmsvType);
      setWidth = 217;
      setHeight = 137;
      setIfrmSrc = "/pzPayment/ifrm/ifrmPrePaymentData.php?setPmsvType=" + setPmsvType;
      setIfrmSrc += "&frmPmsvTurm=" + frmPmsvTurm;
    }
  }
//  for (i = 0; i < 1000; i++){}
  $( "#layerProc" ).dialog({
    modal: true,
    draggable: false,
    resizable: false,
    disTitle: false,
    open:function() {
      // to do
      $("#iFrmBox").css("width", setWidth);
      $("#iFrmBox").css("height", setHeight);
      $("#iFrmBox").attr("src", setIfrmSrc);
      // PDF 닫기 버튼
      if(urlType == "PDF"){      
        $("#layerProc").before("<div id=\"closePDF\" style=\"text-align: right;background:url(/_commonImg/header_bg.gif) repeat;\";\"><img name=\"btnInLayerProcClose\" id=\"btnInLayerProcClose\" src=\"/_commonImg/pop_close.gif\" onclick=\"$.fn.layerHelperDelete('layerProc');\" style=\"cursor:pointer;\"></div>");
      }
    },
    close: function(event, ui) {
      $( "#iFrmBox" ).attr("src", "/_commonHTML/ifrm/ifrmLoading.html");
      // PDF 닫기 버튼
      $("#closePDF").remove();
    },
    width: setWidth+6,
    height: setHeight+12,
    closeOnEscape: true,
    closeText: "hide",
    position: {
      at: setPositionAT
    },
//    resizable: false,
    show: "fast"
  });
  return ;
};

$.fn.layerProcDelete = function (){
  var isOpen = $( "#layerProc" ).dialog( "isOpen" );
  var blOpenLayerSrc = $("#iFrmBox").attr("src");

  $( "#iFrmBox" ).attr("src", "/_commonHTML/ifrm/ifrmLoading.html");
  if(isOpen == true){
    $( "#iFrmBox" ).attr("src", "/_commonHTML/ifrm/ifrmLoading.html");
//   $( "#layerProc" ).dialog("close");
//   $( "#layerProc" ).dialog( "destroy" );
  }
  if(blOpenLayerSrc == "/pzDiligence/ifrm/ifrmProjectMnt.php"){
    $.fn.disProjectSelectBoxReload();
  }
  $.fn.layerHelperDelete("layerProc");
  return ;
}

// 헬퍼 레이어 소멸
$.fn.layerHelperDelete = function (pId){
  var objId = '#'+pId;
  var isOpen = $( objId ).dialog( "isOpen" );
  if(isOpen == true){
    $( "#iFrmBox" ).attr("src", "/_commonHTML/ifrm/ifrmLoading.html");
    $("#iFrmBox").css("width", 0);
    $("#iFrmBox").css("height", 0);
  }
  $( objId ).dialog("close");
//  $( objId ).dialog( "destroy" ).remove();

  return ;
}




// 4대 보험 설정
$.fn.getArrEmp4Insu = function(compInsu, disEmp4Insu) {
    var rtnEmp4Insu = false;
    // 2016-02-02 두루누리 50% -> 40%, 60% 해택 분리
    if(disEmp4Insu >= 16) {  // 신규가입 근로자 60% 
      if ( compInsu == 4 ) rtnEmp4Insu = true;
      disEmp4Insu = disEmp4Insu - 16;
    }
    if(disEmp4Insu >= 8) {  // 기존가입 근로자 40%
      if ( compInsu == 3 ) rtnEmp4Insu = true;
      disEmp4Insu = disEmp4Insu - 8;
    }
    if(disEmp4Insu >= 4) {
      if ( compInsu == 2 ) rtnEmp4Insu = true;
      disEmp4Insu = disEmp4Insu - 4;
    }
    if(disEmp4Insu >= 2) {
      if ( compInsu == 1 ) rtnEmp4Insu = true;
      disEmp4Insu = disEmp4Insu - 2;
    }
    if(disEmp4Insu >= 1) {
      if ( compInsu == 0 ) rtnEmp4Insu = true;
      disEmp4Insu = disEmp4Insu - 1;
    }
//    alert(compInsu + " :: " + disEmp4Insu + " :: " + rtnEmp4Insu);
    return rtnEmp4Insu;
}
