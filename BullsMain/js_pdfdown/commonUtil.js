/* ##############################
 * Common javascript function
 * Version 0.1
 * Made by kusezoo
 * ##############################
 * $.validate(form)		// 폼데이터 검증 - form : 폼 이름 및 div 객체명
 * $.addChar(el, type)	// 패턴을 통한 데이터 변경 - el : input jquery객체, type : 패턴명
 * $.removeChar(el, type) // 특정 문자열 삭제
 * ##############################
 */
var errorLogin = 523; // 로그인에러
var errorAuth = 521; // 권한오류
var errorService = 520; // 사용만료오류
var uniqueID = 0; // 아이디
var bDebug = false;
var ajaxLoadingMili = 300; // ajax비동기시 로딩바출력 (사용안함)
var siteDomain = document.domain;

siteDomain = (siteDomain.indexOf("성공하세요")>-1) ? siteDomain.replace("성공하세요", "xn--ob0bs79awa206c7ov") : siteDomain;

function tableScrollCheck(){
	$(".tablScrollDisplay").each(function(){
		var colgroup = $(this).children("colgroup");
		var thead = $(this).children("thead").children("tr");
		var nextDiv = $(this).next();
		var nextTable = nextDiv.children("table");
		var rowsCnt = 0;
		var th = null;
		var scrollWidth = 17;
		$(this).width(nextDiv.width());
		var width = $(this).width();
		if(nextDiv.height() < nextTable.height()){
			if($(this).width()>$(nextTable).width()){
				for(var i=0;i<thead.length;i++){
					th = $("th:last",$(thead[i]));
					if(rowsCnt >= i){
						var colspan = 0;
						if(th.attr("orgColspan")==undefined){
							colspan = th.attr("colspan")==undefined?1:th.attr("colspan");
							th.attr("orgColspan",colspan++);
							th.attr("scroll","Y").attr("colspan",colspan);
						}
						if(th.attr("rowspan") != undefined){
							rowsCnt = rowsCnt + (th.attr("rowspan")-0); 
						}else{
							rowsCnt++;
						}
					}
				}
				if($('col[scroll=Y]',colgroup).length == 0) $('<col scroll="Y">').attr("width",scrollWidth).appendTo(colgroup);
				var cols =  $('col:not([scroll=Y])',colgroup);
				for(var i =0;i<cols.length;i++){
					var col = $(cols[i]);
					var w ;
					if(col.attr("orgWidth") != undefined){
						w = col.attr("orgWidth");
					}else{
						w = col.attr("width");
						col.attr("orgWidth",w);
					}
					if(w.indexOf("%") >= 0){
						w = w.replace("%","");
						col.attr("width",(((width-scrollWidth)*w)/100).toFixed(2));
					}
				}
				/*
				if($("th:last",thead).attr("scroll") == undefined){
					$('<th scroll="Y"></th>').appendTo(thead);
					$('<col scroll="Y" width="17">').appendTo(colgroup);
				}
				var cols =  $('col:not([scroll=Y])',colgroup);
				for(var i =0;i<cols.length;i++){
					var col = $(cols[i]);
					var w ;
					if(col.attr("orgWidth") != undefined){
						w = col.attr("orgWidth");
					}else{
						w = col.attr("width");
						col.attr("orgWidth",w);
					}
					if(w.indexOf("%") >= 0){
						w = w.replace("%","");
						//window.console.log("------>"+(((width-17)*w)/100).toFixed(2));
						col.attr("width",(((width-17)*w)/100).toFixed(2));
					}
				}
				*/
			}
			
		}else{
			for(var i=0;i<thead.length;i++){
				th = $("th[scroll=Y]",$(thead[i]));
				var colspan = th.attr("colspan");
				if(th.attr("orgColspan")!=undefined){
					th.attr("colspan",th.attr("orgColspan"));
					th.removeAttr("orgColspan");
					if(colspan == "2")	th.removeAttr("colspan");
				}
				th.removeAttr("scroll");
			}
			var cols =  $('col:not([scroll=Y])',colgroup);
			for(var i =0;i<cols.length;i++){
				var col = $(cols[i]);
				if(col.attr("orgWidth")!=undefined){
					col.attr("width",col.attr("orgWidth"));
					col.removeAttr("orgWidth");
				}
			}
			$('col[scroll=Y]',colgroup).remove();
			
			/*
			if($("th:last",thead).attr("scroll") != undefined){
				$('th[scroll=Y]',thead).remove();
				$('col[scroll=Y]',colgroup).remove();;
			}
			var cols =  $('col:not([scroll=Y])',colgroup);
			for(var i =0;i<cols.length;i++){
				var col = $(cols[i]);
				if(col.attr("orgWidth")!=undefined){
					col.attr("width",col.attr("orgWidth"));
					col.removeAttr("orgWidth");
				}
			}
			
			*/
		}
	});
}


function consoleLog(data){
	if(typeof(console) != "undefined" && bDebug==true){
		console.log(data);
	}
}

// 레이어 아이디 생성
function getUniqueId(){
	return "dynamicLayerID_" + uniqueID;
}

// 레이어 아이디 생성
function createUniqueId(){
	return "dynamicLayerID_" + (++uniqueID);
}

