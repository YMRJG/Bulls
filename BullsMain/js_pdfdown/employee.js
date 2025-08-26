// #################################### 직원등록
// 구분선택시 
function fn_employeeKind(val){
	if(val == "EK_IL"){
		$("#ek_il").show();
		$("#ek_etc").hide();
		$("input[name=salary11]").val("0");
	}else{
		$("#ek_il").hide();
		$("#ek_etc").show();
	}
}

// 4대보험 여부 전체적용 선택시
function fn_employee_insure4($obj){
	if($obj.attr("checked")){
		$obj.parent().find("input[type=checkbox]").attr("checked","checked");
	}else{
		$obj.parent().find("input[type=checkbox]").removeAttr("checked");
	}
}

// 부양가족 추가시
function fn_employee_add_family(){
	var src = $("#src_familyTr");
	var desc = $("#desc_familyTr");

	desc.append(src.html());
	fn_employee_insure4($(this));
}

// 부양가족 삭제시
function fn_employee_del_family(){
	var delSeq = $("#delFamilySeq");
	var delSeqVal = delSeq.val();
	var seq = "";
	$("input[name=chkFamily]:checked").each(function(){
		if($(this).val() != ""){
			if(seq != "") seq += ",";  
			seq += $(this).val();
		}
		$(this).closest("tr").remove();
	})
	
	if(delSeqVal != "" && seq != "") delSeqVal += ",";
	delSeq.val(delSeqVal + seq);
}

// 직원정보 저장
function fn_employee_save(){
	var bChk = $.validate(document.frmEmployee);
	var kind = $("input[name=kind]:checked").val(); // 직원구분
	
	if(bChk == true){
		// 부양가족 주민번호 체크		
		$("[aproid=familyTr]").each(function(){
			var trObj = $(this);
			trObj.find("input[type=text],input[type=checkbox]:checked,select").each(function(){
				if($(this).attr("name")!="chkFamily" && $(this).val()!=""){
					var relation = trObj.find("select[name=relation]");
					var relName = trObj.find("input[name=relName]");
					var no1 = trObj.find("input[name=fIdentNo1]");
					var no2 = trObj.find("input[name=fIdentNo2]");
					if(relation.val()==""){
						alert("관계를 선택해주세요.");
						relation.focus();
						bChk = false;
						return false;						
					}else if(relName.val()==""){
						alert("성명을 입력해주세요.");
						relName.focus();
						bChk = false;
						return false;						
					}else{						
						var identNo = no1.val() + no2.val();
						if(!regExpPattern("jumin").test(identNo)){
							alert("주민등록 번호가 올바르지 않습니다.");
							no1.focus();
							bChk = false;
							return false;
						}
					}
				}
				
				if(bChk==false)
					return false;
			})
			
			if(bChk==false)
				return false;
			/*
			if($.trim(no1) != ""){
				var no2 = $(this).next("input[name=fIdentNo2]").val();	
				var identNo = no1 + no2;
				if(!regExpPattern("jumin").test(identNo)){
					alert("주민등록 번호가 올바르지 않습니다.");
					$(this).focus();
					bChk = false;
					return false;
				}
			}	*/				
		}); 
		/*
		$("input[name=fIdentNo1]").each(function(){
			var no1 = $(this).val();
			if($.trim(no1) != ""){
				var no2 = $(this).next("input[name=fIdentNo2]").val();	
				var identNo = no1 + no2;
				if(!regExpPattern("jumin").test(identNo)){
					alert("주민등록 번호가 올바르지 않습니다.");
					$(this).focus();
					bChk = false;
					return false;
				}
			}					
		}); 
		*/
		// 장애인/연말정산/건강보험 체크박스
		$("input[name=chkDisabledYn],input[name=chkYearEndGong],input[name=chkHealthInsuranceYn]").each(function(){
			if($(this).is(":checked") == true){
				$(this).prev().val("Y");
			}else{
				$(this).prev().val("N");
			}
		});

		// 모든 데이터 이상없으면 
		if(bChk == true){
			// 일용직이 아닐경우 계산방식 필수확인
			if(kind!="EK_IL" && kind!="EK_JUNG_IL"){
				var workTime = $("input[name=workTime]");
				var salaryType = $("select[name=salaryType]");
				
				// 계산방식이 수당선택이 아닌경우 일일근무시간은 필수
				if(salaryType.val()!="SCT3" && $.trim(workTime.val()) == ""){
					alert("일일근무시간을 입력하세요.");
					workTime.focus();
					return;
				}
			}
			
			if(confirm("입력하신 정보로 저장하시겠습니까?")){
				params = $(document.frmEmployee).serialize();			
				$.post("empSaveProc.apro", params, function(data){
					if(data.status == "success"){
						alert("정상적으로 저장되었습니다.");
						location.href="empList.apro";
					}else{
						alert(data.msg);
					}
				},"json");
			}
		}
	}
}

//사업소득자 저장
function fn_employee_etc_save(){
	var bChk = $.validate(document.frmEmployee);

	// 모든 데이터 이상없으면 
	if(bChk == true){
		if(confirm("입력하신 정보로 저장하시겠습니까?")){
			params = $(document.frmEmployee).serialize();
			$.post("empEtcSaveProc.apro", params, function(data){
				if(data.status == "success"){
					alert("정상적으로 저장되었습니다.");
					location.href="empList.apro";
				}else{
					alert(data.msg);
				}
			},"json");
		}
	}
}

//직원정보 삭제
function fn_employee_del(){
	var params = "seq="+$("#seq").val();
	if(confirm("직원을 삭제하시겠습니까?")){
		params = $(document.frmEmployee).serialize();
		$.post("empDelProc.apro", params, function(data){
			if(data.status == "success"){
				alert("정상적으로 삭제되었습니다.");
				location.href="empList.apro";
			}else{
				alert(data.msg);
			}
		},"json");
	}
}

//검색 : 재직구분 선택
function getEmployeeStatusNameList($frm, kind, defaultValue, func){
	var selVal = $frm.find("select[name=schStatus]").val();
	var param = "kind=" + kind + "&status=" + selVal;	
	fn_changeSelectObject($frm.find("select[name=schSeq]"), "empStatusNameList.apro", param, defaultValue, func);
}

//급여 가능 직원 조회
function getEmployeeSalaryNameList($frm, kind, defaultValue){
	var selVal = $frm.serialize();
	var param = selVal + "&kind=" + kind;
	var objSchSeq = $frm.find("select[name=schSeq]");
	fn_changeSelectObject(objSchSeq, "empSalaryNameList.apro", param, defaultValue, function(data){
		var totalCnt = parseInt(data.totalCnt);
		for(var i=0; i<totalCnt; i++){
			var value = data.list[i].value;
			var salary1 = data.list[i].salary1;
			var salary2 = data.list[i].salary2;
			var salaryType = data.list[i].salaryType;
			var salaryTypeNm = data.list[i].salaryTypeNm;
			var workTime = data.list[i].workTime;
			var empKind = data.list[i].kind;
			
			options = salary1 + "," + salary2 + "," + salaryType + "," + salaryTypeNm + "," + workTime + "," +empKind ;
			objSchSeq.find("option").eq(i+1).attr("options", options);//.val(value);
		}
	});
}

// 기준 체크박스와 동일하게 하위 체크박스 변경
function fn_salary_checkbox($obj){
	var checked = $obj.is(":checked");
	var obj = $("#boardList .contList input[type=checkbox]");
	obj.prop("checked", checked);
}

// 지급/공제내역 계산
function fn_calcSalary($obj){
	var contSalary = $("#contEmployeeSalary");
	var salaryM = removeComma($("#salary").val())*1; // 월급여총액
	var salary = contSalary.find("input[calcKind=plus]"); // 지급항목
	var gong = contSalary.find("input[calcKind=minus]"); // 공제항목
	var priceA = contSalary.find("input[code=JSP1]"); // 기본급
	var salaryType = $("#salaryType").val();
	var s_price=g_price=0;

	if($obj != undefined)
		if($obj.val() == "") $obj.val("0");

	salary.each(function(){ if($(this).attr("code")!="JSP1") s_price += removeComma($(this).val())*1; /* 기본급을 제외한 지급금액*/ });
	gong.each(function(){ g_price += removeComma($(this).val())*1; });
		
	if(salaryType=="SCT2") { //사업주수당입력일경우
		if(salaryM<s_price){
			if(confirm("입력된 월급여총액이 기본급을 제외한 지급금액보다 작아 기본급을 제외한 금액이 0원으로 수정됩니다.\n계속 진행하시겠습니까?")){
				s_price=0;
				priceA.val(salaryM); 
				salary.each(function(){ if($(this).attr("code")!="JSP1") $(this).val("0");	});
			}else{
				$("#salary").val(setComma(s_price+price));
				return;
			}
		}
		price = salaryM-s_price; // 기본급 = 월급여총액-지급금액
		
	} else {
		price = removeComma(priceA.val())*1;
		
		if(salaryType=="SCT3")  //사업주수당입력일경우 월급여총액 업데이트
			$("#salary").val(setComma(price+s_price));
	}
	
	if(price<0){
		alert("기본급은 0보다 작을 수 없습니다.");
		if($obj != undefined) $obj.val("0");
		return;
	}
	$("#totalGong").val(setComma(g_price));
	$("#totalSalary").val(setComma(s_price+price));							
	$("#realSalary").val(setComma(s_price-g_price+price));
	priceA.val(setComma(price));
}


// 요청한 데이터에 맞게 테이블 구성
function createEmployeeSalaryTable($src, $target, kind){
	if(kind=="SALARY"){
		$src = $src.find("input[calcKind=plus][value!=0]");
	}else if(kind=="GONG"){
		$src = $src.find("input[calcKind=minus][value!=0]");
	}
		
	var cnt = 0, rowData="", className="";
	$src.each(function(){
		var text = $(this).parent().prev("th").text();
		var value = $(this).val();
		var startTr=endTr="";

		if(++cnt%2){
			className = '';
			startTr = "<tr>";
		} else {
			className = 'class="last"';
			endTr = "</tr>";
		}
		rowData += startTr + '<th>' + text + '</th><td ' + className + '><input class="w94p vm ar" type="text" readonly="readonly" value="' + value + '"></td>' + endTr;
	});
	
	if($src.size() % 2 == 1)
		rowData += '<th>&nbsp;</th><td class="last">&nbsp;</td></tr>';
	
	$target.html(rowData);
}

// 지급/공제내역 사용자 입력란 데이터 확인
function fn_checkUsrInput(){
	var chk = true;
	$("#contEmployeeSalary input[name=USR]").each(function(){
		var memo = $(this).parent().prev("th").find("input");
		if($(this).val() != "0" && $.trim(memo.val()) == ""){
			chk = false;
			memo.focus();
			return false;
		};
	});
	
	return chk;
}

