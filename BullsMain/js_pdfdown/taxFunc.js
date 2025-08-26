// commonUtil.js
// date.js 

// 세법관련 필요함수
function clsTax(){
	
	// 전자세금계산서 발행 및 수정시 거래일자의 다음달 10일까지만 가능(true:가능, false:불가능)
	this.taxBillPublishDate = function(checkDate){
		var today = new Date(); // 오늘
		var todayDt = today.asString("yyyymmdd");
		
		if(checkDate.length==8){ // 20140101형태
			checkDate = convertDate(checkDate);
		}
		var startDt = new Date(checkDate); // 거래일자
		var tempDt = startDt.addMonths(1); // 다음달
		
		// 발행 및 수정 dday
		var year = tempDt.getFullYear();
		var mon = tempDt.getMonth()+1;
		var endDt = year+num00(mon)+"10"; 
		
		var rtnData = {};
		rtnData.status = endDt>todayDt;
		rtnData.dt = checkDate;
		rtnData.endDt = convertDate(endDt);
		rtnData.message = "작성일자 [" + rtnData.dt + "]은 세금계산서 발행 및 수정일자 [" + rtnData.endDt + "]까지만 가능합니다.\n\n현재는 발행 및 수정이 불가능합니다.";
		
		// dday 미초과시(발행가능)
		return rtnData;
	};	
	
	this.checkTaxBillPublish = function(checkDate){
		var taxInfo = this.taxBillPublishDate(checkDate);
		if( taxInfo.status == false){
			alert(taxInfo.message);
			return false;
		}
		return true;
	};

	// 예정일신고에 대한 누락분 처리영역 활성화
	this.showTaxInvoiceNoo = { 
			"start" : function(date){
							date = date.split("-");
							if("01,02,03,07,08,09".indexOf(date[1])!=-1){ // 예정일때만 노출
								if(this.trueFunc!=null) this.trueFunc();
							}else{
								if(this.falseFunc!=null) this.falseFunc();
							}
						}
			,"trueFunc" : null
			,"falseFunc" : null
			,"nooDt" : function(date){
				date = date.split("-");
				if("01,02,03".indexOf(date[1])!=-1){
					return date[0] + "-04-01"; // 다음 확정으로
				}else{
					return date[0] + "-10-01"; // 다음확정으로
				}
			}
	};
	
	// 종소세
	this.calcJongso = function(price){
		// 과세표준(start, end), 세율(tax), 누진공제액(nujin)
	    // 종소세 = 과세표준 * 세율 - 누진공제액
		var ar = [{start:0, end:12000000, tax:6, nujin:0, text:"1천 2백만 이하"},
		          {start:12000001, end:46000000, tax:15, nujin:1080000, text:"1천 2백만 초과 ~ 4천 6백만 이하"},
		          {start:46000001, end:88000000, tax:24, nujin:5220000, text:"4천 6백만 초과 ~ 8천 8백만 이하"},
		          {start:88000001, end:150000000, tax:35, nujin:14900000, text:"8천 8백만 초과 ~ 1억 5천만 이하"},
		          {start:150000001, end:0, tax:38, nujin:19800000, text:"1억 5천만 초과"}
		          //{start:150000001, end:0, tax:38, nujin:19400000} // 2014년도이전
		          ];
		
		var napbuPrice = {};
		for(var i=0; i<ar.length; i++){
			if(ar != undefined){
				var start = ar[i].start;
				var end = ar[i].end;
				var tax = ar[i].tax;
				var nujin = ar[i].nujin;
				var text = ar[i].text;
				ar[i].standard = (start==0) ? setComma(end) + " 이하" : (end==0) ?  setComma(start) + " ~ " : setComma(start) + " ~ " + setComma(end);
	
				if(price<=end || end==0){
					var calcPrice = Math.floor(price * (tax / 100) - nujin);
					if(calcPrice<0) calcPrice = 0;
					napbuPrice.price = price;
					napbuPrice.calcPrice = calcPrice;
					napbuPrice.tax = tax;
					napbuPrice.nujin = nujin;
					napbuPrice.text = text;
					break;
				}
			}
		}
		
		// 과세표준텍스트
		for(var i=0; i<ar.length; i++){
			if(ar != undefined){
				var start = ar[i].start;
				var end = ar[i].end;
				ar[i].standard = (start==0) ? setComma(end) + " 이하" : (end==0) ?  setComma(start) + " ~ " : setComma(start) + " ~ " + setComma(end);
			}
		}		
		napbuPrice.table = ar;
		
		return napbuPrice;
	};
	
	// 법인세
	this.calcBubin = function(price){
		// 과세표준(start, end), 세율(tax), 누진공제액(nujin)
	    // 종소세 = 과세표준 * 세율 - 누진공제액
		var ar = [{start:0, end:200000000, tax:10, nujin:0, text:"2억 이하"},
		          {start:200000001, end:20000000000, tax:20, nujin:20000000, text:"2억 초과 ~ 20억 미만"},
		          {start:20000000001, end:0, tax:22, nujin:420000000, text:"20억초과"},
		          ];
		
		var napbuPrice = {};
		for(var i=0; i<ar.length; i++){
			if(ar != undefined){
				var start = ar[i].start;
				var end = ar[i].end;
				var tax = ar[i].tax;
				var nujin = ar[i].nujin;
				var text = ar[i].text;
				if(price<=end || end==0){
					var calcPrice = Math.floor(price * (tax / 100) - nujin);
					if(calcPrice<0) calcPrice = 0;
					napbuPrice.price = price;
					napbuPrice.calcPrice = calcPrice;
					napbuPrice.tax = tax;
					napbuPrice.nujin = nujin;
					napbuPrice.text = text;
					break;
				}
			}
		}
		
		// 과세표준텍스트
		for(var i=0; i<ar.length; i++){
			if(ar != undefined){
				var start = ar[i].start;
				var end = ar[i].end;
				ar[i].standard = (start==0) ? setComma(end) + " 이하" : (end==0) ?  setComma(start) + " ~ " : setComma(start) + " ~ " + setComma(end);
			}
		}		
		napbuPrice.table = ar;
		return napbuPrice;		
	}
			
}
