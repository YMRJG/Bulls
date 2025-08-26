/*
 * 예
 * auto = new AutoComplete($("#인풋id"), 리스트에 나타날 라벨필드명, 라벨클릭시 호출된 함수, 추가옵션);
 * 추가옵션 : .. 아래 함수 참고...
 * 라벨클릭시 선택된 항목에 대해 json으로 넘겨줌 (참고:/common/js/erp/financial.js - selectedTranNm함수)
 * viewType가 1일경우 검색없이 커서만 가도 하위로 리스트가 나타나는 타입, 2일경우 일반 재요청, 3일경우 거래처 입력을 통한 리스트가 나타나는 타입
 */

// 자동완성(요청형태)
$(document).ready(function(){	
	requestAutoComplete();
});

// 키입력시 서버 재요청
function requestAutoComplete(){	
	var keyupCnt=0, timeCnt=0;
	var delay = 300; // 키입력종료후 대기시간후 요청
	var page = location.href.indexOf("/erpweb");
	var urlMap = {"cust":"/erpweb/financial/getTransCustomerList.apro"
			  ,"only":"/erpweb/financial/getTransCustomerList.apro"
			  ,"emp":"/erpweb/financial/getTransCustomerList.apro"
			  ,"emp_in":"/erpweb/financial/getTransCustomerList.apro"
			  ,"jung":"/erpweb/financial/getTransCustomerList.apro"
			  ,"jung_in":"/erpweb/financial/getTransCustomerList.apro"
			  ,"il":"/erpweb/financial/getTransCustomerList.apro"
			  ,"gi":"/erpweb/financial/getTransCustomerList.apro"
			  ,"emp_etc":"/erpweb/financial/getTransCustomerList.apro"
			  ,"gaejung":(page==-1)?"/adminweb/transcode/getGaejung.apro" : "/erpweb/financial/getGaejung.apro"
			  ,"product":"/erpweb/financial/getTransProductList.apro"
			  ,"product_cust":"/erpweb/financial/getTransProductList.apro"
			  ,"product_detail":"/erpweb/financial/getTransProductList.apro"
			  ,"project":"/erpweb/financial/getTransProjectList.apro"				  
			  ,"transNmSearch":(page==-1)?"/adminweb/transcode/getTransNm.apro":"/erpweb/info/getTransNm.apro"
			  ,"transNmListSearch":"/erpweb/financial/getTransNmListSearch.apro"};
	//	  "product_cust":"/erpweb/financial/getTransProductList.apro" 추가 2014-04-29 //홍광표 상품 주요거래처 자동완성
	
	$("body").on("keyup", "input[apro-autocomplete]", function(e){
		var objInput = $(this);
		var kind = $(this).attr("apro-autocomplete");
		var field = $(this).attr("apro-field");
		var callback = $(this).attr("apro-callback");
		var lastSearchText = $(this).data("lastSearchText"); // 최종검색단어
		var emptySearch = $(this).attr('emptySearch');
		var addParam = objInput.data("param"); // 추가파라미터 : a=1&b=1
		var viewType = 3;
		//var viewType = $(this).attr("apro-viewType");
		//if(viewType == undefined) viewType = "2";

		if(kind!="off"){

			field = (field!=undefined) ? field : "NAME";		
			callback = (callback!=undefined) ? eval(callback) : objInput.data("apro-callback");
			
			if(callback==undefined) callback=null;

			switch(e.keyCode){
			case $.ui.keyCode.PAGE_UP:
			case $.ui.keyCode.PAGE_DOWN:
			case $.ui.keyCode.HOME:
			case $.ui.keyCode.END:
			case $.ui.keyCode.UP:
			case $.ui.keyCode.DOWN:
			case $.ui.keyCode.RIGHT:
			case $.ui.keyCode.LEFT:
			case $.ui.keyCode.ENTER: // 위 코드는 패스..
				break;
			default:
				var searchText = $.trim($(this).val());
				var params = "searchText=" + searchText;
				//console.log([urlMap,kind])
				if(addParam!=undefined) params += "&" + addParam;
				
				// 입력값이 없으면...
				if(searchText=="" && !(emptySearch === 'Y')) {
					objInput.prevUntil("input").prev().val("");
					return false;
				}
				
				keyupCnt++; 
				if(kind == "cust" || kind == "only"){ // 거래처
				 	if(kind=="only") 
				 		viewType="3";
			 		else
			 			viewType="2";
				}
				
				setTimeout(function(){
					timeCnt++;
					if(keyupCnt == timeCnt && keyupCnt!=0){ // 마지막일경우만 요청
						keyupCnt=0, timeCnt=0;
						if(searchText != lastSearchText || searchText === '' && emptySearch === 'Y'){
						  
							objInput.data("lastSearchText",searchText); // 최종 검색단어
							$.post(urlMap[kind], params, function(data){
								if(data.status == "success"){
									var jsonData = {};

									if(kind == "cust" || kind == "only"){ // 거래처
										jsonData = data.cust;
									}else if(kind == "emp" || kind == "emp_in" || kind == "jung" || kind == "jung_in" || kind == "il" || kind == "gi"|| kind == "emp_etc"){ // 직원
										jsonData = data.cust;
							 			viewType="3";
									}else if(kind == "gaejung" || kind == "transNmSearch"){ // 계정, 거래명
										jsonData = data.list;
							 			viewType="3";
							 			check=false;
									}else if(kind == "product" || kind=="product_cust" || kind=="product_detail" || kind=="project"){ // 상품 / 프로젝트
										jsonData = data.list;
							 			viewType="3";
									}else if(kind == "member"){ // 사용자
										jsonData = data.list;
							 			viewType="3";
									}else if(kind == "transNmListSearch"){ // 자동검색
										jsonData = data.list;
							 			viewType="3";
									}
									
									new AutoComplete(jsonData, objInput, field, callback, {"viewType":viewType}, searchText);
									if(objInput.is(":focus"))
										objInput.autocomplete("search"); // 하단 리스트 오픈
								}
							},"json");
							
						}else{
							new AutoComplete(null, objInput, field, callback, {"viewType":viewType});
						}
					}
				}, delay);
			}
		}
	});	
	
	// 자동완성 초기화
	$("body").on("focus", "input[apro-autocomplete]", function(e){
		$(this).off("select").off("change");
		var kind = $(this).attr("apro-autocomplete");
		if(kind=="off"){
			$(this).autocomplete({	
			     source: null,
			     change:null
		    }).focus(function(){
		    	
		    });
			$(this).removeAttr("autocomplete");
		}else{
			$(this).data("lastSearchText",""); // 현재텍스트로 재검색위해 초기화
			$(this).trigger("keyup");
		}
	});
	
	/*// 자동완성 blur
	$("body").on("blur", "input[apro-autocomplete]", function(e){
		$(this).autocomplete("close");
	});*/
}