// 정규직 급여 계산처리
function fn_calcEmployeeSalary(){
	var priceA = 0; // 기본급
	var priceB = 0; // 시간외수당
	var priceC = 0; // 년월차수당
	var priceD = 0; // 인센티브
	var tongsang = 0; // 통상입금합계
	var objSal = $("#contEmployeeSalary");
	
	var salary = removeComma($("#salary").val());
	var method = $("#salaryType").val();
	var times = removeComma($("#workTime").val());
	var timeSalary = 5210;
	
	if(replaceNumber($("#frmSalary select[name=schYear]").val())>2014){ // 2015년이후는 5580원
		timeSalary = 5580;
	}

	if(method=="SCT1"){ // 자동계산
		objSal.find("input [kind=SK1] input").each(function(){
			// 기본급은 제외... 밑에서 계산합니다..
			if($(this).attr("code") != "JSP1")
				tongsang += removeComma($(this).val())*1; 
		});

//		console.log(tongsang);
		if(times == "") times = 0;			
		if(times<8){ // 근무시간 8시간 미만
			priceA = Math.round(timeSalary*times*6*4.35); // 4860원 * 1일근무시간 * 6일 * 4.35주                2014-02-10 시급개정 적용 4860-> 5210
			if(salary<priceA) priceA = salary; // 기본급이 총급여액을 초과하지 않도록..
			tongsang += priceA; // 통상입금액에 기본금 plus
			priceB = Math.round((tongsang/times/6/4.35)*1*1.5*5*4.35); // (통상임금합계 / 1일근무시간 / 6일 / 4.35주) * 1시간*1.5배*5일*4.35주			
			priceC = Math.round((tongsang/times/6/4.35)*8); // (통상입금합계/1일근무시간/6/4.35주)*8시간  
			
			if(priceA+priceB>salary) priceB=salary-priceA; // 기본급+시간외수당>총급여액 일경우 시간외수당=총급여액-기본급
			if(priceA+priceB+priceC>salary) priceC=salary-priceA-priceB; // 기본급+시간외수당+년월차수당>총급여액 일경우 년월차수당=총급여액-기본급-시간외수당
			
			priceD = salary-(priceA+priceB+priceC); // 월급총액-(기본급+시간외수당+년월차수당)
			if(priceD<0) priceD=0; // 마이너스일경우 0원

		}else{ // 근무시간 8시이상
			priceA = timeSalary*209; // 4860원 * 209시간 		2014-02-10 시급개정 적용 4860-> 5210	
			if(salary<priceA) priceA = salary; // 기본급이 총급여액을 초과하지 않도록..
			tongsang += priceA; // 통상입금액에 기본금 plus
			
			priceB = Math.round((tongsang/209)*1*1.5*5*4.35); // (통상임금합계 / 209시간) * 1시간*1.5배*5일*4.35주			
			priceC = Math.round((tongsang/209)*8); // (통상입금합계/209시간)*8시간  
			
			if(priceA+priceB>salary) priceB=salary-priceA; // 기본급+시간외수당>총급여액 일경우 시간외수당=총급여액-기본급
			if(priceA+priceB+priceC>salary) priceC=salary-priceA-priceB; // 기본급+시간외수당+년월차수당>총급여액 일경우 년월차수당=총급여액-기본급-시간외수당
			
			priceD = salary-(priceA+priceB+priceC); // 월급총액-(기본급+시간외수당+년월차수당)		
			if(priceD<0) priceD=0; // 마이너스일경우 0원	
		}

		objSal.find("input[code=JSP1]").val(setComma(priceA));
		objSal.find("input[code=JSP2]").val(setComma(priceB));
		objSal.find("input[code=JSP3]").val(setComma(priceC));
		objSal.find("input[code=JSP5]").val(setComma(priceD));
		objSal.find("[calcKind=plus]").prop("readonly",true);
		
	}else if(method=="SCT2"){ // 기본급 지정 수당선택 계산(월급여총액은 고정되고 지급내역이 자동 변경됨)
		objSal.find("input[code=JSP1]").prop("readonly",true); //기본급 수정불가
		
	}else if(method=="SCT3"){ // 사업주 수당선택(입력된 지급내역의 금액의 총합이 월급여총액으로 나타남)

	}
	fn_calcSalary();
}

// 신규급여 지급 선택시 급여 내역 출력(정규직)
function fn_loadEmployeeSalary(params){
	$.post("empSalaryLoad.apro", params, function(data){
		if(data.status == "success"){
			var totalCnt = parseInt(data.totalCnt);
			var rowData = "";
			if(totalCnt==0)
				alert("등록된 지급코드 및 공제 코드가 없습니다.\n관리자에게 문의바랍니다.");
			else{
				var left_i=0, right_i=0, totalGong=0, totalSalary=0, realSalary=0;
				var left = new Array();
				var right = new Array();
				var complete = data.list[0].complete;
				var empNm = data.list[0].empNm;
				var esSeq = data.list[0].esSeq;
				var options, arOptions;	
				var empKind = params.kind;
				
				$("#frmSalary input[name=esSeq]").val(esSeq); 
		
				// 선택된 직원에 대한 월급여총액/계산방식/1일근무시간 설정(급여미지급건에 대해서만)
				if(complete=="N"){
					options = $("#frmSalary select[name=schSeq] option:selected").attr("options");
					if(options == undefined){
						$("#frmSalary select[name=schYear]").val(params.workYm.substring(0,4));
						$("#frmSalary select[name=schMonth]").val(params.workYm.substring(4,6));
						$(".selectWorkday").trigger("change");
						
						$("#frmSalary select[name=schSeq]").val(params.schSeq);						
						options = $("#frmSalary select[name=schSeq] option:selected").attr("options");
					}
					arOptions = options.split(",");
					$("#salary").val(setComma(arOptions[0]));
					$("#salaryType").val(arOptions[2]);
					$("#salaryTypeNm").text(arOptions[3]);
					$("#workTime").val(arOptions[4]);
					if(empKind == undefined) empKind = arOptions[5];
					
					if(empKind == "EK_JUNG_IL") $("#salary").val("0");
				}
				
				// 지급및 공제내역 리스트
				if(complete == "N") totalCnt += 2;
				for(var i=0; i<totalCnt; i++){
					var seq, esSeq, dSeq, payCd, codeNm, salary, kind, key;
					if(i < data.list.length){
						seq = data.list[i].seq;
						dSeq = data.list[i].dSeq;
						payCd = data.list[i].payCd;
						codeNm = data.list[i].codeNm;
						salary = data.list[i].salary;
						kind = data.list[i].kind;
						salaryKind = data.list[i].salaryKind;
						salaryKindNm = data.list[i].salaryKindNm;
						//key = seq + '||' + esSeq + '||' + dSeq;
					}else{
						kind = "USR";
					}

					// 지급내역(left),공제내역항목(right)을 입력후 조합하여 화면에 출력
					if(kind == "FIX" || (complete == "Y" && kind == "USR")){
						// 지급내역(계산방식이 수동입력일경우에는 시간외수당,년월차수당은 나타내지않도록)
						if(complete=="N"){
							if(arOptions[2]=="SCT1" || ((arOptions[2]=="SCT3" || arOptions[2]=="SCT2") && payCd!="JSP2" && payCd!="JSP3")){
								left[left_i++] = '<tr><th>' + codeNm + '</th><td>' + salaryKindNm + '</td><td><input calcKind="plus" name="' + kind + '" class="w90p vm ar" code=' + payCd + ' kind="' + salaryKind + '" inputType="comma" fieldname="금액" type="text" maxlength="10" value="' + setComma(salary) + '"> 원</td>';
								totalSalary += salary; // 지급총액
							}
						}else{
							left[left_i++] = '<tr><th>' + codeNm + '</th><td>' + salaryKindNm + '</td><td><input calcKind="plus" name="' + kind + '" class="w90p vm ar" code=' + payCd + ' kind="' + salaryKind + '" inputType="comma" fieldname="금액" type="text" maxlength="10" value="' + setComma(salary) + '"> 원</td>';
							totalSalary += salary; // 지급총액
						}
					}else if(kind == "GONG"){
						// 공제내역
						/*if(payCd=="JGP1" || payCd=="JGP2") 
							readonly = "readonly='readonly'";
						else*/
							readonly = "";
						
						right[right_i++] = '<th>' + codeNm + '</th><td class="last"><input calcKind="minus" name="' + kind + '" class="w90p vm ar" code=' + payCd + ' inputType="comma" fieldname="금액" type="text" maxlength="10" value="' + setComma(salary) + '"' + readonly +  '> 원</td></tr>';
						totalGong += salary; // 공제총액
					}else{
						// 지급내역 사용자 입력부분 2건 추가
						// left[left_i++] = '<tr><th><input type="text" class="w94p vm ac" maxlength="30" /></th><td></td><td><input calcKind="plus" name="' + kind + '" class="w94p vm ar" inputType="comma" fieldname="금액" type="text" maxlength="10" value="0"></td>';
					}
				}
				realSalary = totalSalary - totalGong; // 실지급액
				
				var len = left.length;
				if(len<right.length) len = right.length+1;
				for(var i=0; i<len; i++){	
					// 지급내역 출력
					if(left[i] != undefined){
						rowData += left[i];
					}else{
						rowData += '<tr><th>&nbsp;</th><td></td><td class="last">&nbsp;</td>';
					}
							
					// 공제내역 출력
					if(right[i] != undefined){
						rowData += right[i];
					}else if(i == len-1){
						rowData += '<th>공제총액</th><td class="last"><input name="totalGong" class="w90p vm ar" readonly="readonly" id="totalGong" type="text" value="' + setComma(totalGong) + '"> 원</td></tr>';
					}else{
						rowData += '<th>&nbsp;</th><td class="last">&nbsp;</td></tr>';
					}
				}

				$("#totalGong").val(setComma(totalGong));
				$("#totalSalary").val(setComma(totalSalary));							
				$("#realSalary").val(setComma(realSalary));
					
				$("#contEmployeeSalaryDiv1").show();							
				$("#contEmployeeSalaryDiv2").show();
				$("#contEmployeeSalary").html(rowData);	
				
				// 장부등록완료의 경우
				if(complete == "Y"){
					var workYM = params.workYm;
					var empNameText = "["+ empNm + "] "+workYM.substring(0,4)+"년 " + workYM.substring(4,6) +"월분"
					$("#btnCalcSalary").hide();
					$("#employeeSalaryComplete").show();
					$("#completeEmployeeNm").text(empNameText); // 지급완료 직원명
					$("#contEmployeeSalary input").prop("readonly", true);
					
					// 지급총액
					//createEmployeeSalaryTable($("#contEmployeeSalary"), $("#contEmployeeTotalSalary"), "SALARY");
					//$("#totalSalaryTemp").val(setComma(totalSalary));
					
					// 공제내역
					//createEmployeeSalaryTable($("#contEmployeeSalary"), $("#contEmployeeTotalGong"), "GONG");
					
					// 실 지급액
					$("#totalSalary2").val(setComma(totalSalary));
					$("#totalGong2").val(setComma(totalGong));
					$("#realSalary2").val(setComma(realSalary));
					
				}else{
					$("#btnCalcSalary").show();		
					$("#employeeSalaryComplete").hide();							
					$("#contEmployeeSalaryDiv2").hide();
				}

				// 계산방식에 따른 계산처리
				if(complete=="N"){ // 지급미처리건..
					fn_calcEmployeeSalary();
					calcEmployeeJungGong(); // 공제계산
					$("#idSalaryType").show();
				}else{
					$("#idSalaryType").hide();		
				}

				$("#contEmployeeSalaryDailyDiv1").hide();
				$("#btnSalaryDetail").hide();
				$("#btnSaveSalaryDaily").hide();
				
				if(empKind=="EK_JUNG_IL"){
					$("#btnSalaryDetail").show();
					if(complete=="N") {
						$("#btnSaveSalaryDaily").show();
					}else{
						$("#contEmployeeSalaryDailyDiv1").show();
						$("#contEmployeeSalaryDaily input").prop("readonly", true);
					}
				}
			}
			
		}else{
			$("#contEmployeeSalaryDiv1").hide();							
			$("#contEmployeeSalaryDiv2").hide();
			alert(data.msg);
		}
	},"json");
	
}

// 정규직 급여 지급처리
function fn_saveSalaryProc(func){
	var salary = "";
	var gong = "";
	var usr = "";
	var param = "";
	
	$("#contEmployeeSalary input[calcKind]").each(function(){
		var name = $(this).attr("name");
		var code = $(this).attr("code");
		var value = removeComma($(this).val());
		
		// 금액이 0원은 모두 제외
		if(value!="0"){				
			if(name=="FIX"){
				salary += (salary != "") ? "$$" + code + "||" + value : code + "||" + value; 
			}else if(name=="USR"){
				code = $(this).parent().prev("th").find("input").val();
				
				if($.trim(code) != "")
					usr += (usr != "") ? "$$" + code + "||" + value : code + "||" + value; 
			}else if(name=="GONG"){
				gong += (gong != "") ? "$$" + code + "||" + value : code + "||" + value; 
			};
		}
	});
	
	var frm = $("form[name=frmSalary]");
	var salaryYear = frm.find("select[name=schYear]").val();
	var salaryMonth = frm.find("select[name=schMonth]").val();	
	var workYm = salaryYear + "" + (salaryMonth*1<10 ? "0"+salaryMonth : salaryMonth);
			
	params = $("form[name=frmSalary]").serialize();
	params += "&salaryAr=" + salary + "&usrAr=" + usr + "&gongAr=" + gong;

	if(frm.find("select[name=schYear]").size()>0)
		params += "&workYm=" + workYm;
	//console.log(salary);
	//console.log(gong);
	//console.log(usr);

	var bChk = $.validate(frm);

	// 모든 데이터 이상없으면 
	if(bChk == true){
		$.post("/erpweb/employee/empSaveSalaryProc.apro", params, function(data){
			if(data.status == "success"){
				alert("급여 지급이 정상적으로 처리되었습니다.");
				if(func == undefined)
					//location.href="salaryJung.apro";
					location.reload();
				else
					eval(func)();
			}else{
				alert(data.msg);
			}
		},"json");
	}
}

