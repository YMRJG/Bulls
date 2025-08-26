if(window.console != undefined){
	window.console.log("%c성공하세요.com의 소스를 불법으로 이용하거나 개발모드에서 복사하는 행위는 불법으로 간주합니다.", "background: red; color: yellow; font-size: x-large");
}

ajaxSync(false)
var scrapParam = {};
var AproScrap = {
	timeout : 540,
	postTimeOut : 600000, 
	install : "none",
	installUrl : "/common/FSWSSetup.exe",
	installChecking : false,
	scrapChecking : false,
	scrapCallCnt : 0,
	scrapCallMaxCnt : 5,
	DebugLog : true,
	popupID : "",
	userInfoPram : {},
	progressShow : true,
	financeCd:{
		card:{"01":16,"02":11,"10":18,"03":14,"04":13,"31":17,"36":26,"32":12,"34":21,"35":28,"26":19},
		cardNm:{"하나(구 외환)":"34",	"롯데카드":"31","비씨카드":"01","신한카드":"10","삼성카드":"04","현대카드":"32","하나카드":"34","농협NH카드":"35","KB카드":"02","국민카드":"02","우리카드":"36","씨티카드":"26","BC카드":"01","다이너스":"08","아맥스":"09"},
		cardMaxSchPeriod : {"01":{company:24,individual:4},"02":{company:12,individual:6},"10":{company:3,individual:3},"03":{company:3,individual:3},"04":{company:3,individual:12},"31":{company:3,individual:6},"36":{company:3,individual:12},"32":{company:3,individual:3},"34":{company:3,individual:12},"35":{company:12,individual:12},"26":{company:3,individual:18}}
	},
	/**
	 * 설치 유무 정보 초기화 함수
	 */
	installReset : function(){
		sessionStorage.removeItem("SCRAP_INSTALL");
	},
	installDownload : function(){
		location.href=this.installUrl;
	},
	installGuide : function(){
		var divHtml = '<div id="noticeScrapLayer" class="mwin_layer">';
		divHtml +='		<div class="mw_defalut" style="width:750px;top:50%;left:50%;margin-top:-312px;margin-left:-375px;" id="">';
		divHtml +='			<div class="mw_title" id="handle">';
		divHtml +='			<div class="mw_title_lt"></div>';
		divHtml +='			<h1 class="mw_title_mid" style="width:736px;">';
		divHtml +='				<span class="title">프로그램 설치 안내</span>';
		divHtml +='				<a href="#" class="close_layer btnClosePopLayer"><img src="/erp/img/layer/btn_mw_close.png" alt="레이어 닫기"></a>';
		divHtml +='			</h1>';
		divHtml +='			<div class="mw_title_rt"></div>';
		divHtml +='			<div class="mw_title_line"></div>';
		divHtml +='		</div>';
		divHtml +='		<div class="mw_contents">';
		divHtml +='			<div class="boardview">';
		divHtml +='				<div class="search_box">';
		divHtml +='					<p class="notiTitle">거래 자동수집 기능을 이용하시기 위해서는<br><strong style="color:#06f;">성공 스크래핑 프로그램의 설치가 필요</strong>합니다.</p>';
		divHtml +='					<p class="b" style="font-size:14px;margin:5px auto;">프로그램 설치방법</p>';
		divHtml +='					<ul class="scrapNoticeTxt">';
		divHtml +='						<li>1. 아래 [<strong style="color:#06f;">프로그램 다운로드</strong>] 버튼을 클릭하여 프로그램을 다운로드 받습니다.</li>';
		divHtml +='						<li>2. 다운받은 파일을 클릭하여 설치합니다.</li>';
		divHtml +='						<li>3. 설치 완료 후 <strong style="color:#06f;">브라우져를 종료 후 다시 접속</strong> 합니다.</li>';
		divHtml +='						<li>4. 이제 성공하세요.com에서 자동수집 기능을 사용하실 수 있습니다.</li>';
		divHtml +='						<li>*. 프로그램 설치 후에도 해당 메세지가 나오면 확인하기를 눌러주세요  <a href="javascript:AproScrap.installReCheck();" class="btnStyle02">설치 유무 체크하기</a></li>';
		divHtml +='					</ul>';
		divHtml +='					<div class="ac mt10 mb10">';
		divHtml +='						<a href="javascript:AproScrap.installDownload();"><img onmouseover="this.src=\'/erp/img/btn/btn_fswsDown_hover.png\'" onmouseout="this.src=\'/erp/img/btn/btn_fswsDown.png\'" alt="" src="/erp/img/btn/btn_fswsDown.png" style="margin:5px auto;"></a>';
		divHtml +='					</div>';
		divHtml +='				</div>';
		divHtml +='			</div>';
		divHtml +='		</div>';
		divHtml +='		<div class="mw_btm">';
		divHtml +='			<div class="mw_btm_lt"></div>';
		divHtml +='			<div class="mw_btm_mid" style="width:736px;"></div>';
		divHtml +='			<div class="mw_btm_rt"></div>';
		divHtml +='		</div>';
		divHtml +='	</div>';
		divHtml +='</div>';
		
		
		
		this.popupID = createUniqueId();
		var obj;
		var openDiv = '<div class="mw_layer noprint open"><div class="bg noprint"></div><div id="'+this.popupID+'" class="noprint ctlContainer">' + divHtml + '</div></div>';
		$("body").append(openDiv);

		// 레이어 설정
	    obj = $("#"+this.popupID+" div:eq(0)");
	    var handler = obj.find(".mw_title");
		obj.draggable({containment:"body", cursor:"move", handle:handler});
		initPositionLayer(obj);
		
		var bgHeight = $(".bg").height()-90;

		// contents 원래크기 기록
		var contentsDiv = $(".contents");
		var contentsHeight = contentsDiv.height();
		if(contentsDiv.attr("data-height")==undefined)	contentsDiv.attr("data-height", contentsDiv.height());
		if(contentsHeight<bgHeight)	contentsDiv.css("min-height", bgHeight);
	},
	
	navigatorInfo : function(){
		var info = {};
		var word; 
		var version = "N/A"; 
		
		var agent = navigator.userAgent.toLowerCase(); 
		var name = navigator.appName; 
		
		if (agent.indexOf("chrome") != -1) info.name = 'Chrome'; 
		if (agent.indexOf("opera") != -1) info.name = 'Opera'; 
		if (agent.indexOf("staroffice") != -1) info.name = 'Star Office'; 
		if (agent.indexOf("webtv") != -1) info.name = 'WebTV'; 
		if (agent.indexOf("beonex") != -1) info.name = 'Beonex'; 
		if (agent.indexOf("chimera") != -1) info.name = 'Chimera'; 
		if (agent.indexOf("netpositive") != -1) info.name = 'NetPositive'; 
		if (agent.indexOf("phoenix") != -1) info.name = 'Phoenix'; 
		if (agent.indexOf("firefox") != -1) info.name = 'Firefox'; 
		if (agent.indexOf("safari") != -1) info.name = 'Safari'; 
		if (agent.indexOf("skipstone") != -1) info.name = 'SkipStone'; 
		if (agent.indexOf("msie") != -1) info.name = 'Internet Explorer'; 
		if (agent.indexOf("netscape") != -1) info.name = 'Netscape'; 
		if (agent.indexOf("mozilla/5.0") != -1) info.name = 'Mozilla'; 
		
		 // IE old version ( IE 10 or Lower ) 
		if ( name == "Microsoft Internet Explorer" ) word = "msie "; 
		else { 
			 // IE 11 
			if ( agent.search("trident") > -1 ){
				info.name = 'Internet Explorer';
				word = "trident/.*rv:"; 
			// Microsoft Edge  
			}else if ( agent.search("edge/") > -1 ){
				info.name = 'Internet Explorer';
				word = "edge/"; 
			} 
		}
		var reg = new RegExp( word + "([0-9]{1,})(\\.{0,}[0-9]{0,1})" ); 
		
		if (  reg.exec( agent ) != null  ) info.version = RegExp.$1 + RegExp.$2; 
		
		return info; 
	},
	check : function(showGuide){
		var nInfo = this.navigatorInfo();
		
		if(this.install == "no"){
//			if(nInfo.name == "Internet Explorer"){
//				alert("수집 모듈을 설치 또는 업데이트 하시기 바랍니다.");
//			}else{
				if(showGuide != undefined && showGuide == true){
					if(sessionStorage.getItem("SCRAP_INSTALL") == null){
						AproScrap._testCall();
						alert("프로그램 설치 유무를 체크 하고 있습니다. \n\n잠시 후 다시 실행 해 주시기 바랍니다.");
					}else{
						this.installGuide();
					}
				}
//			}
		}else if(this.install == "none"){
			AproScrap._testCall();
			alert("프로그램 설치 유무를 체크 하고 있습니다. \n\n잠시 후 다시 실행 해 주시기 바랍니다.");
		}
		return this.install;
	},
	installReCheck : function(){
		sessionStorage.removeItem("SCRAP_INFO");
		sessionStorage.removeItem("SCRAP_INSTALL");
		this.install = "none";
		this.installCheck();
		$("#"+this.popupID).find(".btnClosePopLayer:first").trigger("click");
	},
	installFinsh : function(){
		
	},
	AutoInstallCheck : function(){
		var SCRAP_INFO = sessionStorage.getItem("SCRAP_INFO");	
		if(SCRAP_INFO ==  null){
			this.installChecking = true;
			$.ajax({
	            type: "GET",
	            url: "/erpweb/scrap/info.apro",
	            dataType: "script",
	            async: false,	
	            timeout: 3000,
	            success: function (script, textStatus) {
	            	AproScrap._testCall();
	            },
	            error: function (res, status) {
	            	console.log("ScrapInfo fail");
	            }
			});
			
			/*
			
			$.getScript("/erpweb/scrap/info.apro")
				.done(function(){AproScrap._testCall();})
				.fail(function(){console.log("ScrapInfo fail");}
			);
			*/
		}else{
			$.extend(AproScrap,{"urlInfo":JSON.parse(SCRAP_INFO)});
			var install  = sessionStorage.getItem("SCRAP_INSTALL");
			if(install == null){
				this._testCall();
			}else{
				this.install = install;
			}
		}
	},
	/**
	 * 설치 설치 유무 체크
	 */
	
	installCheck : function(){
		var SCRAP_INFO = sessionStorage.getItem("SCRAP_INFO");	
		if(SCRAP_INFO ==  null){
			this.installChecking = true;
			$.getScript("/erpweb/scrap/info.apro")
				.done(function(){AproScrap._testCall();})
				.fail(function(){console.log("ScrapInfo fail");}
			);
		}else{
			$.extend(AproScrap,{"urlInfo":JSON.parse(SCRAP_INFO)});
			var install  = sessionStorage.getItem("SCRAP_INSTALL");
			if(install == null){
				this._testCall();
			}else{
				this.install = install;
			}
		}
	},
	/**
	 * 파라메터 조합 함수
	 * @param paramInfo
	 * @returns
	 */
	_param : function(paramInfo,flag){
		var param="";
		var type = (paramInfo!=undefined)?typeof paramInfo:"";
		if(type === "string"){
			param = (flag == undefined || !flag) ? "service_key="+ this.urlInfo.SCRAP_KEY +"&"+ paramInfo :  paramInfo;
		}else if(type === "object"){
			if(!$.isArray(paramInfo))for (var key in paramInfo) param += (key=="online_web_pwd")? "&"+key+"="+paramInfo[key].replace(/#/g,"%23"):"&"+key+"="+paramInfo[key];
			param = (param!="")?param.substring(1):"";
			if(flag == undefined || !flag) param += "&service_key="+ this.urlInfo.SCRAP_KEY;
		}
		param += "&timeout="+this.timeout;
		return param;
	},
	/**
	 * 프로그램 통신 체크
	 */
	_testCall : function(){
		this.Post(
				this.urlInfo.SCRAP_URL, 
				this._param("sid=0000000000"), 
				function(){	
					sessionStorage.setItem("SCRAP_INSTALL","ok");
					AproScrap.install = "ok";
				},
				function(res, status){	
					sessionStorage.setItem("SCRAP_INSTALL","no");
					AproScrap.install = "no";
				}
		);
	},
	/**
	 * 스크래핑 조회 요청
	 * @param param : 파라메터
	 * @param callBack : 콜백 함수
	 * @param opt : 설치 조회 체크 메세지 출력 여부 true/false
	 * @param errBack : 장애시 함수
	*/
	Debug : function(param){
		if(!this.DebugLog) return;
		var type = typeof param;
		var rPara = "";
		if(type == "object"){
			rPara = "data="+JSON.stringify(param);
		}else if(type = "string"){
			var data = {};
			var p = param.split("&");
			for(var i=0;i<p.length;i++){
				try{
					var d = p[i].split("=");
					data[d[0]] = d[1];
				}catch(e){
					data.data = param;
				}
			}
			rPara = "data="+JSON.stringify(data);
		}
		rPara = rPara.replace(/%/g,' ');
		this.Post("/erpweb/scrap/debug.apro", rPara, function(){}, null, true);
	},
	Scrap : function(param, ScrapCallBack, opt, ScrapErrBack){
		this.scrapCallCnt++;
		if(this.install == "ok"){
			this.installChecking = true;
			this.Debug(param);
			this.PostJsonP(
				this.urlInfo.SCRAP_URL, 
				this._param(param), 
				function(data){
					AproScrap.Debug(data);
					try{
						if(typeof data === "string") data = JSON.parse(data);
					}catch(e){
						AproScrap.Debug("JSON Parse Error : "+ data);
					}
					if(data.errCode == "000"){ ScrapCallBack(data);
					}else if(data.errCode == "203"){
						AproScrap.Alert("대기 "+AproScrap.timeout+"초를 초과 하였습니다. \n\n거래량이 많아 통신 유지 시간을 초과 되는 경우 \n조회 기간을 짧게 조회 하시기 바랍니다.");
						if(ScrapErrBack!=undefined)ScrapErrBack(data);
/*					}else if(data.errCode == "001"){
						AproScrap.Alert("요청한 기간에 해당하는 승인내역이 없습니다. \n\n금융사별 조회 가능기간을 확인 하십시요");
						if(ScrapErrBack!=undefined)ScrapErrBack(data);
*/
					}else if(data.errCode == "204"){
						AproScrap.Alert("해당 사이트가 변경되었거나 통신상의 문제일 수 있습니다.\n\n조회 기간을 짧게 조회 하시거나 잠시 후 다시 시도해 주십시오.");
						if(ScrapErrBack!=undefined)ScrapErrBack(data);
					}else{
						AproScrap.Alert("에러 코드 : "+data.errCode+"\n\n에러 메세지 : "+data.errMsg);
						if(ScrapErrBack!=undefined)ScrapErrBack(data);
					}
					AproScrap.installChecking = false;
				},
				function(data) {
					AproScrap.Debug(data);
					AproScrap.Alert( "수집 모듈을 업데이트 또는 삭제 후 재설치 하시기 바랍니다." );
//					AproScrap.Alert( "AproScrap fail" );
					AproScrap.installChecking = false;
					if(ScrapErrBack!=undefined)ScrapErrBack(data);
				}
			);
		}else if (this.install == "no"){
			this.Alert("자동 수집 프로그램이 설치 되어 있지 않습니다.");
		}else{
			if(opt==undefined || opt==true) this.Alert("설치 유무를 체크 중입니다. \n\n잠시만 기다려 주십시요");
			if(!this.installChecking) this.installCheck();
			if(this.scrapCallCnt < this.scrapCallMaxCnt) setTimeout(function(){AproScrap.Scrap(param, callBack)},5000);
			else this.Alert("자동 수집 프로그램이 설치 유무가 확인 되지 않습니다.");
		}
	},
	/**
	 * 카드 공여기간 조회
 	 * @param cardCd : 카드사 코드
 	 * @param month : month (2월 : 02)
 	 * @param day : day (1일 : 01)
 	 * @param callBack : 
	 */
	financePeriod:function(cardCd,month,day,callBack){
		this.Post(
			this.urlInfo.COMCD_URL, 
			"sc="+type, 
			function(data){
				if(data.status == "success")callBack(data);
				else AproScrap.Alert(data.msg);
			},
			function(){
				AproScrap.Alert( "TypeInfo fail" );
			},
			false
		);
	},
	/**
	 * 금융사 조회
 	 * @param type : 코드 (은행:bank , 카드사:card)
 	 * @param callBack : 코드 (은행:bank , 카드사:card)
	 */
	ComCd : function(type,callBack){
		this.Post(
				this.urlInfo.COMCD_URL, 
				"sc="+type, 
				function(data){
					if(data.status == "success")callBack(data);
					else AproScrap.Alert(data.msg);
				},
				function(){
					AproScrap.Alert( "TypeInfo fail" );
				},
				false
			);
	},
	/**
	 * 
	 * @param sc  : 1 - bank, 2 - card, 90 - 국세청 , 99 - 여신협회 
	 * @param ComCode : DB 코드 (은행/카드사)
	 * @param ComType : A - 개인 , B - 법인
	 * @param actionCode : 은행 - 계좌 종류 코드
	 *                     카드 - 전체카드 조회 : 00
	 *                           사용한도 조회 : 04(개인), 24(법인)
	 *                           승인내역조회 : 05(개인), 25(법인)
	 *                           청구서조회    : 15(개인), 35(법인)
	 *                           매입내역조회 :          36(법인)
	 *                     국세청  사업장 과세유형조회 : 0001
	 *                           세금계산서 거래처관리 : 0104
	 *                           세금계산서 내역상세조회 : 0103
	 *                           세금계산서 매출목록조회 : 0102
	 *                           세금계산서 합계표조회 : 0105
	 *                           세금계산서 회원정보조회 : 0101
	 *                    여신협회 가맹점목록조회 : 10
	 *                           기간별매입내역조회 : 12
	 *                           기간별승인내역 : 11
	 *                           기간별입금내역조회 : 13
	 *                           미입금대금발생현황조회 :14
	 *                           월별승인내역조회 :09
	 * @param callBack
	 */
	Parameters : function(sc, comCd, comType, actionCd, callBack){
		var param = "";
		param += "sc="+sc;
		param += "&comCd="+comCd;
		param += "&comType="+comType;
		param += "&actionCd="+actionCd;
		
		this.Post(
				this.urlInfo.PARAMETER_URL, 
				param,
				function(data){
					if(data.status == "success"){
						if(data.param.aproScrapMassage == undefined){
							AproScrap.userInfoPram = data.param;
							callBack(data);
						}else if(data.param.aproScrapMassage == "미지원"){
							AproScrap.Alert("자동 스크래핑을 지원하지 않는 금융사 입니다.");
						} 
					}else AproScrap.Alert(data.msg);
				},
				null,
				false
		);
	},
	Alert : function(){
		alert(arguments[0]);
	},
	/**
	 * 콘트롤러 호출
	 * @param restUrl 
	 * @param nPara
	 * @param ScCallBack : 성공시 콜백 함수
	 * @param ErCallBack : 실패시 콜백 함수
	 * @param aSync : 비동기모드 여부(기본은 true)
	 *        
	 */
	Post: function (restUrl, rPara, ScCallBack, ErCallBack, aSync, contentType) {
	        if (aSync == undefined) {
	            aSync = (ScCallBack != undefined);
	        }
	        if(contentType == undefined || contentType == "") contentType = "application/x-www-form-urlencoded; charset=UTF-8";
	        $.ajax({
	            type: "POST",
	            url: restUrl,
	            data: rPara,
//	            contentType: "application/x-www-form-urlencoded; charset=UTF-8",
	            contentType: contentType,
	            dataType: "json",
	            async: aSync,	
	            timeout: this.postTimeOut,
	            beforeSend: function () {      }, 
	            success: function (res, status) {
	            	$.Debug(restUrl,rPara,res);
                    ScCallBack(res);
	            },
	            error: function (res, status) {
	            	$.Debug(restUrl,rPara,res);
                    if(ErCallBack != undefined) ErCallBack(res, status);
	            },
	            complete: function(res, status){
	                //$.Debug(restUrl,rPara,res);
	            }
	        });
    },
    PostJsonP: function (restUrl, rPara, ScCallBack, ErCallBack, aSync, contentType, progressBar) {
        var ctime = new Date().getTime();    
        var randomVal = Math.floor(Math.random() * 100) + 1;
        var divId = "DIV" + ctime + "_" + randomVal;
        var body = $("body");
        if (aSync == undefined) {
            aSync = (ScCallBack != undefined);
        }
        

        if(contentType == undefined || contentType == ""){
        	//contentType = "application/x-www-form-urlencoded; charset=UTF-8";
        	contentType = "application/json; charset=UTF-8";
        }
        
        $.ajax({
            type: "POST",
            url: restUrl,
            data: rPara,
            contentType: contentType,
            crossDomain:true,
            dataType: "jsonp",
            async: aSync,	
            timeout: this.postTimeOut,
            beforeSend: function () {
              if (AproScrap.progressShow) {
                body.append("<div class=\"loading_div\" id=\"" + divId + "\"><span class=\"ico_load\"></span></div>");
              }
            }, 
            success: function (res, status) {
            	$.Debug(restUrl,rPara,res);            	
                ScCallBack(res);
            },
            error: function (res, status) {
            	$.Debug(restUrl,rPara,res);            	
                if(ErCallBack != undefined) ErCallBack(res, status);
            },
            complete: function(res){
                $("#"+divId).remove();
            }
        });
    },
    divHold : function(Div,lock){
		if(lock){
			if($(Div).find(".lockingDiv").length == 0){
				var h = $(Div).css("height"); 
				var w = $(Div).css("width");
				$("<div class='lockingDiv'></div>").prependTo(Div).css({height:h,width:w});
			}
		}else{
			if($(Div).find(".lockingDiv").length == 1) $(Div).find(".lockingDiv").remove();
		}
    },
  	loginWayHold : function(info){
		var cert = $("#online_cert");
		var web = $("#online_web");
		if(cert.length > 0) AproScrap.divHold(cert,true);
		if(web.length > 0) AproScrap.divHold(web,true);
		scrapParam = info.param;
		for(var p in scrapParam){
			if(p == "online_cert_dn" || p == "cert_name"){AproScrap.divHold(cert,false);}
			if(p == "online_web_id"){AproScrap.divHold(web,false);}
		}
	},
    userInfo : function(callBack){
    	var param = this._param(this.userInfoPram,true);
    	$.getScript("erpweb/scrap/financeInfo.apro?"+param,callBack);
    	
    },
    showAjaxError: function (opts) {
        var ctime = new Date().getTime();
        var randomVal = Math.floor(Math.random() * 100) + 1;
        var divId = "DIV" + ctime + "_" + randomVal;

        var html = "<table class='ErrorModal' style='border:1px black solid;border-collapse:collapse'>"
        + "<tr>" + "<td style='border:1px black solid;'> 에러</td>"
        + "<td style='border:1px black solid;'>" + opts.responseCode + "</td>"
        + "</tr>" + "<tr>" + "<td style='border:1px black solid;'>"+ opts.msg + "</td>"
        + "<td style='border:1px black solid;'>"  + opts.responseText + "</td>" + "</tr>"
        + "<tr>" + "<td style='border:1px black solid;'>URL</td>"
        + "<td style='border:1px black solid;'>"  + opts.reqURL + "</td>" + "</tr>" + "<tr>"
        + "<td style='border:1px black solid;'>시스템 에러</td>"
        + "<td style='border:1px black solid;'>" + opts.systemError + "</td>"
        + "</tr>"
        + "</table>";
        
        var newDiv = document.createElement("div");
        newDiv.id = divId;
        document.body.appendChild(newDiv);
        $("#" + divId).html(html);
        	
        var defaultSettings = {
	        selector: "#" + divId,
	        height: 400,
	        width: 700,
	        modal: false,
	        show: "slide",
	        title: "에러",
            buttons: [
	              {
	              	text: "닫기",
	              	click: function () {
	              		$(this).dialog("close");
	              		return "1";
	              	}
	              }
	          ]	,
	            close: function (event, ui) {
	            	$(this).dialog("close");
	            }        
        };
        this.showModal(defaultSettings);
    },    
    parameterInfo :{
		"acct_no":"계좌번호",
		"acct_pwd":"계좌비밀번호",
		"acct_type":"계좌타입",
		"acct_type_id":"계좌타입 아이디",
		"bank_id":"(카드사)금융기관코드",
		"banking_type":"은행타입",
		"biz_no":"사업자번호",
		"biz_reg_no":"사업자등록번호",
		"card_no":"카드번호",
		"card_pwd":"카드 비밀번호",
		"card_name":"카드 이름",
		"card_pay_date":"카드 결제일",
		"cert_name":"인증서이름",
		"check_flag":"매입일기준조회",
		"company_nm":"상호명",
		"cust_name":"고객명",
		"cust_no":"고객번호",
		"date_gbn":"조회기간 구분",
		"dtl_flag":"매입일때 정보가져오기",
		"end_date":"조회종료일자",
		"end_day":"종료일",
		"end_month":"종료월",
		"end_year":"종료년",
		"fr_cd":"가명점코드",
		"frgrp_cd":"가맹점그룹코드",
		"key":"상세조회키",
		"money_type":"통화종류",
		"online_cert_dn":"인증서이름",
		"online_cert_pwd":"인증서암호",
		"online_usb_pwd":"USB 암호",
		"online_web_id":"웹회원아이디",
		"online_web_pwd":"웹회원비밀번호",
		"owner_name":"사용자 이름",
		"reg_date":"작성일자",
		"reg_nb":"사업자번호",
		"search_flag":"조회구분",
		"search_index":"조회구분",
		"search_index1":"목록+상세조회 포함",
		"search_tax_detail_type":"세금계산서 종류detail",
		"search_tax_type":"세금계산서 종류",
		"sop_code":"조회요청사업자번호",
		"start_date":"조회시작일자",
		"start_day":"시작일",
		"start_month":"시작월",
		"start_year":"시작년",
		"taxfree_gbn":"면세인경우 구분",
		"today":"오늘일자",
		"tonghwa":"통화종류",
		"top_code":"조회할 사업자번호",
		"usb_serial":"USB 시리얼",
		"write_month":"월",
		"write_year":"년",
		"xml_search_gbn":"xml 구분",
		"member_flag":"사업자정보 조회(1:조회)"
	},    
	help : function(){
		
	}
};
/**
 * 서버와의 통신 로그
 */

$.Debug = function (rUrl, reqObj, resObj) {
    if (window.console) {
    	if (reqObj != undefined){
	    	if (typeof(reqObj) == "string") {
	    		reqObj = reqObj;
	    	} else if (typeof(reqObj) == "object")  {
	    		$.each(reqObj, function(i,v){
	    			try{
	    				reqObj[i] = jQuery.parseJSON(v);
	    			} catch (e){
	    				// reqObj[i] = v;
	    			};
	    		});
	    	}
    	}
    	
        window.console.log("---------------------------------------------------------------------------------------------",
            "\n[요청 URL]",rUrl,"\n[요청]",(typeof(reqObj) == "string" && reqObj.length > 5000)? reqObj.substring(0,5000)+"...":reqObj,"\n[응답]",(typeof(resObj) == "string" && resObj.length > 5000)? resObj.substring(0,5000)+"...":resObj,
            "\n---------------------------------------------------------------------------------------------");
    }
};
AproScrap.AutoInstallCheck();