(function($){
	$.fn.outerHTML = function()
	{
	    var th = $(this);
	    if( !th[0] ) return "";
	 
	    if (th[0].outerHTML)
	    {
	        return th[0].outerHTML;
	    }
	    else
	    {
	        var content = th.wrap('<div>').parent().html();
	        th.unwrap();
	        return content;
	    }
	}
	
	
	/* 
	 * 쿠키 추가(expiredays:초)
	 */
	setCookieSecond = function(name,value,expiredays) {
		var todayDate = new Date();
		
		var domain = siteDomain.split(".");
		if(domain != "localhost"){
			if(domain.length>2){
				domain.shift();
			} 
			domain = ";domain=" + domain.join(".");
		}else{
			domain = "";
		}
		
		expiredays = (expiredays * 1000);
		todayDate.setTime(todayDate.getTime() + expiredays);
		document.cookie = name + "=" + escape( value ) + "; path=/; expires=" + todayDate.toGMTString() + domain;
		
	};
	
	setCookie = function(name,value) {
	    var argv = setCookie.arguments;
	    var argc = setCookie.arguments.length;	    
		var todayDate = new Date();
		var expiredays = (2 < argc) ? argv[2] : "";

		var domain = siteDomain.split(".");
		if(domain != "localhost"){
			if(domain.length>2){
				domain.shift();
			}
			domain = domain.join(".");
		}

		if(expiredays != ""){
			//expiredays = (expiredays * 1000);
			//todayDate.setTime(todayDate.getTime() + expiredays);
			todayDate.setDate(todayDate.getDate() + expiredays);
			expiredays =";expires=" + todayDate.toGMTString() + ";";
		}
		document.cookie = name + "=" + escape( value ) + "; path=/" + expiredays + domain;
		
		/*
		var todayDate = new Date();
		todayDate.setDate(todayDate.getDate() + expiredays);
		document.cookie = name + "=" + escape( value ) + "; path=/; expires=" + todayDate.toGMTString() + ";"
		*/
	};

	/* 
	 * 쿠키 읽기
	 */
	getCookie = function(name) {
		var nameOfCookie = name + "=";
		var x = 0
		while (x<=document.cookie.length) {
			var y = (x+nameOfCookie.length);
			if (document.cookie.substring(x,y)==nameOfCookie) {
				if ((endOfCookie=document.cookie.indexOf(";",y))==-1)
					endOfCookie = document.cookie.length;
					return unescape(document.cookie.substring(y,endOfCookie));
			}
			x = document.cookie.indexOf(" ",x) + 1;
			if (x==0)
			break;
		}
		return "";
	};

	/* 
	 * 북마크 추가
	 */
	setBookmark = function(title,url){
		if(window.sidebar) // 파이어폭스
			window.sidebar.addPanel(title,url,"");
		else if(window.opera && window.print){ //오페라
			var elem = document.createElement("a");
			elem.setAttribute("href",url);
			elem.setAttribute("title",title);
			elem.setAttribute("rel","sidebar");
			emem.click();
		}
		else if(document.all){ //IE
			window.external.AddFavorite(url,title);
		}
	};

	/* 
	 * 숫자에 콤마추가
	 */
	setComma = function(num)
	{
		if(isNaN(num) == false){
			 var returnVal = String(num);
			 while(returnVal.match(/^(-?\d+)(\d{3})/))
			  returnVal = returnVal.replace(/^(-?\d+)(\d{3})/,'$1,$2');

			 return returnVal;
		}else{
			return "";
		}
	};

	/* 
	 * 숫자에 콤마제거
	 */
	removeComma = function(num)
	{
		if(num != undefined){
			if(num=="") num="0";
			else num=$.trim(num);
			return num.replace(/,/g, "");
		}else{
			return "0";
		}
	};

	/* 
	 * 숫자형으로 변경
	 */
	replaceNumber = function(num)
	{
		//num = parseInt(removeComma(num));
		num = parseFloat(removeComma(num));
		if(num=="" || isNaN(num)==true) num=0;
		return num;
	};
	

	/* 
	 * 문자열에서 특정 문자열 삭제
	 */
	$.removeChar = function(el, type){
		switch(type){
			case "jumin":
			case "bizno":
			case "corpno":
			case "hp":
			case "tel":
			case "phone":
				el.val(el.val().replace(/-/g,""));
				break;
			case "comma":
			case "comma|float":
				el.val(el.val().replace(/,/g,""));
				break;
		}
	}
	
	/*
	 * 소수점 자리수만큼
	 */
	calcSosu = function(val, pos, bHalf){
		var rtnVal = 0;
		
		if(!isNaN(val)){
			var pow = Math.pow(10,pos);
			if(bHalf == undefined || bHalf == false){
				rtnVal = (Math.floor(val*pow)/pow).toFixed(pos);
			}else{
				rtnVal = val.toFixed(pos);
			}
		}
		
		return rtnVal;
	}

	/* 
	 * 문자열에서 특정 문자열 패턴에 맞도록 문자 추가
	 */	
	$.addChar = function(el, type){
		var val = el.val();

		var fieldName = el.attr("fieldname"); if(fieldName == undefined) fieldName = el.attr("name");
		if(fieldName==undefined) fieldName = "";
		fieldText = getJosa(fieldName, "1");
		
		if(val != ""){
			switch(type){
				case "jumin":
				case "corpno":	
					if(regExpPattern(type).test(val))
						el.val(val.replace(regExpPattern(type),"$1-$2"));
					else{
						alert(fieldText + " 올바르지 않습니다.");
						el.focus();
					}
				break;

				case "bizno":		
				case "date":		
					if(regExpPattern(type).test(val)) {
						el.val(val.replace(regExpPattern(type),"$1-$2-$3"));
					    return true;
					} else {
						alert(fieldText + " 올바르지 않습니다.");
						el.focus();
						return false;
					}
				break;

				case "tel":			
				case "hp":	
				case "phone":	
					if(regExpPattern(type).test(val)){
						val=val.replace(/-/g,"");
						if(val.length>8)
							el.val(val.replace(regExpPattern(type),"$1-$3-$4"));
						else
							el.val(val.replace(regExpPattern(type),"$3-$4"));
					}else{
						alert(fieldText + " 올바르지 않습니다.");
						el.focus();
					}
				break;
				case "float":	
					if(!regExpPattern(type).test(val)){
						alert(fieldText + " 올바르지 않습니다.");
						el.val("");
						el.focus();
					}
				break;
				
				case "number":	
					if(!regExpPattern(type).test(val)){
						alert(fieldText + " 올바르지 않습니다.(숫자만가능)");
						el.val("");
						el.focus();
					}
				break;
				
				case "comma":	//  signType="plus" 추가하면 -입력시 제거
					val = String(replaceNumber(val));	
					if(regExpPattern("signed").test(val)){
						if(regExpPattern(type).test(val)){
							var val = val.replace(regExpPattern(type),"$1,$2");
							do{
								val = val.replace(regExpPattern(type),"$1,$2");
							}while(regExpPattern(type).test(val));
							el.val(val);
						}else{
							el.val(val);
						}
					}
					else{
						alert(fieldText + " 올바르지 않습니다.");
						el.focus();
					}
				break;
				
				case "comma|float":					
					var valArr = val.split(".");
					var val = valArr[0];
					var sosu = valArr.length>1 ? "."+valArr[1] : "";
					
					val = String(replaceNumber(val));	
					type = "comma";
					
					if(regExpPattern("signed").test(val)){
						if(regExpPattern(type).test(val)){
							var val = val.replace(regExpPattern(type),"$1,$2");
							do{
								val = val.replace(regExpPattern(type),"$1,$2");
							}while(regExpPattern(type).test(val));
							el.val(val + "" + sosu);
						}else{
							el.val(val + "" + sosu);
						}
					}
					else{
						alert(fieldText + " 올바르지 않습니다.");
						el.focus();
					}
				break;
				
				case "email":		
					if(!regExpPattern(type).test(val)){
						alert(fieldText + " 올바르지 않습니다.");
						el.focus();
					}
				break;
				
				case "lowercase":		
					el.val(val.toLowerCase());
				break;
				
				case "uppercase":		
					el.val(val.toUpperCase());
				break;
				case "exportNo":	
					if(regExpPattern(type).test(val)){
						val=val.replace(/-/g,"");
						el.val(val.replace(regExpPattern(type),"$1-$2-$3"));
					}else{
						alert(fieldText + " 올바르지 않습니다.");
						el.focus();
					}
				break;
			}

			if(type.indexOf("floor|") != -1){
				var pos = type.replace("floor|", "");// pos까지만 살림(나머지 버림)
				if(pos == "") pos=1;
				if(!regExpPattern("float").test(val)){
					alert(fieldText + " 올바르지 않습니다.");
					el.val("");
					el.focus();
				}else{	
					val = calcSosu(val*1.0, pos, false);
					val = String(val).replace(regExpPattern("comma"),"$1,$2");
					do{
						val = val.replace(regExpPattern("comma"),"$1,$2");
					}while(regExpPattern("comma").test(val));
					
					el.val(val);
				}
			}else if(type.indexOf("ceil|") != -1){
				var pos = type.replace("ceil|", "");// pos까지만 살림(나머지 버림)
				if(pos == "") pos=1;
				if(!regExpPattern("float").test(val)){
					alert(fieldText + " 올바르지 않습니다.");
					el.val("");
					el.focus();
				}else{					
					val = calcSosu(val*1.0, pos, true);
					val = String(val).replace(regExpPattern("comma"),"$1,$2");
					do{
						val = val.replace(regExpPattern("comma"),"$1,$2");
					}while(regExpPattern("comma").test(val));
					
					el.val(val);
				}
			}
		}
	};

	/* 
	 * 사용할 정규식 정의
	 */
	regExpPattern = function(kind){
		var pattern = {};
		pattern.userid = /^[a-zA-Z0-9\_\-]+$/;	// 아이디
		pattern.password = /^[a-zA-Z0-9~!@#$%^&\*\(\)_\+/=\-\.]+$/; // 비밀번호
		pattern.email = /^[_a-zA-Z0-9-\.]+@[\.a-zA-Z0-9-]+\.[a-zA-Z]+$/;	// 이메일
		pattern.float = /^[0-9,.]+$/;	// 실수
		pattern.number = /^[0-9]+$/;	// 숫자
		pattern.tel = /^(0(505|303|60|70|2|31|32|33|41|42|43|51|52|53|54|55|61|62|63|64))?-?(\d{3,4})-?(\d{4})$/;	// 전화번호
		pattern.hp = /^(01(0|1|6|7|8|9))-?([0-9]{3,4})-?([0-9]{4})$/;	// 휴대폰번호
		pattern.phone = /^(0(505|504|303|60|70|2|31|32|33|41|42|43|51|52|53|54|55|61|62|63|64|10|11|16|17|18|19))?-?(\d{3,4})-?(\d{4})$/	;//전화+휴대
		pattern.jumin = /^([0-9]{6})-?([1-8][0-9]{6}$)/;	// 주민번호 or 외국인번호
		pattern.corpno = /^([0-9]{6})-?([0-9]{7}$)/;	// 법인번호
		pattern.bizno = /^([0-9]{3})-?([0-9]{2})-?([0-9]{5}$)/;	// 사업자번호
		pattern.signed = /(^[+-]?\d+)/;	// 숫자 +-포함
		pattern.comma = /(^[+-]?\d+)(\d{3})/;	// 천단위 콤마 -- 폼에서 값체크는 아직...미완
		pattern.date = /^([0-9]{4})-?(0[1-9]|1[012])-?(0[1-9]|[12][0-9]|3[0-1])$/;  //날짜(년월일)
		pattern.dateYm = /^([0-9]{4})-?(0[1-9]|1[012])$/;  //날짜(년월)
		pattern.exportNo = /^([0-9]{3})-?([0-9]{2})-?([0-9]{10})$/;	// 수출신고번호

		return pattern[kind];
	};

	// 조사 선택
	getJosa = function(str,status){
		var code = str.charCodeAt(str.length-1) - 44032;

		// 빈문자열
		if(str.length == 0) return "";

		// 한글아닐때
		if(code < 0 || code > 11171) return str;

		if(code%28 == 0){
			// 받침이 없을때
			if(status == undefined)
				return str + "를";
			else
				return str + "가";
		}else{
			// 받침이 있을때
			if(status == undefined)
				return str + "을";
			else
				return str + "이";
		}
	};

	// 한글 및 2바이트 문자를 2바이트로 하여 계산
	getBytes = function(str){
		var len = 0;
		for(var i=0; i<str.length; i++){
			var code = str.charAt(i);
			if(escape(code).length>4) {
				len +=2;
			}else{
				len ++;
			}
		}

		return len;
	};


	/* ##############################
	 * Form validation check 
	 * require : 필수항목, checkPattern : 체크 패턴명, minLen : 최소 글자수, maxLen : 최대 글자수, fieldname:에러메시지 사용할 항목명
	 * 분리된 input 항목 연결 방법 - 마스터 input에 linkId속성 추가후 대표 id 지정 후 child input에 refLinkId에 linkId를 지정
	 * prefix : linkId사용할 경우 input 연결시 추가되는 문자열
	 * checkbox, radio는 여러개는 한개만 넣어도 무관
	 * ##############################
	 */
	$.validate = function(objContainer){
		var base = this;
		var checkFlag = true;
		
		// 글자길이
		base.getLength = function(str){
			var tempStr = "";
			var len = 0;
			var loopCnt = 0;
			while(str.length > ++loopCnt){
				var code = str.charCodeAt(str.length-1) - 44032;
				if(code < 0 || code > 11171) 
					len++;
				else
					len+=2;
			}
			return len;
		}

		// 한글 및 2바이트 문자를 2바이트로 하여 계산
		base.getBytes = function(str){
			var len = 0;
			for(var i=0; i<str.length; i++){
				var code = str.charAt(i);
				if(escape(code).length>4) {
					len +=2;
				}else{
					len ++;
				}
			}

			return len;
		}

		// 조건에 불일치시 에러메시지
		base.errMessage = function(el, kind, str, len){
			var type = el.attr("type");
			if(kind == "empty"){
				alert( getJosa(str) + " 입력하세요.");
			}else if(kind == "min"){
				alert(str + "의 길이가 너무 작습니다.[최소" + len + "bytes]");
			}else if(kind == "max"){
				alert(str + "의 길이가 너무 큽니다.[최대 " + len + " bytes]");
			}else if(kind == "minNum"){
				alert(str + "의 값이 너무 작습니다. [최소 " + len + "]");
			}else if(kind == "maxNum"){
				alert(str + "의 값이 너무 큽니다. [최대 " + len + "]");
			}else if(kind == "notMatch"){
				alert(getJosa(str, 1) + " 올바르지 않습니다.");
			}else if(kind == "notCheck"){
				alert( getJosa(str) + " 선택하세요.");
			}else if(kind == "notSelect"){
				alert( getJosa(str) + " 선택하세요.");
			}

			if(type != "hidden") el.focus();			
			checkFlag = false;
			return false;
		}

		// 사용할 정규식 정의
		base.checkRegExp = function(kind, str){
			if(str == "") return true;
			var pattern = regExpPattern(kind)

			if(pattern != undefined){
				return pattern.test(str);
			}
		}

		// 컨테이너 확인
		if(typeof objContainer != "object"){
			alert("체크 대상이 포함된 컨테이너는 객체이어야 합니다.");
			return false;
		}

		var con = $(objContainer);
		var aaa = con.find("input, select, textarea").each(function(){
			var el = $(this);
			var tagName = el.get(0).tagName.toLowerCase();
			var refLinkId = el.attr("refLinkId");
			
			if(refLinkId == undefined){
				var require = el.attr("require");
				var pattern = el.attr("checkPattern");
				var disabled = el.attr("disabled");
				var minLength = el.attr("minLen");
				var maxLength = el.attr("maxLen");
				var minNumber = el.attr("minNumber");
				var maxNumber = el.attr("maxNumber");
				var linkId = el.attr("linkId");
				var fieldName = el.attr("fieldname"); if(fieldName == undefined) fieldName = el.attr("name");
				if(fieldName==undefined) fieldName = "";
				if(disabled != undefined) return;
				if(el.is(":hidden")==true) return;
				
				switch(tagName){
					case "input":
						var inputType = el.attr("type").toLowerCase();
						var value = el.val();
						// alert($(this).val());								

						// linkid확인하여 value값 연결
						if(linkId != undefined){
							var obj = con.find("[refLinkId=" + linkId + "]");
							obj.each(function(){
								var prefix = $(this).attr("prefix");
								var val = $(this).val();
								if(prefix == undefined) prefix = "";
								
								if(val != "")
									value += prefix + $(this).val();
							});
						}

						switch(inputType){
							case "text":
							case "password":
							case "tel":
							case "number":
								var length = base.getBytes(value);

								// value 체크
								if(require != undefined && value == ""){
									return base.errMessage(el, "empty", fieldName);
								}

								// 글자수 최소 체크
								if(length>0 && minLength != undefined){
									if(length < parseInt(minLength))
										return base.errMessage(el, "min", fieldName, minLength);
								}

								// 글자수 최대 체크
								if(length>0 && maxLength != undefined){
									if(length > parseInt(maxLength))
										return base.errMessage(el, "max", fieldName, maxLength);
								}

								// 수치 최소값 체크
								if(minNumber != undefined){
									if(parseInt(replaceNumber(value)) < parseInt(minNumber))
										return base.errMessage(el, "minNum", fieldName, minNumber);
								}

								// 수치 최대값 체크
								if(maxNumber != undefined){
									if(parseInt(replaceNumber(value)) > parseInt(maxNumber))
										return base.errMessage(el, "maxNum", fieldName, maxNumber);
								}
								
								// 패턴 확인
								if(pattern != undefined && !base.checkRegExp(pattern, value)){
									return base.errMessage(el, "notMatch", fieldName, maxLength);
								}
								break;

							case "checkbox":
							case "radio":
								// check 
								if(require != undefined){
									var arChk = con.find("input[name=" + el.attr("name") + "]");
									if(arChk.is(":checked") == false)
										return base.errMessage(el, "notCheck", fieldName);
								}
								break;
						}
						break;

					case "select":
						var value = el.find("option:selected").val(); 
						
						// linkid확인하여 value값 연결
						if(linkId != undefined){
							var obj = con.find("[refLinkId=" + linkId + "]");
							obj.each(function(){
								var prefix = $(this).attr("prefix");
								var val = $(this).val();
								if(prefix == undefined) prefix = "";
								
								if(val != "")
									value += prefix + $(this).val();
							});
						}

						// value 체크
						if(require != undefined && value == ""){
							return base.errMessage(el, "notSelect", fieldName);
						}
						// 패턴 확인
						else if(pattern != undefined && !base.checkRegExp(pattern, value)){
							return base.errMessage(el, "notMatch", fieldName, maxLength);
						}
						break;

					case "textarea":
						var value = el.val();
						var length = base.getBytes(value);

						// value 체크
						if(require != undefined && value == ""){
							return base.errMessage(el, "empty", fieldName);
						}

						// 글자수 최소 체크
						else if(length>0 && minLength != undefined){
							if(length < parseInt(minLength))
								return base.errMessage(el, "min", fieldName, minLength);
						}

						// 글자수 최대 체크
						else if(length>0 && maxLength != undefined){
							if(length > parseInt(maxLength))
								return base.errMessage(el, "max", fieldName, maxLength);
						}
						break;
				}
			} // if(refLinkId != undefined){
		});

		return checkFlag; 
	};
})($)



//리스트 페이지
function paging($objPage,total,pagesize,totalpage,pageblock,page){
	var strPage = "";
	if($objPage.size()>0 && total != "0"){
		//var totalpage = Math.ceil(total/pagesize);
		//var startPage = parseInt((page - 1) / pagesize) * pagesize + 1;
		var startPage = parseInt((page-1)/pageblock)*parseInt(pageblock)+1;
		var first = '<a href="#page=1"><span><img alt="처음" src="/erp/img/board/btn_paginate_first.gif" complete="complete"/></span></a>' ;
		var prev = '<a href="#page=' + (page-1) + '"><span><img alt="이전" src="/erp/img/board/btn_paginate_prev.gif" complete="complete"/></span></a>';
		var next = '<a href="#page=' + (page+1) + '"><span><img alt="다음" src="/erp/img/board/btn_paginate_next.gif" complete="complete"/></span></a>';
		var end = '<a href="#page=' + totalpage + '"><span><img alt="마지막" src="/erp/img/board/btn_paginate_last.gif" complete="complete"/></span></a>';

		if (page!=1) strPage = first + "&nbsp;";
		if (page!=1) strPage += prev + "&nbsp;&nbsp;";
 
		for (i=startPage; i<startPage+pageblock*1; i++ ){
			if (page==i) {
				strPage += '<a href="#page=' + i + '" class="on">' + i + '</a>&nbsp;';
			}else{
				strPage += '<a href="#page=' + i + '">' + i + '</a>&nbsp;';
			}
			if (i>=totalpage) {
				break;
			}
		}
		if (page<totalpage) strPage += "&nbsp;" + next + "&nbsp;";
		if (page<totalpage) strPage += end;
	}

	$objPage.html(strPage);
}

function pagingReform($objPage,total,pagesize,totalpage,pageblock,page){
	if($objPage.size()>0 && total != "0"){
		//var totalpage = Math.ceil(total/pagesize);
		var strPage = "";
		var startPage = parseInt((page - 1) / pagesize) * pagesize + 1;
		//var startPage = parseInt(page/pageblock)*pageblock+1;
		var first = '<a href="javascript:;" onClick="memoListSetup(1)"><span><img alt="처음" src="/erp/img/board/btn_paginate_first.gif" complete="complete"/></span></a>' ;
		var prev = '<a href="javascript:;" onClick="memoListSetup(' + (page-1) + ')"><span><img alt="이전" src="/erp/img/board/btn_paginate_prev.gif" complete="complete"/></span></a>';
		var next = '<a href="javascript:;" onClick="memoListSetup(' + (page+1) + ')"><span><img alt="다음" src="/erp/img/board/btn_paginate_next.gif" complete="complete"/></span></a>';
		var end = '<a href="javascript:;" onClick="memoListSetup(' + totalpage + ')"><span><img alt="마지막" src="/erp/img/board/btn_paginate_last.gif" complete="complete"/></span></a>';

		if (page!=1) strPage = first + "&nbsp;";
		if (page!=1) strPage += prev + "&nbsp;&nbsp;";

		for (i=startPage; i<startPage+pageblock*1; i++ ){
			if (page==i) {
				strPage += '<a href="javascript:;" onClick="memoListSetup(' + i + ')" class="on">' + i + '</a>&nbsp;';
			}else{
				strPage += '<a href="javascript:;" onClick="memoListSetup(' + i + ')">' + i + '</a>&nbsp;';
			}
			if (i>=totalpage) {
				break;
			}
		}
		if (page<totalpage) strPage += "&nbsp;" + next + "&nbsp;";
		if (page<totalpage) strPage += end;

		$objPage.html(strPage);
	}
}

function navipaging(page){
	var param = ""; 
	var url=window.location.href.split("?")[0];
	
	if($("form[name=frmSearch]").size()>0){
		param = "&"+$("form[name=frmSearch]").serialize();
	}else if($("form[id=search]").size()>0){
		param = "&"+$("form[id=search]").serialize();
	}
	
	location.href=url+"?page="+page+param;
	
	/*
	var url=window.location.href.split("?")[0].split("#")[0];
	var serchStatus = $('#serchStatus').val();
	var param = $("form[id=search]").serialize();
	if(serchStatus!=true){
		location.href=url+"?page="+page+"&"+param+"#page="+page;
	}else{
		location.href=url+"?page="+page+"#page="+page;
	}*/
}

//주소 검색 요청 방법
//post1, post2, addr1, addr2 우편번호/주소/상세주소 필드명
function popSearchAddress(post1, post2, addr1, addr2){
	var param = "post1=" + post1 + "&post=" + post2 + "&addr1=" + addr1 + "&addr2=" + addr2;
	openLayerPopup("/erpweb/inc/popup/schAddress.apro", param );
}




// 우편번호 찾기 화면을 넣을 element
var element_layer = null;
var PostCodeframe = null;

function closeDaumPostcode() {
    PostCodeframe.style.display = 'none';
}

function execDaumPostcode(post_frame_layer,post_sch_layer,post1, post2, addr1, addr2) {
	element_layer = document.getElementById(post_sch_layer);
	PostCodeframe = document.getElementById(post_frame_layer);
    new daum.Postcode({
        oncomplete: function(data) {
            // 검색결과 항목을 클릭했을때 실행할 코드를 작성하는 부분.

            // 각 주소의 노출 규칙에 따라 주소를 조합한다.
            // 내려오는 변수가 값이 없는 경우엔 공백('')값을 가지므로, 이를 참고하여 분기 한다.
            var fullAddr = data.address; // 최종 주소 변수
            var extraAddr = ''; // 조합형 주소 변수

            // 기본 주소가 도로명 타입일때 조합한다.
            if(data.addressType === 'R'){
                //법정동명이 있을 경우 추가한다.
                if(data.bname !== ''){
                    extraAddr += data.bname;
                }
                // 건물명이 있을 경우 추가한다.
                if(data.buildingName !== ''){
                    extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
                }
                // 조합형주소의 유무에 따라 양쪽에 괄호를 추가하여 최종 주소를 만든다.
                fullAddr += (extraAddr !== '' ? ' ('+ extraAddr +')' : '');
            }

            // 우편번호와 주소 및 영문주소 정보를 해당 필드에 넣는다.
            /* 구 우편주소
            document.getElementById('post1').value = data.postcode1;
            document.getElementById('post2').value = data.postcode2;
            */
            document.getElementById(post1).value = data.zonecode;
            document.getElementById(addr1).value = fullAddr;
//            document.getElementById('addr2').value = fullAddr;
//            document.getElementById('sample2_addressEnglish').value = data.addressEnglish;

            // iframe을 넣은 element를 안보이게 한다.
            PostCodeframe.style.display = 'none';
        },
        width : '100%',
        height : '100%'
    }).embed(element_layer);
    PostCodeframe.style.display = 'block';
    $(element_layer).find(".popup_foot show").hide();
}




//추가 윈도우 팝업
function openLayerPopup(url, params) {
	var popupID = createUniqueId();
	var obj;
	 $.post(url, params, function(data, status){	
	   var openDiv = '<div class="mw_layer noprint open"><div class="bg noprint"></div><div id="'+popupID+'" class="noprint ctlContainer">' + data + '</div></div>';
	   $("body").append(openDiv);

		// 레이어 설정
	    obj = $("#"+popupID+" div:eq(0)");
	    var handler = obj.find(".mw_title");
		obj.draggable({containment:"body", cursor:"move", handle:handler});
		initPositionLayer(obj);
		
		var bgHeight = $(".bg").height()-90;

		// contents 원래크기 기록
		var contentsDiv = $(".contents");
		var contentsHeight = contentsDiv.height();
		if(contentsDiv.attr("data-height")==undefined){
			contentsDiv.attr("data-height", contentsDiv.height());
		}
		
		if(contentsHeight<bgHeight)
			contentsDiv.css("min-height", bgHeight);
			//contentsDiv.height(bgHeight);
		
	 }, "html");
	return obj;
}
//추가 윈도우 팝업
function openLayerPopupHtml(html) {
	var popupID = createUniqueId();
	var obj;
	var openDiv = '<div class="mw_layer noprint open"><div class="bg noprint"></div><div id="'+popupID+'" class="noprint ctlContainer">' + html + '</div></div>';
	$("body").append(openDiv);

	// 레이어 설정
    obj = $("#"+popupID+" div:eq(0)");
    var handler = obj.find(".mw_title");
	obj.draggable({containment:"body", cursor:"move", handle:handler});
	initPositionLayer(obj);
	
	var bgHeight = $(".bg").height()-90;

	// contents 원래크기 기록
	var contentsDiv = $(".contents");
	var contentsHeight = contentsDiv.height();
	if(contentsDiv.attr("data-height")==undefined)	contentsDiv.attr("data-height", contentsDiv.height());
	if(contentsHeight<bgHeight)	contentsDiv.css("min-height", bgHeight);
		
	return obj;
}
//추가 윈도우 팝업2(아이디지정)
function openLayerPopupId(id) {
/*
	$("#"+id).show();
	
	// 레이어 설정	
    var obj = $("#"+id+" div:eq(0)");
    var handler = obj.find(".mw_title");
	obj.draggable({containment:"body", cursor:"move", handle:handler});
	initPositionLayer(obj);	
	*/
	var popupID = createUniqueId();
	var obj;
	
   var openDiv = '<div class="mw_layer noprint open"><div class="bg noprint"></div><div id="'+popupID+'" class="noprint ctlContainer">' + $("#"+id).html() + '</div></div>';
   $("body").append(openDiv);

	// 레이어 설정
    obj = $("#"+popupID+" div:eq(0)");
    var handler = obj.find(".mw_title");
	obj.draggable({containment:"body", cursor:"move", handle:handler});
	initPositionLayer(obj);
	
	var bgHeight = $(".bg").height()-90;

	// contents 원래크기 기록
	var contentsDiv = $(".contents");
	var contentsHeight = contentsDiv.height();
	if(contentsDiv.attr("data-height")==undefined){
		contentsDiv.attr("data-height", contentsDiv.height());
	}
	
	if(contentsHeight<bgHeight)
		contentsDiv.css("min-height", bgHeight);
		//contentsDiv.height(bgHeight);
	return obj;
}

function closeLayerPopup($obj){
	
	
	if($obj != undefined){
		//$obj.closest(".mw_layer").toggle(500);
		//setTimeout((function(){
			$obj.closest(".mw_layer").html("").remove();
		
			// contents 원래크기로 변경
			var contentsDiv = $(".contents");
			if(contentsDiv.attr("data-height")!=undefined){
				contentsDiv.css("minHeight", contentsDiv.attr("data-height")+"px");
				//contentsDiv.css("height", contentsDiv.attr("data-height")+"px");
			}
	//		})
		//,1000);
	}
}
/*$(document).ready(function(){
	$.ajaxHistory($("#wrap"), window.location.href.split("?")[0].split("#")[0]+"");
});*/

//주소 검색 요청 방법
//post1, post2, addr1, addr2 우편번호/주소/상세주소 필드명
/*function popSearchAddress(post1, post2, addr1, addr2){
	var param = "post1=" + post1 + "&post=" + post2 + "&addr1=" + addr1 + "&addr2=" + addr2;
	openLayerPopup("/erpweb/inc/popup/schAddress.apro", param );
}*/

// select option 동적생성
// 해당 url+param으로 요청하여 받은 데이터를 $targetObj(select)에 추가하면서 defaultValue값이 있으면 selected를 추가하고 addFunc있다면 addFunc에 요청받은 data를 실어 호출함 
function fn_changeSelectObject($targetObj, url, param, defaultValue, addFunc){
	$.post(url, param, function(data){
		if(data.status == "success"){
			var totalCnt = parseInt(data.totalCnt);
			
			$targetObj.find("option:gt(0)").remove();
			if(totalCnt != "0"){
				if(defaultValue == undefined) defaultValue = "";
				$targetObj.removeAttr("disabled");
				for(var i=0; i<totalCnt; i++){
					var value = data.list[i].value;
					var name = data.list[i].name;/*
					var salary1 = data.list[i].salary1;
					var salary2 = data.list[i].salary2;
					var salaryType = data.list[i].salaryType;
					var workTime = data.list[i].workTime;
										
					if(value != ""){
						if(salary2 != undefined){
							options = " options='" + salary1 + "," + salary2 + "'";
						}else{
							options = "";
						};
						selected = (defaultValue != "" && defaultValue == value) ? "selected" : "";
						$targetObj.append("<option value='" + value + "' " + selected + options + ">" + name + "</option>");
					}*/
					
					selected = (defaultValue != "" && defaultValue == value) ? "selected" : "";
					$targetObj.append("<option value='" + value + "' " + selected + ">" + name + "</option>");
					//console.log(name);
				}

				// 추가적으로 실행할 함수
				if(addFunc != undefined)
					addFunc(data);
			}
		}else{
			alert(data.msg);
		}
	}).fail(function(result){
		 errorCheck(result);
	});
}

//js 버젼 한글을 자소로 분리하는 함수.. 
//복모음과 복자음도 분리가 가능하도록 개선
function hangulToJaso(text)
{
  //초성(19자) ㄱ ㄲ ㄴ ㄷ ㄸ ㄹ ㅁ ㅂ ㅃ ㅅ ㅆ ㅇ ㅈ ㅉ ㅊ ㅋ ㅌ ㅍ ㅎ
  var ChoSeong = new Array ( 0x3131, 0x3132, 0x3134, 0x3137, 0x3138,
                0x3139, 0x3141, 0x3142, 0x3143, 0x3145, 0x3146, 0x3147, 0x3148,
                0x3149, 0x314a, 0x314b, 0x314c, 0x314d, 0x314e );
  //중성(21자) ㅏ ㅐ ㅑ ㅒ ㅓ ㅔ ㅕ ㅖ ㅗ ㅘ(9) ㅙ(10) ㅚ(11) ㅛ ㅜ ㅝ(14) ㅞ(15) ㅟ(16) ㅠ ㅡ ㅢ(19) ㅣ
  var JungSeong = new Array ( 0x314f, 0x3150, 0x3151, 0x3152, 0x3153,
                0x3154, 0x3155, 0x3156, 0x3157, 0x3158, 0x3159, 0x315a, 0x315b,
                0x315c, 0x315d, 0x315e, 0x315f, 0x3160, 0x3161, 0x3162, 0x3163 );
  //종성(28자) <없음> ㄱ ㄲ ㄳ(3) ㄴ ㄵ(5) ㄶ(6) ㄷ ㄹ ㄺ(9) ㄻ(10) ㄼ(11) ㄽ(12) ㄾ(13) ㄿ(14) ㅀ(15) ㅁ ㅂ ㅄ(18) ㅅ ㅆ ㅇ ㅈ ㅊ ㅋ ㅌ ㅍ ㅎ
  var JongSeong = new Array ( 0x0000, 0x3131, 0x3132, 0x3133, 0x3134,
                0x3135, 0x3136, 0x3137, 0x3139, 0x313a, 0x313b, 0x313c, 0x313d,
                0x313e, 0x313f, 0x3140, 0x3141, 0x3142, 0x3144, 0x3145, 0x3146,
                0x3147, 0x3148, 0x314a, 0x314b, 0x314c, 0x314d, 0x314e );
  var chars = new Array()
  var v = new Array();
  for (var i = 0; i < text.length; i++) 
  {
   chars[i] = text.charCodeAt(i);
   //// "AC00:가" ~ "D7A3:힣" 에 속한 글자면 분해  
   if (chars[i] >= 0xAC00 && chars[i] <= 0xD7A3) 
   {
    var i1, i2, i3;
 
    i3 = chars[i] - 0xAC00;
    i1 = i3 / (21 * 28);   
    i3 = i3 % (21 * 28);  
 
    i2 = i3 / 28;
    i3 = i3 % 28;   
 
    v.push(String.fromCharCode(ChoSeong[parseInt(i1)]));
       //복모음 분리
       switch(parseInt(i2))
       {
           case 9 : v.push('ㅗㅏ'); break;
        case 10 : v.push('ㅗㅐ'); break; 
           case 11 : v.push('ㅗㅣ'); break;
           case 14 : v.push('ㅜㅓ'); break;
           case 15 : v.push('ㅜㅔ'); break;
           case 16 : v.push('ㅜㅣ'); break;
           case 19 : v.push('ㅡㅣ'); break;         
        
           default : v.push(String.fromCharCode(JungSeong[parseInt(i2)]));
       }   
    //v.push(String.fromCharCode(JungSeong[parseInt(i2)]));
 
 
 
    if (i3 != 0x0000) // c가 0이 아니면, 즉 받침이 있으면
    {      
        //복자음 분리
        switch(parseInt(i3))
        {
            case 3 : v.push('ㄱㅅ'); break;
         case 5 : v.push('ㄴㅈ'); break; 
            case 6 : v.push('ㄴㅎ'); break;
            case 9 : v.push('ㄹㄱ'); break;
            case 10 : v.push('ㄹㅁ'); break;
            case 11 : v.push('ㄹㅂ'); break;
            case 12 : v.push('ㄹㅅ'); break;
            case 13 : v.push('ㄹㅌ'); break;
            case 14 : v.push('ㄹㅍ'); break;
            case 15 : v.push('ㄹㅎ'); break;
            case 18 : v.push('ㅂㅅ'); break;
         
            default : v.push(String.fromCharCode(JongSeong[parseInt(i3)])); 
        }
    }
 
   }
   else {
    v.push(String.fromCharCode(chars[i] ));
   }
  }

  return v.join("");
}

// 날짜 형태로 변경
function convertDate(val){
	if(val != undefined)
		if(val.length == 8){
			return val.substr(0,4) + "-" + val.substr(4,2) + "-" + val.substr(6,2);
		}else if(val.length == 6){
			return val.substr(0,4) + "-" + val.substr(4,2);
		}
	
	return "";
}

//날짜 형태로 변경(외국형식)
function convertDateEng(val){
	if(val != undefined)
		if(val.length == 8){
			return val.substr(4,2) + "/" + val.substr(6,2) + "/" + val.substr(0,4);
		}
	
	return "";
}

//날짜 형태로 변경
function convertDateCh(val, ch){
	if(val != undefined)
		if(val.length == 8){
			return val.substr(0,4) + ch + val.substr(4,2) + ch + val.substr(6,2);
		}
	
	return "";
}

//날짜 형태로 변경
function convertYM(val){
	if(val != undefined)
		if(val.length == 6){
			return val.substr(0,4) + "-" + val.substr(4,2);
		}
	
	return "";
}

// 날짜 계산 datediff
function datediff(sdate, edate){	
	var prevDay=new Date(sdate.substr(0,4), sdate.substr(5,2)-1, sdate.substr(8,2));
	var toDate=new Date(edate.substr(0,4), edate.substr(5,2)-1, edate.substr(8,2));
	var diff = new Date(toDate-prevDay);

	var msofaDay=1000*60*60*24
	return Math.floor((toDate.getTime()-prevDay.getTime())/(msofaDay));
}

// 채워넣기
function lPadding(val, char, len){
	var rtnVal = "";
	if(val.length<len && char!=""){
		var valLen = val.length;
		for(var i=0; i<len-valLen; i++){
			rtnVal += char;
		}
	}
	rtnVal += val;
	return rtnVal;
}


/**
 * @param inputString		: 대상
 * @param targetString	: 변경대상
 * @param replacement	: 바뀔내용
 * @returns
 */
function replaceAll(inputString, targetString, replacement){

	var v_ret=null;
	var v_regExp = new RegExp(targetString, "g"); 
	v_ret=inputString.replace(v_regExp,replacement);
	
	return v_ret;
}

function replaceHtml(contents){
	if(contents!=null){
		contents = replaceAll(contents,"\n", "<br>");       // 줄바꿈 처리
		contents = replaceAll(contents,"\u0020", "<temp>");
		return contents;
	}else{
		return '';
	}
}

function replaceW(contents){
	if(contents!=null){
		contents= replaceAll(contents,"<p>","");
		contents= replaceAll(contents,"</p>","");
		contents= replaceAll(contents,"<br>","\n");
		contents= replaceAll(contents,"<temp>","\u0020");
		return contents;	
	}else{
		return '';
	}
}

//레이어팝업 위치 설정
function initPositionLayer($id){
	var objWrap = $(".wrap");
	var heightDoc = objWrap.height(); // 문서높이
	var widthDoc = objWrap.width(); // 문서너비
	var heightWin = $(window).height(); // 창높이
	var widthWin = $(window).width(); // 창너비
	var layerHeight = $id.height(); // 레이어높이
	var layerWidth = $id.width(); // 레이어너비
	var top = $(document).scrollTop(); // 스크롤세로
	var left = $(document).scrollLeft(); // 스크롤가로
//	var top = $(".bg:eq(0)").offset().top; // 스크롤세로
//	var left = $(".bg:eq(0)").offset().left; // 스크롤가로
//alert([$id.closest(".bg").offset().top, top]);
//alert([$(".mw_defalut").offset().left, left]);
	if(widthDoc==0) widthDoc = $(document).width();
	if(heightDoc==0) heightDoc = $(document).width();

	if(widthWin<layerWidth) widthWin=widthDoc; // 가로는 출력내용이 많을경우 Doc 크기로 변경
	
	top += (heightWin-layerHeight)/2;
	left += (widthWin-layerWidth)/2;
	if(top<10) top=10; // 최소 10px
	if(left<10) left=10; // 최소 10px
	$id.css("top", top);
	$id.css("left", left);
	$id.parent().prev(".bg").height(heightDoc); // 불투명 스크린 문서크기만큼 height 리사이즈
	$id.parent().prev(".bg").width(widthDoc); // 불투명 스크린 문서크기만큼 width 리사이즈
//	$id.parent().toggle(false);
//	$id.parent().toggle(500);
}

//td에 해당하는 tr에 선택효과 추가
function selectedTr($td){
	var objTr = $td.closest("tr");
	if(objTr.attr("active")!="1"){
		// 기존 선택 제거
		var tr = objTr.closest("table").find("tr[active]");
		tr.removeAttr("active");
		tr.find("td").removeClass("selectedTr");
		
		// 선택
		objTr.find("td").addClass("selectedTr");
		objTr.attr("active","1");
	}
}

/*******************************************************************
*  1. 함수명    : openWin2
*  2. 입력값    : url:주소, xsize:이미지 너비, ysize:이미지 높이, scroll:스크롤여부[yes,no]
*  3. 리턴값    : 팝업
*  4. 특이사항    :
********************************************************************/
// 지정한 크기에 맞게 윈도우창 띄우기(url:주소, xsize:이미지 너비, ysize:이미지 높이, scroll:스크롤여부[yes,no])
function openWin(name, url,xsize,ysize,scroll){
  cx = window.screen.width;
  cy = window.screen.height;

  posx = (cx-xsize)/2;
  posy = (cy-xsize)/2-50;
  width = xsize;
  height = ysize;

  if (xsize>cx-100) width=cx-100;
  if (ysize>cy-100) height=cy-100;
  
  if(posy<0) posy=10
  
   win = open(url,name,"top="+posy+",left="+posx+",width="+width+",height="+height+",scrollbars="+scroll);
  
   if(win != null) win.focus();
}



// 기준 체크박스와 동일하게 하위 체크박스 변경
function fn_checkbox_all($obj, $target){
	var checked = $obj.is(":checked");
	var obj = $target.find(":visible :checkbox:not(:disabled)");
	obj.prop("checked", checked);
}

//사업자번호 포멧으로 변경
function convertBizNo(strBizNo){
	if(strBizNo.length>0){
		var bizNo1 = strBizNo.substring(0,3);
		var bizNo2 = strBizNo.substring(3,5);
		var bizNo3 = strBizNo.substring(5,10);
		strBizNo = bizNo1 + "-" + bizNo2 + "-" + bizNo3;
	}
	
	return strBizNo;
}

// 두자리 채움
function num00(val){	
	if(val!=undefined){
		val = val.toString();
		if(val.length==1)
			return "0" + val;
		else
			return val;
	}else
		return "";
}

// ajax싱크 변경
function ajaxSync(status){
	$.ajaxSetup({async:!status});
}
ajaxSync(false)
function initPopLayerPos(){
	for(var i=1; i<=uniqueID; i++){
		var id = "dynamicLayerID_"+i;
		initPositionLayer($("#"+id+" div:eq(0)"));
	}
}

/**
 * apro-calc=A-B, apro-key=A, apro-key=B
 * aprk-key가 A항목에 대한 값을 다 더하고
 * aprk-key가 B항목에 대한 값을 다 더하고
 * apro-key에 A-B 저장
 */
//인풋값 초기화
function fn_calInputClear($objDest){
	if($objDest != undefined){
		$objDest.find("input[apro-calc]").each(function(){
			$(this).val("0");
		});
	}else{
		$("input[apro-calc]").each(function(){
			$(this).val("0");
		});
	}
}

//인풋값 연산처리
function fn_calInputValue($objDest, $objSearch){
	if($objSearch == undefined)
		$objSearch = $("body");

	if($objDest.size()>0){
		var pointAfterLen = 0;
		$objDest.find("input[apro-calc]").each(function(){
			var attr = $(this).attr("apro-calc");
			var kind = "";
			if(attr.indexOf("-")>0){
				kind = "-";
			}else if(attr.indexOf("*")>0){
				kind = "*";
			}else if(attr.indexOf("/")>0){
				kind = "/";
			}else{
				kind = "+";
			}
			
			var spAttr = attr.split(kind);
			var op1 = spAttr[0];
			var valueOp1=0, valueOp2=0;
			
			$objSearch.find("input[apro-key="+ op1 +"]").each(function(){
				valueOp1 += replaceNumber($(this).val());	
				//console.log("1==>"+valueOp1);
			});
			
			if(attr.length>1 && (kind=="-" || kind=="+")){
				var op2 = spAttr[1];
				$objSearch.find("input[apro-key="+ op2 +"]").each(function(){				
					valueOp2 += replaceNumber($(this).val());	
					//console.log("2==>"+valueOp2);
				});
			}

			if(kind=="-")
				$(this).val(setComma(valueOp1-valueOp2));
			else if(kind=="*"){
				$(this).val(setComma(Math.floor(valueOp1*spAttr[1])));
			}else if(kind=="/")
				$(this).val(setComma(Math.floor(valueOp1/spAttr[1])));
			else
				$(this).val(setComma(valueOp1+valueOp2));
		});
	}
}

// container에 templete복사후 jsonData추가
// 참고 /info/basicInputBank.jsp
function addTempleteRow(container, templete, jsonData, direct){
	var record = templete.clone().show();
	for(var key in jsonData){
		var obj = record.find("[template-id="+ key + "]");
		if(obj != undefined){
			if(obj.is(":input")){
				obj.val(jsonData[key]);
			}else{
				obj.text(jsonData[key]);
			}
		}
	}
	
	if(direct=="first")
		container.prepend(record);
	else
		container.append(record);		
}

//container에서 key를 가진 항목을 검색하여 값을 destArray 배열에 담는다.
//참고 /info/basicInputBank.jsp
function getTempleteRow(destArray, container, key){
	container.each(function(idx){
		var record = $(this);
		var jsonData = {};
		for(var i=0; i<key.length; i++){
			var obj = record.find("[template-id="+ key[i] + "]");
			var value = "";
			if(obj != undefined){
				if(obj.is(":input")){
					value = obj.val();
				}else{
					value = obj.text();
				}
			}
			//console.log(i + " : " + key[i] + "=>" + value);
			jsonData[key[i]] = value;
		}
		destArray.push(jsonData);
	});
}

// 배열카피 
function arrayCopy(arr){
	var newArr = new Array();
	for(var i=0; i<arr.length; i++){
		if(typeof(arr[i]) == "object"){
			var varArr = {}
			for (var j in arr[i])
				varArr[j] = arr[i][j];
			newArr.push(varArr);
		}else if(typeof(arr[i]) == "array"){
			var varArr = new Array();
			for (var j=0; j<arr[i].length; j++)
				varArr.push(arr[i][j]);
			newArr.push(varArr);
		}else{
			newArr.push(arr[i]);
		}
	}
	return newArr;
}

// 모바일 체크
function checkMobile(){
    var device = new Array('iPhone', 'iPod', 'iPad', 'BlackBerry', 'Android', 'Windows CE', 'LG', 'MOT', 'SAMSUNG', 'SonyEricsson');
    var deviceName = "";
    for (var i=0; i<device.length; i++){
        if (navigator.userAgent.match(device[i]) != null){
            deviceName = device[i];
            break;
        }
    }
    return deviceName;
}

/**
 * 타임스탬프
 */
function timestamp()
{
	return Math.floor(new Date().getTime() / 1000);
}

/**
 * 한글유무
 */
function checkHangul(str){
	var len = 0;
	for(var i=0; i<str.length; i++){
		var code = str.charAt(i);
		if(escape(code).length>4) {
			
		}else{
			return false;
		}
	}
}
/* 카드번호 포멧 */
function cardFormat(no){
	if(no.length == 16){
		no = no.substring(0,4)+"-"+no.substring(4,8)+"-"+no.substring(8,12)+"-"+no.substring(12);
	}else if(no.length == 15){
		no = no.substring(0,4)+"-"+no.substring(4,10)+"-"+no.substring(10);
	}else if(no.length == 14){
		no = no.substring(0,4)+"-"+no.substring(4,10)+"-"+no.substring(10);
	}
	return no;
}

function accountBankFormat(comCd,no){
	if(comCd.length == 3) comCd = comCd.substring(1);
	if(no.length == 11){
		no = no.substring(0,3)+"-"+no.substring(3,5)+"-"+no.substring(5);
	}else if(no.length == 12){
		if(comCd == "88"){
			no = no.substring(0,3)+"-"+no.substring(3,6)+"-"+no.substring(6);
		}else if(comCd == "31"){
			no = no.substring(0,3)+"-"+no.substring(3,5)+"-"+no.substring(5,11)+"-"+no.substring(11);	
		}else if(comCd == "05" || comCd == "27"){
			no = no.substring(0,3)+"-"+no.substring(3,9)+"-"+no.substring(9);	
		}else if(comCd == "04"){
			no = no.substring(0,3)+"-"+no.substring(3,5)+"-"+no.substring(5,9)+"-"+no.substring(9);				
		}
	}else if(no.length == 13){
		if(comCd == "20"){
			no = no.substring(0,4)+"-"+no.substring(4,7)+"-"+no.substring(7);
		}else if(comCd == "32" || comCd == "11"){
			no = no.substring(0,3)+"-"+no.substring(3,7)+"-"+no.substring(7,11)+"-"+no.substring(11);	
		}
	}else if(no.length == 14){
		if(comCd == "04"|| comCd == "71"){
			no = no.substring(0,6)+"-"+no.substring(6,8)+"-"+no.substring(8);
		}else if(comCd == "03"){
			no = no.substring(0,3)+"-"+no.substring(3,9)+"-"+no.substring(9,11)+"-"+no.substring(11);	
		}else if(comCd == "81"){
			no = no.substring(0,3)+"-"+no.substring(3,9)+"-"+no.substring(9);
		}
	}
	return no;
}

/**
 * 팝업차단유무
 */
function checkDisabledPopup(){
	// 팝업확인
	var tempWindow = window.open("/refresh.apro", "temp", "top=0,left=0,width=50,height=50");	
	if(tempWindow==null){
		alert("팝업차단이 설정되어 있습니다.\n\n팝업차단 해제후에 다시 이용해주세요.\n\n팝업차단 해제하지 않을경우 결제결과를 확인할 수 없습니다.");
	}else{
		tempWindow.close();
	}	
}

/**
 * 팝업차단유무
 */
function checkDisabledPopupNew(fnc){
	$.get("/inc/popcheck.apro", function(data){
		var checkPopup = $("#checkPopup");
		if(checkPopup.size() == 0){
			$("body").append("<div id='checkPopup'></div>");
			checkPopup = $("#checkPopup");
		}
		checkPopup.append(data);
		
		if(st == true && fnc != undefined){
			fnc();
		}
	});
	
}

// 금액이 +인경우 true
function isPlus(val){
	return (replaceNumber(val)>=0) ? true : false;
}

/** 
 * 커서 관련 함수
 */
$.fn.getCursorPosition = function() {
    var input = this.get(0);
    if (!input) return; // No (input) element found
    if (document.selection) {
        // IE
       input.focus();
    }
    return 'selectionStart' in input ? input.selectionStart:'' || Math.abs(document.selection.createRange().moveStart('character', -input.value.length));
 };

$.fn.setCursorPosition = function(position){
    if(this.length == 0) return this;
    return $(this).setSelection(position, position);
};

$.fn.setSelection = function(selectionStart, selectionEnd) {
    if(this.length == 0) return this;
    input = this[0];

    if (input.createTextRange) {
        var range = input.createTextRange();
        range.collapse(true);
        range.moveEnd('character', selectionEnd);
        range.moveStart('character', selectionStart);
        range.select();
    } else if (input.setSelectionRange) {
        input.focus();
        input.setSelectionRange(selectionStart, selectionEnd);
    }

    return this;
};

$.fn.focusEnd = function(){
    this.setCursorPosition(this.val().length);
            return this;
};
/* 커서 관련 함수 */

// 특수문자 변경
function replaceSpecial(data){
	if(data!=null && data!=""){
		data = data.replace(/\"/, "″");
		data = data.replace(/\'/, "′");
	}
	return data;
}

// 북마크추가
function CreateBookmarkLink(){
    var title = document.title;
    var url = document.location.href;
 
    if(window.sidebar && window.sidebar.addPanel){
       /* Mozilla Firefox Bookmark - Works With Opening In A Side Panel Only */
        window.sidebar.addPanel(title, url, "");
    }else if(window.opera && window.print) {
        /* Opera Hotlist */
        alert("키보드의 Ctrl+D를 누른후 진행하세요");
        return true;
    }else if(window.external){
       /* IE Favorite */
        try{
            window.external.AddFavorite(url, title);
        }catch(e){
                   alert("키보드의 Ctrl+D를 누른후 진행하세요");
                }            
    }else{
      /* Other - Google Chrome, Safari */
        alert("키보드의 Ctrl+D를 누른후 진행하세요");
    }
}

//일자 계산 <a class="btnstyle1 vm" href="javascript:;" btnid="btnInputDate" data="today"><span>금일</span></a>
function calcSearchDate(data, baseDate){
	 var rtnDate = {}; 
	 var date = new Date();
	 var sdate = "";
	 var edate = "";
	 
	 if(baseDate != undefined && baseDate != ""){
		 date = new Date(baseDate);
	 }else if(data.indexOf("0") == -1 && data.indexOf("-") == -1){
		date = new Date($("#expendDate1 select[data-handler=selectYear]") .val(), 1, 1);
	 }
	 
	 var sdate = date.asString();
	 var edate = date.asString();
	 
	 if(data.indexOf("half") != -1 || data.indexOf("q") != -1){
		 var ar = {"1half":["0101","0630"], "2half":["0701", "1231"], "1q":["0101","0331"], "2q":["0401", "0630"], "3q":["0701", "0930"], "4q":["1001", "1231"]};
		 sdate = convertDate(date.getFullYear() + ar[data][0]);
		 edate = convertDate(date.getFullYear() + ar[data][1]);
		 
	 }else if(data.indexOf("d") != -1){
		 var data = data.replace("d", "")*1;
		 sdate = date.addDays(data).asString();
		 
	 }else if(data.indexOf("m") != -1 && data.indexOf("-") != -1){
		 var data = data.replace("m", "")*1;
		 sdate = date.addMonths(data).addDays(1).asString();

	 }else if(data.indexOf("m") != -1){
		 var data = data.replace("m", "")*1;
		 if(data == 0){
			 sdate = convertDate(date.asString("yyyymm") + "01");
			 edate = convertDate(date.asString("yyyymm") + num00(date.getDaysInMonth()));
		 }else{
			 sdate = convertDate(date.getFullYear() + num00(data) + "01");
			 var temp = new Date(sdate.split("-")[0],sdate.split("-")[1]-1,sdate.split("-")[2]);
			 edate = convertDate(date.getFullYear() + num00(data) + num00(temp.getDaysInMonth()));
		 }
	 }else if(data.indexOf("y") != -1){
		 var data = data.replace("y", "")*1;
		 sdate = convertDate(date.addYears(data).getFullYear() + "0101");
		 edate = convertDate(date.getFullYear() + "1231");
		 
	 }else if(data.substring(0,1) == "-" || data.substring(0,1) == "+"){
		 sdate = date.addDays(data).asString();
		 edate = sdate;		 
	 }
		 
	 /*
	 switch(data){
	   case "3d":
	 	sdate = date.addDays(-2).asString();
	 	break;
	  case "1w":
		  sdate = date.addDays(-6).asString();
		  break;
	  case "1m":
		  sdate = date.addMonths(-1).addDays(-1).asString();
		  break;
	  case "3m":
		  sdate = date.addMonths(-3).addDays(-1).asString();
		  break;
	  case "6m":
		  sdate = date.addMonths(-6).addDays(-1).asString();
		  break;
	  case "toYear":
	  	sdate = date.setDayOfYear(1).asString();
		date.setMonth(12);
		date.setDayOfYear(31);
		date.addMonths(-1);
		edate = date.asString();
		break;
	  case "today":
		 sdate = date.asString();
		 edate = sdate;		 
		 break;
	  case "preYear":
		  sdate = new Date(date.getFullYear()-1,0,1).asString();
		  edate = new Date(date.getFullYear()-1,11,31).asString();
		  break; 
		 
	  default:
		 if(data.substring(0,1) == "-" || data.substring(0,1) == "+"){
			 sdate = date.addDays(data).asString();
			 edate = sdate;		 
		 }
		 break;
	}*/
	 
	 rtnDate.sdate = sdate;
	 rtnDate.edate = edate;
	 
	 return rtnDate;
}

// 일자자동지정 버튼 그룹 추가
function createDateGroup(kind, pos){
	var code1 = {"0d":"금일", "-1m":"1개월", "-3m":"3개월", "-6m":"6개월", "0y":"금년", "-1y":"작년"};
	var code2 = {"0d":"금일", "-1d":"전일", "-3d":"3일전", "-7d":"7일전", "-15d":"15일전", "0y":"금년", "-1y":"작년"};
	var code3 = {"-1m":"1개월전", "-3m":"3개월전", "-6m":"6개월전", "-9m":"9개월전", "0y":"금년", "-1y":"작년"};
	var code4 = {"1q":"1/4분기", "2q":"2/4분기", "3q":"3/4분기", "4q":"4/4분기", "1half":"상반기", "2half":"하반기"};
	var code5 = {"0m":"금월", "1m":"1월", "2m":"2월", "3m":"3월", "4m":"4월", "5m":"5월", "6m":"6월", "7m":"7월", "8m":"8월", "9m":"9월", "10m":"10월", "11m":"11월", "12m":"12월"};
	var templete = '<a class="btnstyle1 vm btnDateGroup" href="javascript:;" data="#KIND#"><span>#TEXT#</span></a>&nbsp;';
	var btnHtml = "";

	if(kind == "DEFAULT"){
		for(var key in code1){
			btnHtml += templete.replace("#KIND#", key).replace("#TEXT#", code1[key]);	
		}
	}else if(kind == "DAILY"){
		for(var key in code2){
			btnHtml += templete.replace("#KIND#", key).replace("#TEXT#", code2[key]);	
		}
	}else if(kind == "MONTHLY"){
		for(var key in code3){
			btnHtml += templete.replace("#KIND#", key).replace("#TEXT#", code3[key]);	
		}
	}else if(kind == "KISU"){
		for(var key in code4){
			btnHtml += templete.replace("#KIND#", key).replace("#TEXT#", code4[key]);	
		}
	}else if(kind == "MONTHLY_FIX"){
		for(var key in code5){
			btnHtml += templete.replace("#KIND#", key).replace("#TEXT#", code5[key]);
		}
	}
	
	pos.html(btnHtml);
}

// 특수문자 확인
function checkSpecialChar(str){
	var regexp = /[{}?!\"']/;
	if(regexp.test(str)){
		alert("일부 특수문자는 이용할 수 없습니다.({}!\"')");
		return false;
	}
	return true;
}

/* 
 * 
 * 같은 값이 있는 열을 병합함
 * 
 * 사용법 : $('#테이블 ID').rowspan(0);
 * 
 */    
$.fn.rowspan = function(colIdx, isStats) {       
    return this.each(function(){      
        var that;     
        $('tr', this).each(function(row) {      
            $('td:eq('+colIdx+')', this).filter(':visible').each(function(col) {
                 
                if ($(this).html() == $(that).html()
                    && (!isStats 
                            || isStats && $(this).prev().html() == $(that).prev().html()
                            )
                    ) {            
                    rowspan = $(that).attr("rowspan") || 1;
                    rowspan = Number(rowspan)+1;
 
                    $(that).attr("rowspan",rowspan);
                     
                    // do your action for the colspan cell here            
                    $(this).hide();
                     
                    //$(this).remove(); 
                    // do your action for the old cell here
                     
                } else {            
                    that = this;         
                }          
                 
                // set the that if not already set
                that = (that == null) ? this : that;      
            });     
        });    
    });  
}; 
 
 
/* 
 * 
 * 같은 값이 있는 행을 병합함
 * 
 * 사용법 : $('#테이블 ID').colspan (0);
 * 
 */  
$.fn.colspan = function(rowIdx) {
    return this.each(function(){
         
        var that;
        $('tr', this).filter(":eq("+rowIdx+")").each(function(row) {
            $(this).find('th').filter(':visible').each(function(col) {
                if ($(this).html() == $(that).html()) {
                    colspan = $(that).attr("colSpan") || 1;
                    colspan = Number(colspan)+1;
                     
                    $(that).attr("colSpan",colspan);
                    $(this).hide(); // .remove();
                } else {
                    that = this;
                }
                 
                // set the that if not already set
                that = (that == null) ? this : that;
                 
            });
        });
    });
}

function ifnull(val, defaultValue){
	if(val == undefined || val == null || val == ""){
		return defaultValue;
	}else{
		return val;
	}
}

function removeTag( html ) {
	return (html!=undefined)? html.replace(/(<([^>]+)>)/gi, "").replace(/\n/gi,"").replace(/\t/gi," ").replace(/  /gi," ").replace(/  /gi," ").replace(/  /gi," ").replace(/  /gi," ").replace(/  /gi," "):"";
}

function ifnull(val, defaultValue){
	if(val == undefined || val == null || val == ""){
		return defaultValue;
	}else{
		return val;
	}
}

// 마지막 오픈중인 팝업 종료
function lastOpenLayerPopup(){
	var objPopup = $("[id^=dynamicLayerID_]");
	if(objPopup.size() != 0){		
		closeLayerPopup(objPopup.last());
	}
}
/* ############################
 * 자동 이벤트 등록
 * ############################
 */

$(document).ready(function(){
	$(window).resize(function(){tableScrollCheck()});
	// 패턴 검증 및 변경
	$("input[inputType!=comma]").live("focus", function(){
		if($(this).attr("inputType") != undefined){
			$.removeChar($(this), $(this).attr("inputType"));
		}
	});

	$("input[inputType!=comma]").live("blur", function(){
		if($(this).attr("inputType") != undefined){
			$.addChar($(this), $(this).attr("inputType"));
		}
	});
	
	// 숫자의 경우는 아래 처리
	$("body").on("focus", "input[inputType=comma]", function(e){
		$(this).attr("tempValue", $(this).val()); // 초기값 기억
		if(replaceNumber($(this).val())=="0")
			$(this).val("");
	});
	$("body").on("keyup", "input[inputType=comma]", function(e){	
		val = $(this).val().replace(/,/g, "");
		var signType = $(this).attr("signType");
		if(signType=="plus") val=val.replace("-", ""); // +기호만 허용
		
		//if(val!=0){
			var pos = $(this).getCursorPosition(); // 커서위치 보관
			var inc1 = $(this).val().length;
			if(val=="-")
				$(this).val(val);
			else
				$(this).val(setComma(val));
			
			var inc2 = $(this).val().length; // 증감만큼 위치 이동(콤마)			
			
			$(this).setCursorPosition(pos+inc2-inc1); // 커서위치 복구
		//}
	});
	
	$("body").on("keypress", "input[inputType=comma]", function(e){
		if(e.keyCode==13){
			$(this).blur();
			e.preventDefault();
		}else if(e.keyCode==43){ // + 한번에 *1000증가
			var maxlength = replaceNumber($(this).attr("maxlength"));
			var val = replaceNumber($(this).val().replace(/,/g, ""));
			var diff = (maxlength==0) ? 15-setComma(val*1000).length : maxlength-setComma(val*1000).length;  // 최소 15자리(콤마포함)
			if(val!=0 && diff>0)val *= 1000; 
			
			var pos = $(this).getCursorPosition(); // 커서위치 보관
			var inc1 = $(this).val().length;
			
			$(this).val(setComma(val));
			
			var inc2 = $(this).val().length; // 증감만큼 위치 이동(콤마)	
			$(this).setCursorPosition(pos); // 커서위치 복구
			e.preventDefault();
		}else if(!((e.keyCode >= 48 && e.keyCode <=57) || e.keyCode == 8 /* || e.keyCode == 46 소수점 */ || e.keyCode == 112 || e.keyCode == 45)){
			e.preventDefault();
		}
	});
	
	var dd=1;	
	$("body").on("blur", "input[inputType=comma]", function(e){
		var aaa = setComma(replaceNumber($(this).val()))
		$(this).val(aaa); // 공백은 0으로 채움
		if($(this).attr("tempValue")!=$(this).val()){
			$(this).trigger("change");
			$(this).attr("tempValue", $(this).val()); // 입력값기억
		}
	});
	
	// 다음 객체로 자동이동(auto는 근접한 input으로 자동이동)
	$("input[moveNext]").live("keyup", function(){
		var nextId = $(this).attr("movenext");
		var length = $(this).val().length;
		var maxLength = $(this).attr("maxlength");

		if(length >= maxLength)
			if(nextId != "auto")
				$("#" + nextId).focus();
			else{ 
				$(this).next("input[type=text],input[type=password]").focus();
			}
	});
	
	// 레이어 창닫기
	$("body").on("click", ".btnClosePopLayer", function(){
		closeLayerPopup($(this));
	});

	// ajax 처리시 블럭 및 에러
	var ajaxLoadingDiv = $("#loading_div");
	$(document).ajaxStart(function(){
		ajaxLoadingDiv.show();
		/* 
		$(this).data("ajaxRequest", true);

		// 1초초과시 로딩출력
		setTimeout(function(){
			var req = $(document).data("ajaxRequest");
			//console.log(req);
			if(req != undefined) ajaxLoadingDiv.show();
		}, ajaxLoadingMili);
		*/
	});
	
	$(document).ajaxStop(function(){
		ajaxLoadingDiv.hide();
		//$(this).removeData("ajaxRequest");
	});
	
	$(document).ajaxError(function(evt, req, sett){
		//if(console != undefined) console.log(req.status);
		 if(req.status!=0){
			 if(req.status==errorLogin){
				 location.href="/loginError.apro";
			 }else if(req.status==errorAuth){
				 location.href="/authError.apro";
			 }else if(req.status==errorService){
				 location.href="/serviceEnd.apro";
			 }else{
				 $.ajaxSetup({async:false});
				 if(req["status"]=="200"){
					 alert(req["responseText"]);
				 }else{
					 //alert("처리도중 오류가 발생하였습니다.\n잠시후 다시 이용해주세요.")
				 }
			 }
		 }
	}); 	
	//$.ajaxSetup({async:false});
	
	// 달력인풋 및 달력아이콘 클릭시
	if($.datepicker != undefined){
		$.datepicker.setDefaults({changeYear:true,changeMonth:true,showButtonPanel:true});
		$("body").on("focus", "input.date", function(){
			$(this).datepicker().datepicker("show");
		}).on("click", "img", function(){
			var input = $(this).prev("input.date");
			if(input.is(":disabled") == false){
				if(input.size()==0) input = $(this).prev(".dateym");;
				input.focus();
			}
		});
		
		// 년월
		$("body").on("focus", ".dateym", function(){
			var thisInput = $(this);
			$(this).datepicker(
					{dateFormat:"yy-mm"						
						,closeText:"닫기"
						,createTableDay: function(){
							var btnHtml = '<div style="margin:5px;"><button class="ui-datepicker-close ui-state-default ui-priority-primary ui-corner-all" style="width:100%;line-height:40px;" type="button" data-event="click" data-handler="applyDate">날짜선택</button></div>';
							return btnHtml;
						}/*,createTableDay: function(){
							var btnHtml = '';
							return btnHtml;
						}*/,beforeShow:function () {
					        var selectDate = $(this).val();
					        if(selectDate!=""){
								var tempDate = $(this).val().split("-");
						        var year = Number(tempDate[0]);
						        var month = Number(tempDate[1]) - 1;
						        $(this).datepicker( "option", "defaultDate", new Date(year, month, 1) );
						        $(this).val(selectDate);
					        }
					    }/*
					    ,onClose:function(dateText, inst){
					    	var month = $("#ui-datepicker-div .ui-datepicker-month :selected").val();
							var year = $("#ui-datepicker-div .ui-datepicker-year :selected").val();
							$(this).datepicker( "option", "defaultDate", new Date(year, month, 1) );
							$(this).datepicker('setDate', new Date(year, month, 1));
							var callback = thisInput.attr("apro-callback");
							
							if(typeof(eval(callback))=="function"){
								eval(callback)();
							}
					    }
					    */

					});
		});
		
		// 확장 달력
		$("body").on("focus", "input.expenddate", function(){
			var expenddate = $(this).attr("apro-expenddate");	
			var date1 = expenddate.split(",")[0];	
			var date2 = expenddate.split(",")[1];
			fn_showExpendDate(date1, date2);
			
		}).on("click", "img", function(){
			var input = $(this).prev("input.expenddate");
			if(input.is(":disabled") == false){
				if(input.size()!=0)	input.focus();
			}
		});
	}
	
	// 리사이즈의 경우 조정
	$(window).resize(function(){
		initPopLayerPos();
	})
});