function calcBosuPrice(){
	var frm = $("form[name=frmSalary]"); // 신규급여지급 form
	var payPrice = frm.find("input[name=totalSalary]").val();
	var payPriceBosu = removeComma(payPrice);
	
	frm.find("input[calckind=plus]").each(function(){
		// 기타금품(비과세)일경우 총금액에서 제외
		if($(this).attr("kind")=="SK3"){
			payPriceBosu -= removeComma($(this).val());
		}else if($(this).attr("code")=="JSP11"){ // 식대(일율적) 10만원초과시 총금액에서 제외
			var meal = removeComma($(this).val())*1;
			payPriceBosu -= (meal<100000) ? meal : 100000;

		}else if($(this).attr("code")=="JSP13"){ // 자가운전(일율적) 20만원초과시 총금액에서 제외
			var car = removeComma($(this).val())*1;
			payPriceBosu -= (car<200000) ? car : 200000;
		}
	});
	
	// 보수월액 적용
	payPriceBosu = setComma(payPriceBosu);
	frm.find("input[name=priceBosu]").val(payPriceBosu);
	return payPriceBosu;
}

// 정규직 공제액 계산
function calcEmployeeJungGong(){
	var frm = $("form[name=frmSalary]"); // 신규급여지급 form
	var schSeq = frm.find("select[name=schSeq] option:selected").val();
	var payPrice = frm.find("input[name=totalSalary]").val();
	/*
	var payPriceBosu = removeComma(payPrice);
	
	frm.find("input[calckind=plus]").each(function(){
		// 기타금품(비과세)일경우 총금액에서 제외
		if($(this).attr("kind")=="SK3"){
			payPriceBosu -= removeComma($(this).val());
		}else if($(this).attr("code")=="JSP11"){ // 식대(일율적) 10만원초과시 총금액에서 제외
			var meal = removeComma($(this).val())*1;
			payPriceBosu -= (meal<100000) ? meal : 100000;

		}else if($(this).attr("code")=="JSP13"){ // 자가운전(일율적) 20만원초과시 총금액에서 제외
			var car = removeComma($(this).val())*1;
			payPriceBosu -= (car<200000) ? car : 200000;
		}
	});
	
	// 보수월액 적용
	payPriceBosu = setComma(payPriceBosu);
	frm.find("input[name=priceBosu]").val(payPriceBosu);
	*/
	
	payPriceBosu = calcBosuPrice();
	
	var workYm = frm.find("select[name=workYm]").val(); // 거래전표입력화면에서는 값존재
	if(workYm == undefined){
		workYm = frm.find("select[name=schYear]").val() + num00(frm.find("select[name=schMonth]").val()); 
	}
	
	var dt = $("#calcEmployeeJungGong").val();
	var params = "schSeq=" + schSeq + "&payPrice=" + payPriceBosu + "&workYm=" + workYm;
	$.post("/erpweb/employee/empSalaryGongPrice.apro", params, function(data){
		if(data.status == "success"){
			$("input[code=JGP1]").val(setComma(data.JGP1));
			$("input[code=JGP2]").val(setComma(data.JGP2));
			$("input[code=JGP3]").val(setComma(data.JGP3));
			$("input[code=JGP4]").val(setComma(data.JGP4));
			$("input[code=JGP5]").val(setComma(data.JGP5));
			$("input[code=JGP11]").val(setComma(data.JGP11));

			var totalGong = 0;
			$("input[name=GONG]").each(function(){
				totalGong += removeComma($(this).val())*1;
			});
			$("#totalGong").val(setComma(totalGong));
			$("#realSalary").val(setComma(removeComma(payPrice) - totalGong));
		}else{
			alert(data.msg);
		}
	},"json");
}

//신규급여 지급 선택시 급여 내역 출력(일용직)
function fn_loadEmployeeILSalary(params){
	$.post("getEmpILSalaryLoad.apro", params, function(data){
		if(data.status == "success"){
			var totalCnt = parseInt(data.totalCnt);
			var listFoot = data.listFoot;
			var rowData = "";
				if(totalCnt>0){
					var esSeq = data.esSeq;
					var empSeq = data.empSeq;
					var empName = data.empName;
					var workYM = data.workYm;
					var payMethod = data.payMethod;
					var workSalarySum = data.workSalarySum;
					var workSalaryPlusSum = data.workSalaryPlusSum;
					var gong = data.gong;
					var salary1 = data.salary1;
					var salary2 = data.salary2;
					var paymentYn = data.paymentYn;
					var totalSalary = data.totalSalary;
					var realSalary = data.realSalary;
					//var sodukTotal = soduk + jiSoduk;					
					var option = salary1 + "," + salary2;
					
					$("#frmSalary input[name=esSeq]").val(esSeq); 
					
					if(paymentYn == "N"){
						var frm = $("form[name=frmSalary]");
						frm.find("select[name=schSeq] option:gt(0)").remove();
						frm.find("select[name=schYear] option[value=" + workYM.substr(0,4) + "]").prop("selected",true);
						frm.find("select[name=schMonth] option[value=" + parseInt(workYM.substr(4,6)) + "]").prop("selected",true);
						frm.find("select[name=schSeq]").append("<option value='" + empSeq + "' options='" + option + "'>" + empName + "</option>");
						frm.find("select[name=schSeq] option:eq(1)").prop("selected", true);
						$("#employeeSalaryComplete").hide();
						$("#btnSalaryComlete").hide();
					}else{
						var empNameText = "["+ empName + "] "+workYM.substring(0,4)+"년 " + workYM.substring(4,6) +"월분"
						$("#employeeSalaryComplete").show();
						$("#completeEmployeeNm").text(empNameText); // 지급완료 직원명
						$("#btnSalaryComlete").show();
					}
					
					// 정상시급
					$("#salary1").val(setComma(salary1));
					$("#salary2").val(setComma(salary2));
					
					// 근무일자별 지급 내역
					newEmployeeSalaryInput(listFoot, data.list, paymentYn);
					
					// 지급/공제내역
					//$("#ftSalary").val(setComma(workSalarySum));
					//$("#ftSalaryPlus").val(setComma(workSalaryPlusSum));
					
					//$("#ftSoduk").val(setComma(soduk));
					//$("#ftJiSoduk").val(setComma(jiSoduk));
					$("#ftTotalGong").val(setComma(gong));
					
					$("#totalSalary").val(setComma(totalSalary));
					$("#realSalary").val(setComma(realSalary));
					
					$("#contEmployeeSalaryDiv1").show();
					
				}else{
					// 기본생성
					newEmployeeSalaryInput(listFoot);
				}

				changeSalKind("A"); // 기본 시급직
		}
	},"json");
}

// 일용직 신규 지급을 위한 input 생성
function newEmployeeSalaryInput(foot, data, complete){
	//var date = new Date();
	var frm = $("form[name=frmSalary]");
	var year = frm.find("select[name=schYear]").val();
	var mon = frm.find("select[name=schMonth]").val()*1;
	//var lastDay = new Date(date.getFullYear(),date.getMonth()+1,0).getDate();
	var lastDay = new Date(year,mon,0).getDate();
	
	var sum1=0, sum2=0, sum3=0, sum4=0, sum5=0;
	
	var input = "";
	var idx = 0;
	var lastPosition = 0; // 재계산시 필요
	for(var i=1; i<=lastDay; i++){
		var workHour = "";
		var workHourPlus = "";
		var workSalary = "";
		var workSalaryPlus = "";
		var workSalarySum = "";
		if(data != undefined){
			if(data.length > idx){
				if(data[idx].workDt == i){
					workHour = data[idx].workHour;
					workHourPlus = data[idx].workHourPlus;
					workSalary = data[idx].workSalary;
					workSalaryPlus = data[idx].workSalaryPlus;
					workSalarySum = workSalary + workSalaryPlus;
					lastPosition = i-1;
					idx++;
				}
			}
		}

		var tempInput = '<tr class="rowSalary"><td>{0}</td><td>{1}</td><td>{2}</td><td>{3}</td><td>{4}</td><td class="last">{5}</td></tr>';

		sum1 += replaceNumber(workHour);
		sum2 += replaceNumber(workHourPlus);
		sum3 += replaceNumber(workSalary);
		sum4 += replaceNumber(workSalaryPlus);
		sum5 += replaceNumber(workSalarySum);
		
		tempInput = tempInput.replace("{0}", i);			
		tempInput = tempInput.replace("{1}", '<input name="workHour" class="w90p vm" type="text" value="' + workHour + '" inputType="float" fieldname="정상시간">');
		tempInput = tempInput.replace("{2}", '<input name="workHourPlus" class="w90p vm" type="text" value="' + workHourPlus + '" inputType="float" fieldname="연장시간">');
		tempInput = tempInput.replace("{3}", '<input name="workSalary" class="w90p vm ar" type="text" value="' + setComma(workSalary) + '" readonly="readonly">');
		tempInput = tempInput.replace("{4}", '<input name="workSalaryPlus" class="w90p vm ar" type="text" value="' + setComma(workSalaryPlus) + '" readonly="readonly">');
		tempInput= tempInput.replace("{5}", '<input name="workSalarySum" class="w90p vm" type="text" value="' + setComma(workSalarySum) + '" readonly="readonly">');
		
		input += tempInput;

	}
	
	$("#contEmployeeSalary").html(input);
	
	// 하단 지급/공제출력
	var rowData = "";
	var left = new Array();
	var right = new Array();
	var left_i=right_i=0;
	for(var i=0; i<foot.length; i++){
		var code = foot[i].code;
		var codeNm = foot[i].codeNm;
		var price = foot[i].price;
		var kind = foot[i].kind;

		// 지급내역(left),공제내역항목(right)을 입력후 조합하여 화면에 출력		
		if(kind == "FIX"){
			left[left_i++] = '<tr>\
							     <th>' + codeNm + '</th>\
							     <td><input calcKind="plus" name="' + kind + '" code="' + code + '" class="w90p vm ar" type="text" readonly="readonly" value="' + setComma(price) + '"> 원</td>'	
		}else{
			right[right_i++] = '\
			     <th>' + codeNm + '</th>\
			     <td class="last"><input calcKind="minus" name="' + kind + '" code="' + code + '" class="w90p vm ar" type="text" inputType="comma" fieldname="' + codeNm + '" type="text" maxlength="10" value="' + setComma(price) + '"> 원</td></tr>'			
		}	
	}
	
	// 생성된 배열로 생성
	var len = left.length;
	if(len<right.length) len = right.length;
	for(var i=0; i<len; i++){	
		// 지급내역 출력
		if(left[i] != undefined){
			rowData += left[i];
		}else{
			rowData += '<tr><th>&nbsp;</th><td></td>';
		}
				
		// 공제내역 출력
		if(right[i] != undefined){
			rowData += right[i];
		}else{
			rowData += '<th>&nbsp;</th><td class="last">&nbsp;</td></tr>';
		}
	}
	
	$("#contEmployeeSalaryFoot").html(rowData);
	
	// 데이터 불러올경우 재계산
	if(data != undefined){		
		$("#totalWorkHour").val(setComma(sum1));
		$("#totalWorkHourPlus").val(setComma(sum2));														
		$("#totalWorkSalary").val(setComma(sum3));							
		$("#totalWorkSalaryPlus").val(setComma(sum4));
		$("#totalWorkSalarySum").val(setComma(sum5));
		
		//fn_calcILSalary($("#contEmployeeSalary").find("input[name=workHour]:eq(" + lastPosition + ")"));
	}
	
	// 장부등록완료의 경우
	if(complete == "Y"){
		$("#btnCalcSalary").hide();
		$("#contEmployeeSalary input").attr("readonly", "readonly");
	}else{
		$("#btnCalcSalary").show();
	}
}