// 자동완성
function AutoComplete(jsonArray, inputObject, labelField, clickFunction, options, searchText){
	this.options = {'viewType':1, 'selectYn':'Y'}; // viewType=1 무조건 리스트 노출, 2 검색을 통해서만 조회
	this.inputObject = inputObject;
	this.container = null;
	this.labelField = labelField;
	this.clickFunction = clickFunction;
	this.newJsonArray = [];
	this.len = 1; 
	var thisObj=this;

	if((clickFunction instanceof Object) == false){
		alert("clickFunction은 함수를 지정해야 합니다.");
		return;	
	}
	
	if((inputObject instanceof Object) == false){
		this.inputObject = $(inputObject);
	}

	$.extend(this.options, options);
	this.viewType = this.options.viewType; 
	this.check = this.options.check; // 테이터 체크조건
	this.selectYn = this.options.selectYn; // 반드시 리스트에서 선택여부:Y필수, N입력형태 

	if(this.viewType=="1") this.len = 0;

	// 필터링
	if(this.check != undefined){
		newJsonArray = this.filtering(jsonArray);
	}else{
		newJsonArray = jsonArray;
	}

	// 라벨추가
	if(newJsonArray instanceof Object){
//		console.log(newJsonArray)
		for(var i=0; i<newJsonArray.length; i++){
			newJsonArray[i].label = newJsonArray[i][labelField];
			if(newJsonArray[i]["KIND"]=="B") // 거래처만 해당
				newJsonArray[i].addLabel = "(간이)";
			else if(typeof newJsonArray[i]["CODE"]!="undefined"){ // 거래처만 해당
				if(newJsonArray[i]["CODE"] != "")
					newJsonArray[i].addLabel ="("+newJsonArray[i]["CODE"]+")";
			}else if(typeof newJsonArray[i]["STANDARD"]!="undefined"){ // 상품만 해당
				var addLabel = "";
				if(newJsonArray[i]["STANDARD"] != "")
					addLabel = newJsonArray[i]["STANDARD"];
				
				if(newJsonArray[i]["UNIT"] != "")
					addLabel += (addLabel!="") ? ", " + newJsonArray[i]["UNIT"] : newJsonArray[i]["UNIT"];
				
				if(addLabel != "") addLabel = "(" + addLabel + ")";

				newJsonArray[i].addLabel = addLabel;
			}
			else if(typeof newJsonArray[i]["transNm"]!="undefined"){ // 거래명만 해당		
				//var sp_transNm = newJsonArray[i].label.replace("(", "*^^*").split("*^^*");
				var sp_transNm = newJsonArray[i].label.match(/\([^\)]+\)/g);
				if(sp_transNm != null){
					newJsonArray[i].label = newJsonArray[i].label.replace(sp_transNm[sp_transNm.length-1], ""); // 추출 : 마지막 ()포함 문자열 삭제한 거래명만
					newJsonArray[i].addLabel = sp_transNm[sp_transNm.length-1];
				}

				var items = newJsonArray[i]["item"];
				if(items != ""){
					var sp_items = items.split("$$");
					var itemsArr = [];
					for(var k=0; k<sp_items.length; k++){
						var item = sp_items[k].split("^^")[1]; // 계정명
						itemsArr.push(item);
					}
					
					if(newJsonArray[i].addLabel == undefined) newJsonArray[i].addLabel = "";
					var pmcolor = (newJsonArray[i]["transType"] == "PLUS") ? "0084ff" : "f20"; 
					newJsonArray[i].addLabel = newJsonArray[i].addLabel
						+ "&nbsp;<span style='font-size:9px !important;color:#999 !important;'>|</span>&nbsp;"
						+ "<span style='color:#" + pmcolor + " !important;font-size:11px !important;'> [" + itemsArr.join(",") + " ]<span>";
				}				
			}
		}
		//console.log(newJsonArray)
	}

	if(this.selectYn == "Y"){
		// 과거버전auto
		if(this.viewType==1){
		  //console.log(this.inputObject.attr('id'));
			this.inputObject.autocomplete({	
			     source: newJsonArray,
			     scrollHeight:200,
			     scroll:true,
			     minLength:this.len,
			     outputCount:0,
			     defaultTerm:this.inputObject.val(),
			     select:function(evt, ui){
			    	 var select = $(evt.target);
			    	 //select.data("text", ui.item[thisObj.labelField]);
			    	 //console.log();
			    	 select.attr("apro-text", ui.item.value);
			    	 return clickFunction($(evt.target), ui.item);
			     },
			     change: function(event, ui){
					// 선택한 항목에 대해서만 값적용(리스트에 존재하는 데이터만을 취급처리-일치하지 않으면 인풋에서 초기화)
					var select = $(event.target);
					var val = select.val();
					var objSeq = select.prevUntil("input").prev();

				    if(select.attr("apro-text") != val){ // 거래처명이 변경시
				    	ui.item=null;
				    }

					if ( !ui.item ) {
						// 툴팁표시
						if(val!=""){
							var objInput = select;
							objInput.poshytip({"content":"["+ val +"] 항목을 찾을수 없거나 검색된 항목을 선택하지 않았습니다."}).poshytip("show"); // 툴팁
							setTimeout(function(){objInput.poshytip("destroy");}, 2000);
							objInput.val("");
							objSeq.val("");
						}
						
						return false;
					}
				}
		    }).mousedown(function(){
				$(this).autocomplete("search"); // ie8에서 focus문제로 mousedown변경
			}).keyup(function(e){
				switch(e.keyCode){
					case $.ui.keyCode.PAGE_UP:
					case $.ui.keyCode.PAGE_DOWN:
					case $.ui.keyCode.HOME:
					case $.ui.keyCode.END:
					case $.ui.keyCode.UP:
					case $.ui.keyCode.DOWN:
					case $.ui.keyCode.RIGHT:
					case $.ui.keyCode.LEFT:
					case $.ui.keyCode.ENTER: // 위 코드는 패스..
						break;
					default:
						$(this).autocomplete("search");
				}
			});
		}else if(this.viewType==3){ // 반드시 검색후 노출되는 항목만 허용
				this.inputObject.autocomplete({	
				     source: newJsonArray,
				     scrollHeight:200,
				     scroll:true,
				     minLength:this.len,
				     outputCount:0,
				     defaultTerm:this.inputObject.val(),
				     select:function(evt, ui){
				    	 //consoleLog(evt)
				    	 //consoleLog(ui)
				    	 var select = $(evt.target);
				    	 //select.data("text", ui.item[thisObj.labelField]);
				    	 
				    	// select.attr("apro-text", ui.item[thisObj.labelField]);
				    	 select.attr("apro-text", ui.item.value);
				    	 return clickFunction($(evt.target), ui.item);
				     },
				     change: function(event, ui){
						// 선택한 항목에 대해서만 값적용(리스트에 존재하는 데이터만을 취급처리-일치하지 않으면 인풋에서 초기화)
						var select = $(event.target);
						var val = select.val();
						var objSeq = select.prevUntil("input").prev();
						var bPass = true;
						
					    if(select.attr("apro-text") != val){ // 거래처명이 변경시
					    	bPass=false;
					    }
					    
						if ( !bPass ) {
							// 툴팁표시
							if(val!=""){
								var objInput = select;
								objInput.poshytip({"content":"["+ val +"] 항목을 찾을수 없거나 검색된 항목을 선택하지 않았습니다."}).poshytip("show"); // 툴팁
								setTimeout(function(){objInput.poshytip("destroy");}, 2000);
								objInput.val("");
								objSeq.val("");
							}		
							
							// 간이거래처로 변경
							var kind = $(this).attr("apro-autocomplete");
							var chooseCd = $(this).data("chooseCd"); // selector
							if(kind=="cust" && chooseCd!=undefined){
								var data = {"SEQ":"", "TAX_TYPE":"GAN", "KIND":"B"};
								clickFunction($(event.target), data);
							}
							
							return false;
						}
					}
			    })
		}else if(this.viewType==2){ // 검색후 노출되는 항목을 누르거나 텍스트 입력가능
			this.inputObject.autocomplete({	
			     source: newJsonArray,
			     scrollHeight:200,
			     scroll:true,
			     minLength:0,
			     outputCount:0,
			     defaultTerm:this.inputObject.val(),
			     select:function(evt, ui){
			    	 var select = $(evt.target);
			    	 //select.data("text", ui.item[thisObj.labelField]);
			    	 select.attr("apro-text", ui.item.value);
			    	 return clickFunction($(evt.target), ui.item);
			     },
			     
			     // 하단리스트에서 클릭할경우는 발생하지 않고 select이벤트만 발생, 이후 인풋에서 포커시 이동시에 발생
			     change: function(event, ui){
					// 선택한 항목에 대해서만 값적용(리스트에 존재하는 데이터만을 취급처리-일치하지 않으면 인풋에서 초기화)		    	 
					var select = $(event.target);
					var val = select.val();
					var objSeq = select.prevUntil("input").prev();
					var bPass = true;
				    if(select.attr("apro-text") != val && objSeq.val()!=""){ // 거래처번호가 존재하고 거래처명이 변경시 간이로 간주
				    	bPass=false;
				    }else if(select.attr("apro-text") != val){
				    	bPass=false;
				    }

					if ( !bPass ) { // 리스트에서 항목을 선택안한 경우
						valid = false;
						if(newJsonArray!=undefined){
							for(var i=0; i<newJsonArray.length; i++){
								if (newJsonArray[i].label == val && newJsonArray[i].SEQ != "") { // 동일거래처명으로 거래처정보에 존재하면 알림띄움
									valid = true;
								}
							}
						}
						
						// 리스트에서 선택안한 거래처가 있다면
						if(valid){
							if(val!=""){		
								var objInput = select;
								objInput.poshytip({"content":"["+ val +"] 거래처가 존재합니다.<br>하단 리스트에서 거래처를 선택하지 않을경우 간이거래처로 처리됩니다."}).poshytip("show"); // 툴팁
								
								setTimeout(function(){objInput.poshytip("destroy");}, 2000);
							}
						}

						objSeq.val("");
						
						// 간이거래처로 변경
						var kind = $(this).attr("apro-autocomplete");
						var chooseCd = $(this).data("chooseCd"); // selector
						if(kind=="cust" && chooseCd!=undefined){
							var data = {"SEQ":"", "TAX_TYPE":"GAN", "KIND":"B"};
							$("#customer").attr("tooltip","");	
							$("#customer").poshytip(); // 툴팁
							$("#customer").poshytip("hide"); // 툴팁
							clickFunction($(event.target), data);
						}
						
						return false;
					}
				},
				create: function( event, ui ) {
				  $(this).autocomplete('search');
				},
				open: function ( event, ui ) {
				  var kind = $(this).attr("apro-autocomplete");
				  if (!searchText && kind === 'cust') {
				    $('.ui-menu-item > a').prepend('<img src="/erp/img/btn/btn_star_on.png"/>')
				  }
				}
		    })
		}
		this.inputObject.attr("autocomplete","off");

	}else{
		this.inputObject.autocomplete({	
		     source: null,
		     change:null
	    }).focus(function(){

	    });
		this.inputObject.removeAttr("autocomplete")
	}
	
	$(".ui-autocomplete").css({"height":"200px","overflow-y":"scroll"});
}


AutoComplete.prototype.filtering = function(items){		
	var newItem = new Array(); // 출력되는 항목 신규생성
	var status = true;
	if(items != null){
		for(var idx=0; idx<items.length; idx++){
			for(key in this.check) {
				//console.log("==>"+key+": > " + items[idx][key] + "!=" + this.check[key]);
				if(items[idx][key]!=this.check[key]) {
					status = false;
					break;
				}
			}
			if(status==true){
				newItem.push(items[idx]);
			}else
				status = true;
		}	
	}
	
	return newItem; 
};
