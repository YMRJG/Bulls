var GaejungInfo = {
	info: [
	       // 계정코드:계정명
	       {cd:8, nm:'외상매출금', kind:'MISU', method:'MI', chulib:'M'},
	       {cd:20, nm:'미수금', kind:'MISU', method:'MI'},
	       {cd:152, nm:'외상매입금', kind:'MIJI', method:'MI', chulib:'M'},
	       {cd:154, nm:'미지급', kind:'MIJI', method:'MI'},
	       {cd:3, nm:'보통예금', kind:'BANK', method:'BANK'},
	       {cd:5, nm:'정기예적금', kind:'BANK', method:'BANK'},
	       {cd:870, nm:'신용카드', kind:'CREDIT', method:'CARD'},
	       {cd:871, nm:'체크카드', kind:'CHECK', method:'CARD'},
	       {cd:10, nm:'받은어음', kind:'BILL', method:'BILL'},
	       {cd:153, nm:'지급어음', kind:'BILL', method:'BILL'},
		  ]
	,

	// 인덱스를 통한 계정 정보 조회
	getInfoDirect:function(index){
		var info = GaejungInfo.info[index];
		if(info != undefined)
			return info;
		else 
			return null;
	},
	
	// 계정번호가 속한 정보 조회
	getInfo:function(gcSeq){
		var obj;
		var info = GaejungInfo.info;
		for(var i=0; i<info.length; i++){
			if(info[i] == undefined) break;
			var temp = info[i].cd;
			if(temp == gcSeq){
				obj = info[i];
				break;
			}
		}
		
		return obj;
	},
	
	// 계정번호로 그룹체크
	check:function(gcSeq){
		var nm = "";
		var info = GaejungInfo.getInfo(gcSeq);	
		if(info != null){
			nm = info.method;
		}
		
		return nm;
	},
	
	// 계정 체크
	checkKey:function(gcSeq, key, method){
		var info = GaejungInfo.getInfo(gcSeq);
		if(info != null && info[key] == method){
			return true;
		}
		return false;
	},
	
	// 계정명 조회
	getName:function(gcSeq){
		var info = GaejungInfo.getInfo(gcSeq);
		if(info != null)
			return info[gcSeq];
		
		return "";		
	},
	
	// 외상관련 계정 조회
	getRemainCd:function(transType, chulIb){
		var gaejungInfo = {};
		if(transType=="PLUS"){
			if(chulIb=="M")
				gaejungInfo = GaejungInfo.getInfoDirect(0);
			else
				gaejungInfo = GaejungInfo.getInfoDirect(1);
				
		}else if(transType=="MINUS"){
			if(chulIb=="M")
				gaejungInfo = GaejungInfo.getInfoDirect(2);
			else
				gaejungInfo = GaejungInfo.getInfoDirect(3);
		}
		
		return gaejungInfo;
	},
	
	// 외상이 매출/매입관련 여부 조회 (M 또는 공백)
	getChulIb:function(gcSeq){
		var info = GaejungInfo.getInfo(gcSeq);
		if(info == undefined || info.chulib == undefined)
			return "";
		else
			return info.chulib;
	},
	
	// 미수금/미지급 계정 체크
	isRemain:function(gcSeq){
		return GaejungInfo.checkKey(gcSeq, "method", "MI");	
	},
	
	// 통장 계정 체크
	isBank:function(gcSeq){
		return GaejungInfo.checkKey(gcSeq, "method", "BANK");
	},
	
	// 카드 계정 체크
	isCard:function(gcSeq){
		return GaejungInfo.checkKey(gcSeq, "method", "CARD");
	},
	
	// 어음 계정 체크
	isBill:function(gcSeq){
		return GaejungInfo.checkKey(gcSeq, "method", "BILL");
	},
	
	// 신용카드 계정 체크
	isCreditCard:function(gcSeq){
		return GaejungInfo.checkKey(gcSeq, "kind", "CREDIT");
	},
	
	// 체크카드 계정 체크
	isCheckCard:function(gcSeq){
		return GaejungInfo.checkKey(gcSeq, "kind", "CHECK");
	}
};