//지급내역 계산(일용직) -- sub 일별계산(근무시간기준 지급액 자동계산 )
function fn_subCalcILSalary($obj, salary1, salary2){
	var tr = $obj.parent().parent();
	var td1 = tr.find("input[name=workHour]");
	var td2 = tr.find("input[name=workHourPlus]");
	var td3 = tr.find("input[name=workSalary]");
	var td4 = tr.find("input[name=workSalaryPlus]");
	var td5 = tr.find("input[name=workSalarySum]");
	var td1Val=td1.val(), td2Val=td2.val();
	var nSalary1, nSalary2;
	
	if(td1Val != "" || td2Val != ""){
		td1Val = td1Val == "" ? 0 : td1Val*1;
		td2Val = td2Val == "" ? 0 : td2Val*1;
		
		if(td1Val + td2Val > 24){
			alert("하루 근무시간은 24시간을 초과할 수 없습니다.");
			$obj.val("0");
			td1Val=td1.val(); td2Val=td2.val();
		}
	
		nSalary1 = td1Val * salary1;
		nSalary2 = td2Val * salary2;
		
		td1.val(setComma(td1Val));
		td2.val(setComma(td2Val));
		td3.val(setComma(nSalary1));		
		td4.val(setComma(nSalary2));	
		td5.val(setComma(nSalary1 + nSalary2));
	}
}


//지급내역 계산(일용직) -- sub 일별계산(지급액기준)
function fn_subCalcILSalary2($obj, salary1, salary2){
	var tr = $obj.parent().parent();
	var td1 = tr.find("input[name=workHour]");
	var td2 = tr.find("input[name=workHourPlus]");
	var td3 = tr.find("input[name=workSalary]");
	var td4 = tr.find("input[name=workSalaryPlus]");
	var td5 = tr.find("input[name=workSalarySum]");
	var nSalary1=removeComma(td3.val()), nSalary2=removeComma(td4.val());
	
	// 근무시간 삭제
	td1.val("");
	td2.val("");
	
	if(nSalary1 != "" || nSalary2 != ""){
		nSalary1 = nSalary1 == "" ? 0 : nSalary1*1;
		nSalary2 = nSalary2 == "" ? 0 : nSalary2*1;
		
		td3.val(setComma(nSalary1));		
		td4.val(setComma(nSalary2));	
		td5.val(setComma(nSalary1 + nSalary2));
	}
}

//지급내역 계산(일용직) - kind > undefined:자동, 1:수동
function fn_calcILSalary($obj, kind){
	if($.trim($obj.val()) == "") $obj.val("0");

	var contSalary = $("#contEmployeeSalary");
	var contSalaryFoot = $("#contEmployeeSalaryFoot");
	var workHour = contSalary.find("input[name=workHour]");
	var workHourPlus = contSalary.find("input[name=workHourPlus]");
	var workSalary = contSalary.find("input[name=workSalary]");
	var workSalaryPlus = contSalary.find("input[name=workSalaryPlus]");
	var workSalarySum = contSalary.find("input[name=workSalarySum]");
	var salary1 = removeComma($("#salary1").val());
	var salary2 = removeComma($("#salary2").val());
	
	var sum1=sum2=sum3=sum4=sum5=0;

	//console.log($obj.attr("name"))
	if($obj.attr("name") != "salary1" && $obj.attr("name") != "salary2"){
		if($obj.val() != "" ){
			if(kind == undefined)
				fn_subCalcILSalary($obj, salary1, salary2);
			else
				fn_subCalcILSalary2($obj, salary1, salary2);
		};
	}else{
		workHour.each(function(){
//			console.log(salary1 + ","  + salary2)
			fn_subCalcILSalary($(this), salary1, salary2);
		});
	};
	
	workHour.each(function(){ sum1 += removeComma($(this).val())*1;});
	workHourPlus.each(function(){ sum2 += removeComma($(this).val())*1; });
	workSalary.each(function(){ sum3 += removeComma($(this).val())*1; });
	workSalaryPlus.each(function(){ sum4 += removeComma($(this).val())*1; });
	workSalarySum.each(function(){ sum5 += removeComma($(this).val())*1; });
	
	$("#totalWorkHour").val(setComma(sum1));
	$("#totalWorkHourPlus").val(setComma(sum2));														
	$("#totalWorkSalary").val(setComma(sum3));							
	$("#totalWorkSalaryPlus").val(setComma(sum4));
	$("#totalWorkSalarySum").val(setComma(sum5));
	
	contSalaryFoot.find("input[code=ISP1]").val(setComma(sum3));
	contSalaryFoot.find("input[code=ISP2]").val(setComma(sum4));
	$("#totalSalary").val(setComma(sum3+sum4));
}

// 일용직 공제계산
/* 소득세 / 지방소득세 계산방법
	* 소득세 = ( 일당 - 근로소득공제) * 소득세율 * 근로소득세액공제율 >= 소득세납부가능세액 일경우에만 소득세 부가
	* 지방소득세 = 소득세 * 부가세율
	* > 일당 15만원을 지급하는 경우 소득세 및 지방소득세
		과세표준 = 150,000 – 100,000(근로소득공제) = 50,000
		산출세액 = 50,000 x 6% = 3,000
		근로소득세액공제 = 3,000 x 55% = 1,650
		원천징수할 소득세 = 3,000 – 1,650 = 1,350
	*/
function fn_calcILSalaryGong(){
	var sodukGong = 100000; // 근로소득공제(원)
	var sodukYul = 0.06; // 소득세율(6%)
	var sodukGongYul = 1-0.55; // 근로소득세액공제율(55%)
	var vat = 0.1; // 부가세율(10%)
	var napCheck = 1000; // 소득세납부가능세액(원)
	var totSoduk = totJumin = 0; // 소득/주민세 합계
	var contSalary = $("#contEmployeeSalary");
	var contSalaryFoot = $("#contEmployeeSalaryFoot");
	
	contSalary.find("input[name=workSalarySum]").each(function(){
		var salary = removeComma($(this).val())*1;
		var soduk=jumin = 0; // 소득/주민세
		
		// 개별로 소득,주민세를 계산
		if(salary>0){
			soduk = Math.round((salary - sodukGong) * sodukYul * sodukGongYul);
			jumin = Math.round(soduk * vat);
			console.log([salary,sodukGong,sodukYul,sodukGongYul,soduk])
		}
		/*
		if(salary>0){
			soduk = Math.round((salary - sodukGong) * sodukYul * sodukGongYul);
			if(soduk > napCheck){
				jumin = Math.round(soduk * vat);
			}else{
				soduk = 0;
			}
		}
		*/
		
		totSoduk += soduk;
		totJumin += jumin;
	});
	
	// 소득세가 napCheck미만이면 
	if(totSoduk < napCheck){
		totSoduk = 0;
		totJumin = 0;
	}

	contSalaryFoot.find("input[code=IGP1]").val(setComma(totSoduk)); // 소득세
	contSalaryFoot.find("input[code=IGP2]").val(setComma(totJumin)); // 주민세
	
	fn_refreshILSalaryGong();
}

// 일용직 공제내역 갱신
function fn_refreshILSalaryGong(){
	var contSalaryFoot = $("#contEmployeeSalaryFoot");	
	var totGong = 0; // 공제총액
	var realSalary = 0; // 실지급액
	var totalSalary = removeComma($("#totalSalary").val())*1; // 지급총액	
	
	contSalaryFoot.find("input[name=GONG]").each(function(){
		var price = removeComma($(this).val())*1;
		totGong += price;
	});
	
	realSalary = totalSalary - totGong;
	$("#ftTotalGong").val(setComma(totGong));	
	$("#realSalary").val(setComma(realSalary));
}

// 일용직 급여 지급처리
function fn_saveILSalaryProc(payYn){	
	var frm = $("form[name=frmSalary]");
	var provisionDt = frm.find("input[name=provisionDt]").val();
	var salaryYear = frm.find("select[name=schYear]").val();
	var salaryMonth = frm.find("select[name=schMonth]").val();
	var schSeq = frm.find("select[name=schSeq]").val();
	var payMethod = frm.find("select[name=payMethod]").val();
	var workYm = salaryYear + "" + (salaryMonth*1<10 ? "0"+salaryMonth : salaryMonth);
	var workDt = 1;
	var salaryAr = "";
	var salaryArTemp = "";
	var gong = "";
	
	params = "schSeq=" + schSeq + "&provisionDt=" + provisionDt + "&workYm=" + workYm + "&payYn=" + payYn + "&payMethod=" + payMethod 
			+ "&totalSalary=" + $("#totalSalary").val() + "&realSalary=" + $("#realSalary").val() + "&gongPrice=" + $("#ftTotalGong").val();
	$("#contEmployeeSalary tr").each(function(){
		workHour = removeComma($(this).find("input:eq(0)").val());
		workHourPlus = removeComma($(this).find("input:eq(1)").val());
		workSalary = removeComma($(this).find("input:eq(2)").val());
		workSalaryPlus = removeComma($(this).find("input:eq(3)").val());
		salaryArTemp = workDt + "||" + workHour + "||" + workHourPlus + "||" + workSalary + "||" + workSalaryPlus;
		
		salaryAr = (salaryAr != "") ? salaryAr + "$$" + salaryArTemp : salaryArTemp
		workDt++;
	});

	$("#contEmployeeSalaryFoot").find("input[name=GONG]").each(function(){
		var flag = true;
		var code = $(this).attr("code");
		var value = removeComma($(this).val());
		
		// 지급마감일경우 금액이 0원은 모두 제외
		if(value=="0" && payYn=="Y"){
			flag = false;
		}

		if(flag == true)
			gong += (gong != "") ? "$$" + code + "||" + value : code + "||" + value; 
	});
	
	params += "&salaryAr=" + salaryAr + "&gongAr=" + gong;

	var bChk = $.validate(frm);

	// 모든 데이터 이상없으면 
	if(bChk == true){
		//var confirmTitle = "급여지급 내역을 저장하시겠습니까?";
		var confirmTitleOk = "급여 내역이 정상적으로 저장되었습니다.";
		
		if(payYn=="Y"){
		//	confirmTitle = "급여지급을 처리하시겠습니까?";
			confirmTitleOk = "급여 지급이 정상적으로 처리되었습니다.";
		}
		
		//if(confirm(confirmTitle)){
			$.post("empSaveSalaryILProc.apro", params, function(data){
				if(data.status == "success"){
					alert(confirmTitleOk);
					location.href="salaryTime.apro";
				}else{
					alert(data.msg);
				}
			},"json");
		//}
	}
}




// 사업소득자 입력박스 생성
function newEmployeeBusiInput(data, params){
	
	var price=exemptionPrice=salary=payMethod=readonly=soduk=jumin=empName="", taxRate="";
	if(data != undefined){
		price = setComma(data.price);
		taxRate = setComma(data.taxRate);
		soduk = setComma(data.soduk);
		jumin = setComma(data.jumin);
		exemptionPrice = setComma(data.exemptionPrice);
		salary = setComma(data.salary);
		payMethod = data.payMethod;
		empName = data.empName;
		esSeq = data.esSeq;
		readonly = 'readonly';

		var provisionDt = params.provisionDt;
		var empName = "["+ empName + "] "+provisionDt.substring(0,4)+"년 " + provisionDt.substring(5,7) +"월";
		$("#frmSalary input[name=esSeq]").val(esSeq);
		$("#btnSaveExcel").show();
		$("#btnSaveSalary").hide();
	}else{
		$("#btnSaveExcel").hide();
		$("#btnSaveSalary").show();
		
		// 요율조회
		params = $("#frmSalary").serialize();
		$.post("/erpweb/employee/searchEmployeeRate.apro", params, function(data){
			if(data.status == "success" && data.info != null){
				var rate = data.info.rate;
				var bigo = data.info.bigo;			
				$("#taxRate").val(rate);
				$("#taxRate").attr("taxRate", rate);
			}else{
				$("#taxRate").val("3");
				$("#taxRate").attr("taxRate", "3");
			}
		},"json");
	}
	
	var tempInput = '<tr><td>{0}</td><td>{1}%</td><td>{2}</td><td>{3}</td><td>{4}</td><td class="last">{5}</td></tr>';
	
	tempInput = tempInput.replace('{0}','<input name="payPrice" class="w80p vm ar b ' + readonly + '" id="payPrice" value="'+ price + '" ' + readonly + ' inputType="comma" fieldname="지급총액" maxlength="10" type="text"> 원');
	tempInput = tempInput.replace('{1}','<input name="taxRate" taxRate="' + taxRate + '" class="w80p vm ar b readonly" id="taxRate" type="text" value="'+ taxRate + '" readonly maxlength="5" inputType="float" fieldname="세율"> ');
	tempInput = tempInput.replace('{2}','<input name="soduk" class="w80p vm ar b ' + readonly + '" id="soduk" value="'+ soduk + '" type="text" maxlength="10" ' + readonly + ' inputType="comma" fieldname="소득세"> 원');
	tempInput = tempInput.replace('{3}','<input name="jumin" class="w80p vm ar b ' + readonly + '" id="jumin" value="'+ jumin + '" type="text" maxlength="10" ' + readonly + ' inputType="comma" fieldname="주민세"> 원');
	tempInput = tempInput.replace('{4}','<input name="gongPrice" class="w80p vm ar b readonly" id="gongPrice" value="'+ exemptionPrice + '" type="text" readonly> 원');
	tempInput = tempInput.replace('{5}','<input name=payTotal class="w80p vm ar b readonly" id="payTotal" value="'+ salary + '" type="text" readonly> 원');

	if(payMethod!="")
		$("#payMethod option[value=" + payMethod + "]").attr("selected", "selected");

	$("#contEmployeeSalary").html(tempInput);
	$("#contEmployeeSalaryDiv1").show();	
	$("#employeeSalaryComplete").show();
	$("#completeEmployeeNm").text(empName);
}


