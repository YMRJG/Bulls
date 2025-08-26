/*
 * 함수 처리....................... 
 * 
 */

/** ##################################################################
 * 거래처
 * ################################################################### 
 */
// 거래처 저장
function fn_customer_save(isContinue){
	var callFunc = "";
	if(isContinue==true)
		callFunc = successCustomerSaveNew;
	else
		callFunc = successCustomerSave;

	var option = {
			success : callFunc,
			error : callFunc,
			type : "post",
			enctype: 'multipart/form-data',
			encoding : 'multipart/form-data',
			dataType:"xml"
	};
	var custKind=$("input[name=custKind]:checked").val();
	var bizNo = $("input[name=bizNo]").val();
	if(custKind=="CK_3"){
		$("input[name=bizNo]").removeAttr("require");
	}else{
		$("input[name=bizNo]").attr("require",'');
	}
	
	var saleRate = replaceNumber($("#saleRate").val());
	if(saleRate>100){
		alert("판매할인율은 100%를 초과할 수 없습니다.\n할인율을 변경하세요.");
		$("#saleRate").focus();
		return;
	}
	
	var bChk = $.validate($("#frmcust"));
	if(bChk==true){
	   if(confirm("입력하신 정보로 저장/수정 하시겠습니까?")) {
			if(custKind=="CK_3"){
				if(bizNo==''){
					$("input[name=bizNo]").val(custKind);
				}
			}
			var memo=$('#memo').val();
			memo=replaceHtml(memo);
			$('#memo').val(memo);
		   $("#frmcust").ajaxSubmit(option); 
	   }
	}
}

//거래처완료 콜백
function successCustomerSave(data)  {
	var status=$(data).find("status").text();
	var msg=$(data).find("msg").text();
	if(status == "success"){
		alert("정상적으로 저장이 완료 되었습니다.");
		//location.reload();
		
		if(typeof reloadCustomer =="function" ){ // 기본 정의된 함수가 있으면 우선실행
			reloadCustomer();
		}else{
//			closeLayerPopup($(".mw_layer"));
			closeLayerPopup($("#custmoer_save_div").parent().parent());
			
		}
	}else{
		alert(msg);
	}
}

//거래처완료 콜백
function successCustomerSaveNew(data)  {
	var status=$(data).find("status").text();
	var msg=$(data).find("msg").text();
	if(status == "success"){
		alert("정상적으로 저장이 완료 되었습니다.");
		closeLayerPopup($(".mw_layer"));
		openLayerPopup("/erpweb/customer/customerSave.apro",'');
	}else{
		alert(msg);
	}
}

// 업체구분 코드 추가
function customerGroupAdd(){
	openLayerPopup("/erpweb/customer/customerGroupAdd.apro",'');
}

/* ######################## 계정관련 */ 

//계정 -- 체크
function fn_gaejung(id, callback, gaejungJson){
	new AutoComplete(gaejungJson, id, "gaejungNm", callback, {"viewType":1});
}

//계정선택 -- 체크
function selectedGaejungNm(obj, data){
	var gcSeq = data.gcSeq;

	obj.prevUntil("input").prev().val(gcSeq);
}

/* ######################### 기본정보 */
// 통장/매입/매출카드 selectbox 새로고침
function fn_reloadRegistSelectBox(selectNm, type, data){
	var objSelect = null;
	if(typeof transReg != "undefined")
		objSelect = transReg.objFormRegist.find("select[name="+selectNm+"]");	
	else 
		objSelect = trans.objFormRegist.find("select[name="+selectNm+"]");
	
	var selectedValue = objSelect.find("option:selected").val(); // 선택된값유지
	objSelect.find("option:gt(0)").remove();
	
	if(type=="BANK"){
		for(var i=0; i<data.account.length; i++){
			objSelect.append('<option value="' + data.account[i].SEQ + '">' + data.account[i].BANK_INFO + '</option>');
		}
	}else if(type=="PLUS"){
		for(var i=0; i<data.card.length; i++){
			objSelect.append('<option value="' + data.card[i].SEQ + '">' + data.card[i].NAME + '</option>');
		}
	}else if(type=="MINUS"){
		for(var i=0; i<data.card.length; i++){
			objSelect.append('<option value="' + data.card[i].SEQ + '">' + data.card[i].NAME + '(' + data.card[i].CARD_NO + ')' + '</option>');
		}
	}
	objSelect.val(selectedValue);
}

//사업용계좌 입력/수정
function fn_Business_Account_Up_save(){
 params = $(document.frmBusinessAccountSave).serialize();
 if(confirm("입력하신 정보로 저장하시겠습니까?"))	 {
	$.post("/erpweb/info/insertBusinessAccountUpSave.apro", params, function(data){		
		if(data.status == "success"){
			if(typeof(callRefreshFunc)=="function"){ // 기본 정의된 함수가 있으면 우선실행
				callRefreshFunc(data);
			}else{
				fn_reloadRegistSelectBox("bank", "BANK", data);
			}
			closeLayerPopup($("form[name=frmBusinessAccountSave]"));
		}else{
			alert(data.msg);
		}
	 },"json");
 }
}

//매입카드 입력/수정
function fn_Purchase_Card_Up_save(){
	
   params = $(document.frmPurchaseCardSave).serialize();
	
   if(confirm("입력하신 정보로 저장하시겠습니까?"))	 {
	$.post("/erpweb/info/insertPurchaseCardUpSave.apro", params, function(data){
		if(data.status == "success"){
			var checkYn = data.check;  
			if(checkYn=="N")
				fn_reloadRegistSelectBox("cardM", "MINUS", data);
			else
				fn_reloadRegistSelectBox("checkCardM", "MINUS", data);
			
			closeLayerPopup($("form[name=frmPurchaseCardSave]"));
		}else{
			alert(data.msg);
		}
	 },"json");
   }
}


// ## 프로젝트 처리
function fn_project_save(isContinue){
	var callFunc = "";
	if(isContinue==true)
		callFunc = successProjectSaveNew;
	else
		callFunc = successProjectSave;

	var bChk = $.validate($("#frmpj"));
	if(bChk==true){
	   if(confirm("입력하신 정보로 저장/수정 하시겠습니까?")) {
			var memo=$('#memo').val();
			memo=replaceHtml(memo);
			$('#memo').val(memo);
			var params = $("#frmpj").serialize();
			$.post("/erpweb/project/insertProject.apro", params, callFunc, "json");
	   }
	}
}

//프로젝트완료 콜백
function successProjectSave(data)  {
	var status=data.status;
	var msg=data.msg; 
	if(status == "success"){
		alert("정상적으로 저장이 완료 되었습니다.");
		
		if(typeof reloadProject =="function" ){ // 기본 정의된 함수가 있으면 우선실행
			reloadProject();
		}else{
			closeLayerPopup($(".mw_layer"));
		}
	}else{
		alert(msg);
	}
}

//프로젝트완료 콜백
function successProjectSaveNew(data)  {
	var status=data.status;
	var msg=data.msg; 
	if(status == "success"){
		alert("정상적으로 저장이 완료 되었습니다.");
		closeLayerPopup($(".mw_layer"));
		openLayerPopup("/erpweb/project/projectSave.apro",'');
	}else{
		alert(msg);
	}
}

function productGroupAdd(kind){
	openLayerPopup("/erpweb/product/productGroupAddPop.apro",'kind='+kind);
}