//사업소득 - 지급내역에서 지급일 또는 소득자명 선택시newEmployeeRetirementInput
function fn_getBusiSalaryDetail(seq, esSeq, dt){
	//params = "schSeq=" + seq + "&esSeq=" + esSeq;
	var params = {"schSeq":seq, "esSeq":esSeq, "provisionDt":dt};
	
	$.post("empBusiSalaryLoad.apro", params, function(data){
		if(data.status == "success"){
			if(data.data == undefined)
				alert("지급된 데이터가 없습니다.");
			else{
				var item = data.data;
				newEmployeeBusiInput(item, params);
			}
		}
	});
}

// 사업소득자 지급 완료
function fn_saveBusiSalaryProc($obj, func){
	params = $obj.serialize();
	if($obj.find("select[name=schYear]").size()>0){
		params += "&workYm=" + $obj.find("select[name=schYear]").val() + num00($obj.find("select[name=schMonth]").val());
	}
	$.post("/erpweb/employee/empBusiSaveSalaryProc.apro", params, function(data){
		if(data.status == "success"){
			alert("급여 지급이 정상적으로 처리되었습니다.");
			if(func == undefined){
				
				// location.href="salaryBusi.apro";
				setCookieSecond("nowTransDt", $("#schDate1").val(),20);
				location.reload();
			}else
				eval(func)();
		}else{
			alert(data.msg);
		}
	},"json");
}

//기타소득 - 지급내역에서 지급일 또는 소득자명 선택시newEmployeeRetirementInput
function fn_getEtcSalaryDetail(seq, esSeq, dt){
	//params = "schSeq=" + seq + "&esSeq=" + esSeq;
	var params = {"schSeq":seq, "esSeq":esSeq, "provisionDt":dt};
	
	$.post("empEtcSalaryLoad.apro", params, function(data){
		if(data.status == "success"){
			if(data.data == undefined)
				alert("지급된 데이터가 없습니다.");
			else{
				var item = data.data;
				newEmployeeEtcInput(item, params);
			}
		}
	});
}

//기타소득자 지급 완료
function fn_saveEtcSalaryProc($obj, func){
	params = $obj.serialize();
	if($obj.find("select[name=schYear]").size()>0){
		params += "&workYm=" + $obj.find("select[name=schYear]").val() + num00($obj.find("select[name=schMonth]").val());
	}
	$.post("/erpweb/employee/empEtcSaveSalaryProc.apro", params, function(data){
		if(data.status == "success"){
			alert("급여 지급이 정상적으로 처리되었습니다.");
			if(func == undefined)
				location.href="salaryEtc.apro";
			else
				eval(func)();
		}else{
			alert(data.msg);
		}
	},"json");
}

//급여 내역 삭제
function fn_delSalary($obj, kind){
	var params = $obj.serialize();
	params += "&kind=" + kind;
	$.post("empDelSalaryProc.apro", params, function(data){
		if(data.status == "success"){
			alert("선택하신 급여내역이 정상적으로 삭제 처리되었습니다.");
			location.reload();
		}else{
			alert(data.msg);
		}
	},"json");
}

// 퇴직금에 대한 입사일, 퇴직일기준으로 근무일수계산
function fn_calcWorkDay(){
	var frmSalary = $("form[name=frmSalary]"); 
	var joinDt = frmSalary.find("input[name=joinDt]").val();
	var leaveDt = frmSalary.find("input[name=leaveDt]").val();
	var workDay = datediff(joinDt, leaveDt)+1;

	frmSalary.find("input[name=workDay]").val(workDay); // 근무일수
}

// 3개월 계산
// 기본급,기타수당 변경시 기간별 합계, 총 합계 업데이트 및 퇴직금 재계산함
function fn_calcMon3(){
	var $obj = $("#frmSalary");
	var mon3SalaryTotal=mon3SudangTotal=mon3SumTotal = 0;
	$obj.find("input[name=mon3Salary]").each(function(index){		
		var mon3Salary = removeComma($(this).val())*1;
		var mon3Sudang = removeComma($obj.find("input[name=mon3Sudang]").eq(index).val())*1;
		$obj.find("input[name=mon3Total]").eq(index).val(setComma(mon3Salary+mon3Sudang));
		
		// 하단 누적 합계
		mon3SalaryTotal += mon3Salary;
		mon3SudangTotal += mon3Sudang;
		mon3SumTotal += mon3Salary+mon3Sudang;
	});
	
	$obj.find("input[name=mon3SalaryTotal]").val(setComma(mon3SalaryTotal));
	$obj.find("input[name=mon3SudangTotal]").val(setComma(mon3SudangTotal));
	$obj.find("input[name=mon3SumTotal]").val(setComma(mon3SumTotal));	
	
	fn_reCalcRetirement();
}

// 1년간 상여금
// 기본급,기타수당 변경시 합계 업데이트 및 퇴직금 재계산함
function fn_calcYear1(){
	var $obj = $("#frmSalary");
	var year1Salary = removeComma($obj.find("input[name=year1Salary]").val())*1;
	var year1Sudang = removeComma($obj.find("input[name=year1Sudang]").val())*1;
	$obj.find("input[name=year1Total]").val(setComma(year1Salary+year1Sudang));
	
	fn_reCalcRetirement();
}

// 퇴직금 재계산
function fn_reCalcRetirement(){
	var $obj = $("#frmSalary");
	// 1일 평균임금 : (급여합계 + ((1년간상여총액 + 년차수당) * 3개월총일수/365)) / 3개월총일수
	// 퇴직금 계산(1일평균 및 통상임금중 큰 금액*822(근속+가산근속)*30일/365일)
	var mon3 = removeComma($obj.find("input[name=mon3SumTotal]").val())*1; // 3개월간
	var year1 = removeComma($obj.find("input[name=year1Total]").val())*1; // 1년간	
	var sudang = removeComma($obj.find("input[name=sudang]").val())*1; // 년차수당
	var totalCnt = removeComma($obj.find("input[name=mon3CntTotal]").val())*1; // 3개월총일수
	var worktimeAll = removeComma($obj.find("input[name=workDay]").val())*1; // 근무일수
	var gagam = $obj.find("input[name=gagam]:checked").val(); // 가감여부
	var gunsokDay = (gagam == undefined) ? 0 : removeComma($obj.find("input[name=gunsokDay]").val())*1; // 근속일수
	var tongSalary = removeComma($obj.find("input[name=tongSalary]").val())*1; // 통상임금
		
	var avgSalary = Math.round((mon3 + ((year1+sudang)*totalCnt/365.0))/totalCnt); // 평균임금
	
	if(tongSalary>avgSalary) avgSalary = tongSalary;
	var salaryLeave = Math.round(avgSalary*(worktimeAll+gunsokDay)*30/365.0); // 퇴직금
	
	var soduk = calcRetirementSoduk($obj, salaryLeave);

	var realPrice = salaryLeave-soduk; // 실지급액
	
	$obj.find("input[name=avgSalary]").val(setComma(avgSalary)); // 평균임금
	$obj.find("input[name=leavePrice],input[name=payPrice]").val(setComma(salaryLeave)); // 퇴직금,지급액
	$obj.find("input[name=realPrice]").val(setComma(realPrice)); // 실지급액
	
}

// 퇴직소득세 계산
function calcRetirementSoduk($obj, salaryLeave){
	var joinDt = $obj.find("input[name=joinDt]").val();
	var leaveDt = $obj.find("input[name=leaveDt]").val();
	var soduk1 = fn_keonGongYear(salaryLeave, joinDt, leaveDt);

	var soduk2 = Math.round(soduk1*0.1);  // 퇴직소득지방소득세
	var etcGong = removeComma($obj.find("input[name=etcGong]").val())*1; // 기타공제액

	$obj.find("input[name=soduk1]").val(setComma(soduk1));
	$obj.find("input[name=soduk2]").val(setComma(soduk2));	

	return soduk1+soduk2+etcGong;
}

/* 퇴직소득세
 * 정률공제 = 퇴직금*0.4
      과세표준 = 퇴직금-정률공제-근속년수공제(년수에 따라 다름)
      소득세 = 과세표준/근속년수*0.06(세율)*근속년수
 */
function fn_keonGongYear(salary, sdate, edate){
	var jungryul = Math.round(salary*0.4); // 정률공제
	var gongYear = 0; // 근속년수공제
	var gase = 0; // 과세표준(전체)
	var gase2012; // 2012년도 과세표준(2012이전 근속기간의 과세표준)
	var gase2013; // 2013년도 과세표준(2012이전 근속기간의 과세표준)
	var soduk = 0; // 소득세
	var totalYear=0; // 총근속년도
	var year2012=0; // 2012년이전 근속년도
	var year2013=0; // 2013년우후 근속년도(총근속년도-2012년이전근속년도)

	// 근속년수 계산
	var workYear = fn_calcWorkDay2012After(sdate, edate);
	totalYear = workYear["totalYear"];
	year2012 = workYear["totalYear2012"];
	year2013 = workYear["totalYear2013"];
	
	// 근속년수공제
	if(totalYear<=5){
		gongYear = 300000*totalYear;
	}else if(totalYear>5 && totalYear<=10){
		gongYear = 1500000+500000*(totalYear-5);
	}else if(totalYear>10 && totalYear<=20){
		gongYear = 4000000+800000*(totalYear-10);
	}else if(totalYear>20){
		gongYear = 12000000+1200000*(totalYear-20);
	}

	// 과세표준
	gase = salary-jungryul-gongYear;
	gase2012 = Math.round(gase*(year2012*1.0/totalYear));
	gase2013 = Math.round(gase*(year2013*1.0/totalYear));
	soduk = fn_gaseSeyul(gase2012) + fn_gaseSeyul(gase2013); // 소득세

	if(soduk<0) soduk=0;
	
	return soduk;
}

// 과세표준에 해당하는 세율에 맞는 소득세 계산
function fn_gaseSeyul(gase){
	var soduk = 0;

	// 소득세율표
	if(gase<=12000000){
		soduk = gase*0.06;
	}else if(gase<=46000000){
		soduk = gase*0.15-1080000;
	}else if(gase<=88000000){
		soduk = gase*0.24-5220000;
	}else if(gase<=300000000){
		soduk = gase*0.35-14900000;
	}else if(gase>300000000){
		soduk = gase*0.38-23900000;
	}
	return Math.round(soduk);
}

// 2012년도 이전과 2013년도 이후 근속년수 계산
function fn_calcWorkDay2012After(sdate, edate){
	var syear=sdate.substring(0,4); 
	var eyear=edate.substring(0,4);
	var totalYear = 0; // 총근속년수
	var totalDay = 0; // 총근속일자
	var totalYear2012 = 0; // 2012이전 근속년수
	var totalDay2012 = 0; // 2012이전 근속일자
	var totalYear2013 = 0; // 2013이후 근속년수

	/* ## 총근속년수 계산 */
	totalDay = datediff(sdate, edate)+1;
	totalYear = fn_yundalWorkDay(syear, eyear, totalDay);
	
	/* ## 2013이후 퇴직시 2012이전 근속년수 계산 */
	if(eyear>2012){
		totalDay2012 = datediff(sdate, "2012-12-31")+1;
		totalYear2012 = fn_yundalWorkDay(syear, 2013, totalDay2012);
		totalYear2013 = totalYear - totalYear2012; // 2013이후 근속년수는 총근무년수-2012이전근무년수
	}
	var workYear = {"totalYear":totalYear, "totalYear2012":totalYear2012, "totalYear2013":totalYear2013};
	return workYear;
}

// 윤달계산후 근속년수 조회(totDay-근속일자)
function fn_yundalWorkDay(syear, eyear, totDay){
	var totalYear = 0; // 근속년수
	var totalRemain = 0; // 근속년수 제외한 나머지 일자
	var yun = 0; // 해당년도 사이의 윤달 누적치
	
	for(var i=syear; i<=eyear; i++){
		if((syear%4==0 && syear%100!=0) || syear%400==0){
			yun++;
		}
	}
	totalYear = Math.floor(totDay/365);
	totalRemain = totDay%365-yun;

	// 윤년포함하여 나머지가 있을경우 1년증가
	if(totalRemain>0)
		totalYear++;  
	
	return totalYear;
}

//퇴직금 계산 
function fn_calcEmployeeRetirement(empSeq, rpSeq ,name, payDt){
	var $obj = $("#frmSalary");
	var params = "";
	if(rpSeq != undefined)
		params = "seq=" + empSeq + "&rpSeq=" + rpSeq;
	else 
		params = $obj.serialize();
	
	$.post("/erpweb/employee/retirementPayCalc.apro", params, function(data){
		if(data.status == "success"){
			var totalCnt = data.totalCnt;
			if(totalCnt==0)
				alert("지급된 데이터가 없습니다.");
			else{
				var mon3Cnt=mon3Salary=mon3Sudang=0;
				$("#contEmployeeRetirementDetail").show();
				if(typeof name !="undefined"){
					$("#employeeSalaryComplete").show();
					$("#completeEmployeeNm").text("[" + name + "] " + payDt + "일 ");
				}
				
				var item = data.list;
				var realPrice = 0;
				$obj.find("input[name=etcGong]").val("0");
				$("#contMon3").html(""); // 초기화
				for(var i=0; i<totalCnt; i++){
					if(item[i].KIND == "1"){ // 퇴직전 3개월전 급여
						var mon3 =  '<tr>\
										<td><input name="mon3Sdate" class="w70 vm ar bg_no border_none" type="text" value="{0}" readonly="readonly"> ~ <input name="mon3Edate" class="w70 vm ar bg_no border_none" type="text" value="{1}" readonly="readonly"></td>\
										<td><input name="mon3Cnt" class="w70 vm ar bg_no border_none" type="text" value="{2}" readonly="readonly">일</td>\
										<td><input name="mon3Salary" class="w80p vm ar bg_no border_none" type="text" value="{3}" inputType="comma" fieldname="기본급" onchange="fn_calcMon3()"> 원</td>\
										<td><input name="mon3Sudang" class="w80p vm ar bg_no border_none" type="text" value="{4}" inputType="comma" fieldname="기타수당" onchange="fn_calcMon3()"> 원</td>\
										<td class="last"><input name="mon3Total" class="w80p vm ar bg_no border_none" type="text" value="{5}" readonly="readonly"> 원</td>\
									 </tr>';
						mon3 = mon3.replace("{0}", convertDate(item[i].COLS1));
						mon3 = mon3.replace("{1}", convertDate(item[i].COLS2));
						mon3 = mon3.replace("{2}", setComma(item[i].COLS3));
						mon3 = mon3.replace("{3}", setComma(item[i].COLS4));
						mon3 = mon3.replace("{4}", setComma(item[i].COLS5));
						mon3 = mon3.replace("{5}", setComma(item[i].COLS4*1+item[i].COLS5*1));
						mon3Cnt += item[i].COLS3*1;
						mon3Salary += item[i].COLS4*1;
						mon3Sudang += item[i].COLS5*1;
						$("#contMon3").append(mon3);
						
					}else if(item[i].KIND == "2"){ // 퇴직전 1년간 상여금
						$obj.find("input[name=year1Sdate]").val(convertDate(item[i].COLS1));
						$obj.find("input[name=year1Edate]").val(convertDate(item[i].COLS2));
						$obj.find("input[name=year1Cnt]").val(setComma(item[i].COLS3));
						$obj.find("input[name=year1Salary]").val(setComma(item[i].COLS4));
						$obj.find("input[name=year1Sudang]").val(setComma(item[i].COLS5));
						$obj.find("input[name=year1Total]").val(setComma(item[i].COLS4*1+item[i].COLS5*1));
						
					}else if(item[i].KIND == "3"){ // 평균,통상,퇴직금
						$obj.find("input[name=avgSalary]").val(setComma(item[i].COLS1));
						$obj.find("input[name=tongSalary]").val(setComma(item[i].COLS2));
						$obj.find("input[name=leavePrice]").val(setComma(item[i].COLS3));
						$obj.find("input[name=payPrice]").val(setComma(item[i].COLS3));
						
						var soduk = 0;
						if(item[i].COLS4 != null){
							$obj.find("input[name=soduk1]").val(setComma(item[i].COLS4));
							$obj.find("input[name=soduk2]").val(setComma(item[i].COLS5));
							soduk = item[i].COLS4*1+item[i].COLS5*1;
						}else{
							soduk = calcRetirementSoduk($obj, item[i].COLS3); // 소득세
						}  
						realPrice = item[i].COLS3-soduk;
						//$obj.find("input[name=realPrice]").val(setComma(item[i].COLS3-soduk));						
					
					}else if(item[i].KIND == "4"){ // 기타1
						var cols5 = item[i].COLS4;
						var cols5_ar = cols5.split("||");
						$obj.find("input[name=joinDt]").val(convertDate(item[i].COLS1));
						$obj.find("input[name=leaveDt]").removeClass("date").off("focus").val(convertDate(item[i].COLS2));
						$obj.find("input[name=workDay]").val(setComma(item[i].COLS3));
						$obj.find("input[name=gagam][value="+cols5_ar[0]+"]").prop("checked", true);
						$obj.find("input[name=gunsokDay]").val(setComma(cols5_ar[1]));
						$obj.find("input[name=sudang]").val(setComma(item[i].COLS5));
						$obj.find("input").prop("readonly", true);
						
						$obj.find("[usekind=regist]").hide(); // 등록시 필요한 버튼 hide
						$("#contEmployeeRetirement").show();
						
					}else if(item[i].KIND == "5"){ // 기타2
						$obj.find("input[name=etcGong]").val(setComma(item[i].COLS1));
						realPrice -= item[i].COLS1;
					}					
				}
				$obj.find("input[name=realPrice]").val(setComma(realPrice));
				
				// 퇴직전3개월 급여
				$obj.find("input[name=mon3CntTotal]").val(setComma(mon3Cnt));
				$obj.find("input[name=mon3SalaryTotal]").val(setComma(mon3Salary));
				$obj.find("input[name=mon3SudangTotal]").val(setComma(mon3Sudang));
				$obj.find("input[name=mon3SumTotal]").val(setComma(mon3Salary+mon3Sudang));
				
			}
		}
	});
}	

// 퇴직금 지급완료
function fn_saveRetirementPayProc(func){
	var $obj = $("#frmSalary");
	var params = $obj.serialize();
	$.post("/erpweb/employee/retirementPayProc.apro", params, function(data){
		if(data.status == "success"){
			alert("퇴직금 지급이 정상적으로 처리되었습니다.");
			if(func == undefined)
				location.href="retirementPay.apro";
			else
				eval(func)();
		}else{
			alert(data.msg);
		}
	},"json");
}

//퇴직금 지급 내역 삭제
function fn_delRetirementPay($obj){
	var params = $obj.serialize();
	$.post("empDelRetirementProc.apro", params, function(data){
		if(data.status == "success"){
			alert("선택하신 지급여내역이 정상적으로 삭제 처리되었습니다.");
			location.reload();
		}else{
			alert(data.msg);
		}
	},"json");
}

//연말정산 가능직원조회
function getYeonmalEmp(){
	var params = $("#frmSearch").serialize();
	$.post("jungsanEmp.apro",params,function(data){
		if(data.status == "success"){
			var totalCnt = parseInt(data.totalCnt);
			var empSeq = $("#empSeq"); 
			empSeq.find("option:gt(0)").remove();
			
			if(totalCnt != "0"){
				for(var i=0; i<data.list.length; i++){
					var seq = data.list[i].seq;
					var name = data.list[i].name;
					empSeq.append('<option value="'+seq+'">'+name+'</option>');
				}
			}
		}else{
			
		}
	});
}

//선택년도+직원에 맞는 연말데이터 조회
function fn_searchYeonmalEmp(refresh){
	var $obj = $("#frmSearch");
	var bChk = $.validate($obj);
	
	if(bChk == true){
		$obj.find("input[name=refresh]").val(refresh);
		var params = $obj.serialize();
		$.post("jungsanEmpData.apro", params, function(data){
			if(data.status == "success"){
				var totalCnt = parseInt(data.totalCnt);
				var info = data.info;
				var family = data.list;
				var dest = $("#bodyTr"); // dest
				var src = $("#trFamily").find("tr"); // src
				
				// 지급내역갱신버튼
				$("#btnRefresh").show();
				$("#btnPrint").show();
				$("#lblinfo").hide();
				
				// 지급내역
				if(info!=null){
					var name = info.name;
					var joinDt = convertDate(info.joinDt);
					var payMonth = info.payMonth;
					var pay1 = setComma(info.pay1), pay2 = setComma(info.pay2), pay3 = setComma(info.pay3), pay4 = setComma(info.pay4), pay5 = setComma(info.pay5);
					var gp1 = setComma(info.gp1), gp2 = setComma(info.gp2), gp3 = setComma(info.gp3), gp4 = setComma(info.gp4), gp5 = setComma(info.gp5);
					var creId = info.creId, creDate = info.creDate;
					var objName = $("#name input"); 
					var objGong = $("#gong input");
					
					objName.eq(0).val(name);
					objName.eq(1).val("("+info.kindNm+")");
					objName.eq(2).val(joinDt);
					objName.eq(3).val(payMonth);
					objName.eq(4).val(pay1); objName.eq(5).val(pay2); objName.eq(6).val(pay3); objName.eq(7).val(pay4); objName.eq(8).val(pay5);					
					objGong.eq(0).val(gp1); objGong.eq(1).val(gp2); objGong.eq(2).val(gp3); objGong.eq(3).val(gp4); objGong.eq(4).val(gp5);
					
					if(creDate!=null)
						$("#lblinfo").html("&nbsp;&nbsp;( ※ " + creDate + " 에 저장이 완료되었습니다. )").show();
										
					// 급여만 가져올경우 부양가족 갱신안함
					if(refresh=="N"){
						dest.html("");
						
						$("#frmSave input[name=seq]").val(info.ySeq);
						
						// 부양가족 출력
						if(totalCnt>0){
							for(var i=0; i<family.length; i++){
								var srcCopy = src.clone();
								var relationCd = family[i].RELATION_CD;
								var name = family[i].NAME;
								var identNo = family[i].IDENT_NO;
								var foreignerYn = family[i].FOREIGNER_YN;
								var basicYn = family[i].BASIC_YN;
								var sedaeYn = family[i].SEDAE_YN;
								var buYn = family[i].BU_YN;
								var jangYn = family[i].JANG_YN;
								var kyungYn = family[i].KYUNG_YN;
								var sixYn = family[i].SIX_YN;
								var chulsanYn = family[i].CHULSAN_YN;
								var dajaYn = family[i].DAJA_YN;
								/*
								switch(relationCd){
								case "REL1": // 배우자
									relationCd = "3";
									break;
								case "REL2": case "REL3": // 아들,딸
									relationCd = "4";
									break;
								case "REL4": case "REL5": // 부모
									relationCd = "1";
									break;
								case "REL6": case "REL7": case "REL8": case "REL9": // 장인,장모,시아버지,시어머니
									relationCd = "2";
									break;
								}
								*/
	
								srcCopy.find("input[name=fname]").val(name);
								srcCopy.find("input[name=identNo]").val(identNo);
								srcCopy.find("input[name=basicYn]").prop("checked",basicYn=="Y");
								srcCopy.find("input[name=sedaeYn]").prop("checked",sedaeYn=="Y");
								srcCopy.find("input[name=buYn]").prop("checked",buYn=="Y");
								srcCopy.find("input[name=jangYn]").prop("checked",jangYn=="Y");
								srcCopy.find("input[name=kyungYn]").prop("checked",kyungYn=="Y");
								srcCopy.find("input[name=sixYn]").prop("checked",sixYn=="Y");
								srcCopy.find("input[name=chulsanYn]").prop("checked",chulsanYn=="Y");
								srcCopy.find("input[name=dajaYn]").prop("checked",dajaYn=="Y");
								srcCopy.find("select[name=foreignerYn] option[value="+foreignerYn+"]").attr("selected","selected"); // value지정 또는 prop으로 seleted할경우 clone할때 selected항목들 정상적으로 반영안됨... 
								srcCopy.find("select[name=relationCd] option[value="+relationCd+"]").attr("selected","selected");
								
								dest.append(srcCopy);
								
								// 본인은 삭제 못하도록
								if(i==0){
									srcCopy.find("input,select").prop("disabled",true);
									srcCopy.find("input[name=buYn],input[name=jangYn],input[name=kyungYn]").prop("disabled",false);
								}else{ // 본인이 아닐경우 관계코드 본인삭제
									srcCopy.find("select[name=relationCd] option:eq(1)").remove()
									srcCopy.find("input[name=buYn]").prop("disabled","true");
								}
								
								// 부양가족 공제금액 계산
								fn_calcAllYeonmal($("#bodyTr"));
							}
						}
					}
				}else{
					alert("검색된 대상에 대한 지급내역이 없습니다.\n다시 검색해주세요.");
				}
				
			}else{
				alert(data.msg);
			}
		},"json");
	}
}

//연말데이터 계산
function fn_calcYeonmal($obj, inputName){
	var foot = $("#footTr");
	var input = $obj.find("input[name="+inputName+"]:checked");
	var target = foot.find("input[name="+inputName+"Sum]");	
	var total = 0; // 총합
	var incArray = {"basicYn":1500000, "buYn":500000, "jangYn":2000000, "kyungYn":1000000, "sixYn":1000000, "chulsanYn":2000000, "dajaYn":2000000};
	var cnt=0;
	input.each(function(){
		if(inputName=="dajaYn" && cnt<2){ // 다자녀의경우 1명은 공제없고, 2명일때 100만공제 3명부터는 200만씩공제
			total += 1000000*cnt;
		}else
			total += incArray[inputName];
		cnt++;
	});
	target.val(setComma(total));
}

//연말테이터 전체 재계산
function fn_calcAllYeonmal($obj){	
	var inputName = ["basicYn","sedaeYn","buYn","jangYn","kyungYn","sixYn","chulsanYn","dajaYn"];
	for(var j=0; j<inputName.length; j++)
		fn_calcYeonmal($obj, inputName[j]);	
}

//연말정산정보 저장
function fn_yeonmal_save(){
	var frm = $("#frmSave");
	var bChk = $.validate(frm);
	
	if(bChk == true){
		if(confirm("입력하신 정보로 저장하시겠습니까?")){
			var yyyy=$("#frmSearch select[name=schYear]").val();
			var empSeq=$("#frmSearch select[name=empSeq]").val();
			frm.find("input[name=familyData]").each(function(idx){
				var data = "";
				data=frm.find("select[name=relationCd]").eq(idx).val();
				data+="**"+frm.find("input[name=fname]").eq(idx).val();
				data+="**"+frm.find("select[name=foreignerYn]").eq(idx).val();
				data+="**"+frm.find("input[name=identNo]").eq(idx).val();
				data+="**"+(frm.find("input[name=basicYn]").eq(idx).is(":checked")?"Y":"N");
				data+="**"+(frm.find("input[name=sedaeYn]").eq(idx).is(":checked")?"Y":"N");
				data+="**"+(frm.find("input[name=buYn]").eq(idx).is(":checked")?"Y":"N");
				data+="**"+(frm.find("input[name=jangYn]").eq(idx).is(":checked")?"Y":"N");
				data+="**"+(frm.find("input[name=kyungYn]").eq(idx).is(":checked")?"Y":"N");
				data+="**"+(frm.find("input[name=sixYn]").eq(idx).is(":checked")?"Y":"N");
				data+="**"+(frm.find("input[name=chulsanYn]").eq(idx).is(":checked")?"Y":"N");
				data+="**"+(frm.find("input[name=dajaYn]").eq(idx).is(":checked")?"Y":"N");
				$(this).val(data);
			});
			frm.find("input[name=yyyy]").val(yyyy);
			frm.find("input[name=empSeq]").val(empSeq);
			frm.find("input,select").prop("disabled",false);

			params = frm.serialize();
			$.post("jungsanSave.apro", params, function(data){
				if(data.status == "success"){
					alert("정상적으로 저장되었습니다.");
					location.href="jungsan.apro";
				}else{
					alert(data.msg);
				}
			},"json");
		}
	}
}

//사업소득자 입력박스 생성
function newEmployeeEtcInput(data, params){
	
	var price=exemptionPrice=salary=payMethod=readonly=soduk=jumin=empName=sodukPrice=cost=nong=disabled="", taxRate="", costRate="80";
	var costRate80=costRate90=costRate0=costRateN="";
	if(data != undefined){
		sodukPrice = setComma(data.sodukPrice);
		price = setComma(data.price);
		costRate = data.costRate;
		cost = setComma(data.cost);
		taxRate = setComma(data.taxRate);
		soduk = setComma(data.soduk);
		jumin = setComma(data.jumin);
		nong = setComma(data.nong);
		exemptionPrice = setComma(data.exemptionPrice);
		salary = setComma(data.salary);
		payMethod = data.payMethod;
		empName = data.empName;
		esSeq = data.esSeq;
		readonly = 'readonly';
		disabled = 'disabled';
		
		var provisionDt = params.provisionDt;
		var empName = "["+ empName + "] "+provisionDt.substring(0,4)+"년 " + provisionDt.substring(5,7) +"월";
		$("#frmSalary input[name=esSeq]").val(esSeq);
		$("#btnSaveExcel").show();
		$("#btnSaveSalary").hide();
	}else{
		$("#btnSaveExcel").hide();
		$("#btnSaveSalary").show();
		
		// 요율조회
		params = $("#frmSalary").serialize();
		$.post("/erpweb/employee/searchEmployeeRate.apro", params, function(data){
			if(data.status == "success" && data.info != null){
				var rate = data.info.rate;
				var bigo = data.info.bigo;				
				$("#taxRate").val(rate);			
				$("#taxRate").attr("taxRate", rate);
				
				if(bigo != null) $("#sodukPrice").attr("bigo", bigo);
			}else{		
				$("#taxRate").val("20");
				$("#taxRate").attr("taxRate", "20");
			}
		},"json");
	}
	
	if(costRate=="80"){
		costRate80 = "selected";
	}else if(costRate=="90"){
		costRate90 = "selected";
	}else if(costRate=="0"){
		costRate0 = "selected";
	}else{
		costRateN = "selected";
	}
	
	var tempInput = '<tr><td>{0}</td><td>{1}{2}</td><td>{3}</td><td>{4}</td><td>{5}</td><td>{6}</td><td>{7}</td><td>{8}</td><td class="last">{9}</td></tr>';
	
	tempInput = tempInput.replace('{0}','<input name="payPrice" class="w80p vm ar b ' + readonly + '" id="payPrice" value="'+ price + '" ' + readonly + ' inputType="comma" fieldname="지급총액" maxlength="11" type="text"> 원');
	tempInput = tempInput.replace('{1}','<select name="costRate" class="w25p vm" id="costRate"' + disabled + '><option value="80" ' + costRate80 + '>80%<option value="90" ' + costRate90 + '>90%<option value="0" ' + costRate0 + '>0%<option value="" ' + costRateN + '>수동</select> ');
	tempInput = tempInput.replace('{2}','<input name="cost" class="w60p vm ar b readonly" id="cost" value="'+ cost + '" type="text" maxlength="10" readonly inputType="comma" fieldname="필요경비"> 원');
	tempInput = tempInput.replace('{3}','<input name="sodukPrice" class="w80p vm ar b readonly" id="sodukPrice" value="'+ sodukPrice + '" ' + readonly + ' inputType="comma" fieldname="소득금액" maxlength="11" type="text" readonly> 원');
	tempInput = tempInput.replace('{4}','<input name="taxRate" taxRate="' + taxRate + '" class="w80p vm ar b readonly" id="taxRate" type="text" value="'+ taxRate + '" readonly maxlength="5" inputType="float" fieldname="세율"> ');
	tempInput = tempInput.replace('{5}','<input name="soduk" class="w80p vm ar b ' + readonly + '" id="soduk" value="'+ soduk + '" type="text" maxlength="11" ' + readonly + ' inputType="comma" fieldname="소득세"> 원');
	tempInput = tempInput.replace('{6}','<input name="jumin" class="w80p vm ar b ' + readonly + '" id="jumin" value="'+ jumin + '" type="text" maxlength="11" ' + readonly + ' inputType="comma" fieldname="주민세"> 원');
	tempInput = tempInput.replace('{7}','<input name="nong" class="w80p vm ar b readonly" id="nong" value="'+ nong + '" type="text" maxlength="10" readonly inputType="comma" fieldname="농어촌특별세"> 원');
	tempInput = tempInput.replace('{8}','<input name="gongPrice" class="w80p vm ar b readonly" id="gongPrice" value="'+ exemptionPrice + '" type="text" readonly="readonly"> 원');
	tempInput = tempInput.replace('{9}','<input name=payTotal class="w80p vm ar b readonly" id="payTotal" value="'+ salary + '" type="text" readonly="readonly"> 원');

	if(payMethod!="")
		$("#payMethod option[value=" + payMethod + "]").attr("selected", "selected");

	$("#contEmployeeSalary").html(tempInput);
	$("#contEmployeeSalaryDiv1").show();	
	$("#employeeSalaryComplete").show();
	$("#completeEmployeeNm").text(empName);
}


/* ######################################## 리스트 ########################################### */
// 공통
var pageBlock = "10"; // 최대 페이지 수
var params = "";
// 공통

// 직원정보 리스트
function loadEmployeeList(data){
	if(data.status == "success"){
		var page = parseInt(data.page);
		var totalCnt = parseInt(data.totalCnt);
		var totalPage = parseInt(data.totalPage);
		var rowsPerPage = parseInt(data.rowsPerPage);
		var rowData = "";
		if(totalCnt == "0"){
			rowData = '<tr><td colspan="11">등록된 직원이 없습니다.</td></tr>';
		}else{
			for(var i=0; i<data.list.length; i++){
				var seq = data.list[i].seq;
				var empNo = data.list[i].empNo;
				var name = data.list[i].name;
				var birthday = data.list[i].birthday;
				var foreignerYn = data.list[i].foreignerYn;
				var kindNm = data.list[i].kindNm;
				var kind = data.list[i].kind;
				var joinDt = data.list[i].joinDt;
			//	var salaryType = data.list[i].salaryType;
				var workTime = data.list[i].workTime;
				var salaryDay = data.list[i].salaryDay;
				var status = data.list[i].status;
				var rnum = Number(totalCnt) -Number( data.list[i].rnum)+1;
				var leaveDt = data.list[i].leaveDt;
				var url = "";
				if(kind == "EK_GI" || kind == "EK_ETC")
					url = "empEtcSave.apro?seq=" + seq;
				else
					url = "empSave.apro?seq=" + seq;
						
				rowData += '<tr><td>' + rnum + '</td><td>' + empNo + '</td><td><a class="link_text" href="' + url + '">' + name + '</a></td><td>' + birthday + '</td><td>' + foreignerYn 
					   	 + '</td><td>' + kindNm + '</td></td><td>' + status + '</td><td>' + joinDt + '</td><td>' + leaveDt + '</td><td>' + workTime + '</td><td class="last">' + salaryDay + '</td></tr>'; //<td class="last"><a href="#" class="btnStyle5"><span>인쇄</span></a></td>
			}

			paging($("#boardList").find(".contPage"),totalCnt,rowsPerPage,totalPage,pageBlock,page);
		}
		
		// 리스트 갱신
		$("#boardList").find(".contList").html(rowData);
		
	}else{
		alert(data.msg);  
	}
}

//직원 급여내역 리스트(정규직/일용직)
function loadEmployeeSalaryList(data){
	if(data.status == "success"){
		var page = parseInt(data.page);
		var totalCnt = parseInt(data.totalCnt);
		var totalPage = parseInt(data.totalPage);
		var rowsPerPage = parseInt(data.rowsPerPage);
		//var kind = parseInt(data.kind);
		var kind = $("#frmSearchList input[name=kind]").val();
		var rowData = "";

		if(totalCnt == "0"){
			if(kind=="EK_IL")
				rowData = '<tr><td colspan="9" class="last">지급된 내역이 없습니다.</td></tr>';
			else
				rowData = '<tr><td colspan="8" class="last">지급된 내역이 없습니다.</td></tr>';
			
			$("#divBtnDelete").hide();
		}else{
			$("#divBtnDelete").show();
			for(var i=0; i<data.list.length; i++){
				var empSeq = data.list[i].seq;
				var seq = data.list[i].esSeq;
				var provisionDt = data.list[i].provisionDt;
				var workYM = data.list[i].workYM;
				var name = data.list[i].name;
				var price = data.list[i].price;
				var gongPrice = data.list[i].exemptionPrice;
				var salary = data.list[i].salary;
				var status = data.list[i].status;
				var paymentYn = data.list[i].paymentYn;
				var kind = data.list[i].kind;
				var workDay = data.list[i].workDay;
				var magamStatus = data.list[i].magamStatus;
				var url = "javascript:fn_getEmployeeSalaryDetail('" + empSeq + "','" + workYM.replace("-","") + "','" + kind + "');";
			
				// 지급이 아닐경우 지급일 미지급으로 표기
				if(paymentYn == "N")
					provisionDt = "임시저장";
				else if(provisionDt == "")
					provisionDt = "미지급";
				
				
				if(status == "Y") {
					statusClass = 'class="end_bg"';
					statusText = "퇴직";
				} else {
					statusClass = '';
					statusText = "재직";
				}
				
				var checkBox = '';
				if(magamStatus=="N"){ // 마감아니면
					checkBox = '<input type="checkBox" id="chk" name="chk" value="' + seq + '" class="checkBox">';					
				}else{
					checkBox = "마감";
				}

				rowData += '<tr '+ statusClass +'><td>' + checkBox + '</td><td>' + provisionDt + '</td><td><a class="link_text" href="' + url + '">' + workYM + '</a></td><td>' + statusText + '</td><td><a class="link_text" href="' + url + '">' + name + '</a></td><td class="ar">' + setComma(price) + '</td><td class="ar">' + setComma(gongPrice) + "</td>";
				
				if(kind=="EK_IL")
					rowData += '<td class="ar">' + setComma(salary) + '</td><td class="last ar">' + workDay + '</td></tr>';
				else
					rowData += '<td class="last ar">' + setComma(salary) + '</td></tr>'
			}

			paging($("#boardList").find(".contPage"),totalCnt,rowsPerPage,totalPage,pageBlock,page);
		}
		
		// 리스트 갱신
		$("#boardList").find(".contList").html(rowData);
		
	}else{
		alert(data.msg);  
	}
}

// 일용직 공제계산
function fn_calcEmployeeILGong(){
	
}

// 일용직 지급 방법 변경
function changeSalKind(val){
	var flag = false;
	if(val=="B") // 일급시 지급액 활성화, 근무시간 비활성화 
		flag = true;

	$("input[name=workHour], input[name=workHourPlus]").prop("readonly", flag).css("background", (flag==false) ? "#fff" : "#eee" );
	$("input[name=workSalary], input[name=workSalaryPlus]").prop("readonly", !flag).css("background", (flag==false) ? "#eee" : "#fff" );
}

//사업소득자 지급내역 리스트
function loadBusiSalaryList(data){
	if(data.status == "success"){
		var page = parseInt(data.page);
		var totalCnt = parseInt(data.totalCnt);
		var totalPage = parseInt(data.totalPage);
		var rowsPerPage = parseInt(data.rowsPerPage);
		var rowData = "";
		if(totalCnt == "0"){
			rowData = '<tr><td colspan="6">지급된 내역이 없습니다.</td></tr>';
			$("#divBtnDelete").hide();
		}else{
			$("#divBtnDelete").show();
			for(var i=0; i<data.list.length; i++){
				var empSeq = data.list[i].seq;
				var seq = data.list[i].esSeq;
				var provisionDt = data.list[i].provisionDt;
				var workYm = data.list[i].workYM;
				var name = data.list[i].name;
				var price = data.list[i].price;
				var gongPrice = data.list[i].exemptionPrice;
				var salary = data.list[i].salary;
				var magamStatus = data.list[i].magamStatus;
				var url = "javascript:fn_getBusiSalaryDetail('" + empSeq + "','" + seq + "','" + provisionDt + "');";
				
				var checkBox = '';
				if(magamStatus=="N"){ // 마감아니면
					checkBox = '<input type="checkBox" id="chk" name="chk" value="' + seq + '" class="checkBox">';					
				}else{
					checkBox = "마감";
				}

				if(provisionDt == ""){
					provisionDt = "미지급";
				}
				
				rowData += '<tr><td>' + checkBox + '</td><td>' + provisionDt + '</td><td>' + workYm + '</td><td><a class="link_text" href="' + url + '">' + name + '</a></td><td class="ar">' + setComma(price) + '</td><td class="ar">' + setComma(gongPrice) + '</td><td class="last ar">' + setComma(salary) + '</td></tr>';
			}

			paging($("#boardList").find(".contPage"),totalCnt,rowsPerPage,totalPage,pageBlock,page);
		}
		
		// 리스트 갱신
		$("#boardList").find(".contList").html(rowData);
		
	}else{
		alert(data.msg);  
	}
}


//퇴직금 지급내역 리스트
function loadEmployeeRetirementList(data){
	if(data.status == "success"){
		var page = parseInt(data.page);
		var totalCnt = parseInt(data.totalCnt);
		var totalPage = parseInt(data.totalPage);
		var rowsPerPage = parseInt(data.rowsPerPage);
		var rowData = "";
		if(totalCnt == "0"){
			rowData = '<tr><td colspan="8">지급된 내역이 없습니다.</td></tr>';
			$("#divBtnDelete").hide();
		}else{
			$("#divBtnDelete").show();
			for(var i=0; i<data.list.length; i++){
				var empSeq = data.list[i].seq;
				var rpSeq = data.list[i].rpSeq;
				var payDt = data.list[i].payDt;
				var joinDt = data.list[i].joinDt;
				var leaveDt = data.list[i].leaveDt;
				var name = data.list[i].name;
				var payPrice = data.list[i].payPrice;
				var gongPrice = data.list[i].gongPrice;
				var realPrice = data.list[i].realPrice;
				var magamStatus = data.list[i].magamStatus;
				var url = "javascript:fn_calcEmployeeRetirement('" + empSeq + "','" + rpSeq + "','" + name + "','" + payDt + "');";		
				var name2 = name.substring(0,name.length-1) + "*"; 	
				
				var checkBox = '';
				if(magamStatus=="N"){ // 마감아니면
					checkBox = '<input type="checkBox" id="chk" name="chk" value="' + rpSeq + '" class="checkBox">';						
				}else{
					checkBox = "마감";				
				}

				if(payDt == ""){
					payDt = "미지급";
				}
			
				rowData += '<tr><td>' + checkBox + '</td><td>' + payDt + '</td><td><a class="link_text" href="' + url + '">' + name2 + '</a></td><td>'+joinDt+'</td><td>'+leaveDt+'</td><td class="ar">' + setComma(payPrice) + '</td><td class="ar">' + setComma(gongPrice) + '</td><td class="last ar">' + setComma(realPrice) + '</td></tr>';
			}

			paging($("#boardList").find(".contPage"),totalCnt,rowsPerPage,totalPage,pageBlock,page);
		}
		
		// 리스트 갱신
		$("#boardList").find(".contList").html(rowData);
		
	}else{
		alert(data.msg);  
	}
}


//4대보험신고 리스트
function loadInsurance4List(data){
	if(data.status == "success"){
		var totalCnt = parseInt(data.totalCnt);
		var rowData = "";
		var rowFootData = "";
		var pay1sum=pay2sum=pay3sum=pay4sum=pay5sum=pay6sum=0;
		
		$("#boardEmpty").hide();
		$("#boardList").show();
		if(totalCnt == "0"){
			rowData = '<tr><td colspan="12">지급된 내역이 없습니다.</td></tr>';
			$("#btnPrint").hide();
			$("#btnSaveExcelList").hide();
		}else{
			$("#btnPrint").show();
			$("#btnSaveExcelList").show();
			for(var i=0; i<data.list.length; i++){
				var num = data.list[i].num;
				var name = data.list[i].name;
				var empNo = data.list[i].empNo;
				var kindNm = data.list[i].kindNm;
				var joinDt = data.list[i].joinDt;
				var payMonth = data.list[i].payMonth;
				var pay1 = data.list[i].pay1;
				var pay2 = data.list[i].pay2;
				var pay3 = data.list[i].pay3;
				var pay4 = data.list[i].pay4;
				var pay5 = data.list[i].pay5;
				var pay6 = data.list[i].pay6;
				
				rowData += "<tr><td>"+num+"</td><td>"+empNo+"</td><td>"+name+"</td><td>"+convertDate(joinDt)+"</td><td>"+kindNm+"</td><td>"+payMonth+"</td><td class='ar'>"+setComma(pay1,0)+"</td>\
						  <td class='ar'>"+setComma(pay2,0)+"</td><td  class='ar'>"+setComma(pay3,0)+"</td><td class='ar'>"+setComma(pay4,0)+"</td><td class='ar'>"+setComma(pay5,0)+"</td><td class='ar'>"+setComma(pay6,0)+"</td></tr>";
				
				pay1sum+=pay1;	pay2sum+=pay2;	pay3sum+=pay3;	pay4sum+=pay4;	pay5sum+=pay5;	pay6sum+=pay6;
			}
			 
			rowFootData = "<tr><th>합계</th><th></th><th></th><th></th><th></th><th></th><th class='ar'>"+setComma(pay1sum,0)+"</th>\
			  <th class='ar'>"+setComma(pay2sum,0)+"</th><th class='ar'>"+setComma(pay3sum,0)+"</th><th class='ar'>"+setComma(pay4sum,0)+"</th><th class='ar'>"+setComma(pay5sum,0)+"</th><th class='ar'>"+setComma(pay6sum,0)+"</th></tr>";
			
		}
		
		// 리스트 갱신
		$("#boardList").find(".contList").html(rowData);
		$("#boardList").find(".footList").html(rowFootData);
		
	}else{
		alert(data.msg);  
	}
}

//기타소득자 지급내역 리스트
function loadEtcSalaryList(data){
	if(data.status == "success"){
		var page = parseInt(data.page);
		var totalCnt = parseInt(data.totalCnt);
		var totalPage = parseInt(data.totalPage);
		var rowsPerPage = parseInt(data.rowsPerPage);
		var rowData = "";
		if(totalCnt == "0"){
			rowData = '<tr><td colspan="7">지급된 내역이 없습니다.</td></tr>';
			$("#divBtnDelete").hide();
		}else{
			$("#divBtnDelete").show();
			for(var i=0; i<data.list.length; i++){
				var empSeq = data.list[i].seq;
				var seq = data.list[i].esSeq;
				var provisionDt = data.list[i].provisionDt;
				var workYm = data.list[i].workYM;
				var name = data.list[i].name;
				var price = data.list[i].price;
				var gongPrice = data.list[i].exemptionPrice;
				var salary = data.list[i].salary;
				var magamStatus = data.list[i].magamStatus;
				var url = "javascript:fn_getEtcSalaryDetail('" + empSeq + "','" + seq + "','" + provisionDt + "');";
				
				var checkBox = '';
				if(magamStatus=="N"){ // 마감아니면
					checkBox = '<input type="checkBox" id="chk" name="chk" value="' + seq + '" class="checkBox">';					
				}else{
					checkBox = "마감";
				}

				if(provisionDt == ""){
					provisionDt = "미지급";
				}
				
				rowData += '<tr><td>' + checkBox + '</td><td>' + provisionDt + '</td><td>' + workYm + '</td><td><a class="link_text" href="' + url + '">' + name + '</a></td><td class="ar">' + setComma(price) + '</td><td class="ar">' + setComma(gongPrice) + '</td><td class="last ar">' + setComma(salary) + '</td></tr>';
			}

			paging($("#boardList").find(".contPage"),totalCnt,rowsPerPage,totalPage,pageBlock,page);
		}
		
		// 리스트 갱신
		$("#boardList").find(".contList").html(rowData);
		
	}else{
		alert(data.msg);  
	}
}
