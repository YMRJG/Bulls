//ajaxSync(false)
var menuTagInfo;
var ____MEM_KIND____;
$(document).ready(function(){
	AproCommon.Init();
});
var AproCommon = {
	____KEY_INFO____ : {
						"ticketInfo":"createTicketInfo",
						"businessKindList":"createBbannerWrapBtn",
						"menuList":"createLeftMenu",
						"pageTagList":"setPageTagList",
						"transTicketsInfo":"setLoadTransDt"
						},
	____TARGET_OBJ____ : undefined ,
	Init:function(){
		var keys = "";
		if(sessionStorage == undefined){
			this.getCommonInfo();
		}else{
			for(var key in this.____KEY_INFO____){
				if(sessionStorage.getItem(key)==undefined) keys=keys==""?key:","+key;
			}
			if(keys!="") this.getCommonInfo(keys);
			for(var key in this.____KEY_INFO____){
				if(keys.indexOf(key)<0){
					this[this.____KEY_INFO____[key]]();
				}
			}
		}
	},
	getCommonInfo : function(keys){
		var param = keys==undefined?null:"keys="+keys;
		$.post('/erpweb/inc/commonInfo.apro',param, function (data) {
			if(data.status == "success"){
				for(var key in AproCommon.____KEY_INFO____){
					if(data[key]!=undefined){
						AproCommon[AproCommon.____KEY_INFO____[key]](data[key]);
						if(sessionStorage) sessionStorage.setItem(key,JSON.stringify(data[key]));
					}
				}
			}else{
				alert(data.msg);
			}
		});
	},
	ticketUtil : {
		getCertifyDay : function(){
			var cnt;
			if(sessionStorage){
				var data = JSON.parse(sessionStorage.getItem("ticketInfo"));
				cnt = data.taxCertify.DIFF_DAY;
			}else{
				cnt = $("#certifyDay").val(); 
			}
			return cnt;
		},
		setCertifyDay : function(n){
			if(sessionStorage){
				var data = JSON.parse(sessionStorage.getItem("ticketInfo"));
				data.taxCertify.DIFF_DAY = n;
				sessionStorage.setItem("ticketInfo",JSON.stringify(data));
			}
			$("#certifyDay").val(n);
		},
		getFreeCnt : function(){
			var cnt;
			if(sessionStorage){
				var data = JSON.parse(sessionStorage.getItem("ticketInfo"));
				cnt = data.ticket.freeCnt;
			}else{
				cnt = $("#ticketsFreeCnt").val(); 
			}
			return cnt;
			
		},
		setFreeCnt : function(n){
			if(sessionStorage){
				var data = JSON.parse(sessionStorage.getItem("ticketInfo"));
				data.ticket.freeCnt = n;
				sessionStorage.setItem("ticketInfo",JSON.stringify(data));
			}
			var cnt = $("#ticketsRemainCnt").val();
			$("#ticketsFreeCnt").val(n);
			$("#tickets").val((n-0)+(cnt-0));
			
		},
		getRemainCnt : function(){
			var cnt;
			if(sessionStorage){
				var data = JSON.parse(sessionStorage.getItem("ticketInfo"));
				cnt = data.ticket.remainCnt;
			}else{
				cnt = $("#ticketsRemainCnt").val(); 
			}
			return cnt;
			
		},
		setRemainCnt : function(n){
			if(sessionStorage){
				var data = JSON.parse(sessionStorage.getItem("ticketInfo"));
				data.ticket.remainCnt = n;
				sessionStorage.setItem("ticketInfo",JSON.stringify(data));
			}
			var cnt = $("#ticketsFreeCnt").val();
			$("#ticketsRemainCnt").val(n);
			$("#tickets").val((n-0)+(cnt-0));
		},
		getCnt : function(){
			var cnt;
			if(sessionStorage){
				var data = JSON.parse(sessionStorage.getItem("ticketInfo"));
				cnt = (data.ticket.freeCnt-0)+(data.ticket.remainCnt-0);
			}else{
				cnt = $("#tickets").val(); 
			}
			return cnt;
		}
	},
	setPageTagList : function(data){
		try{
			data = data==undefined?JSON.parse(sessionStorage.getItem("pageTagList")):data;
			menuTagInfo = data;
		}catch(e){
			this.errLogWrite("setPageTagList Error : "+ e);
		}
	},
	createBbannerWrapBtn : function (data){
		try{
			data = data==undefined?JSON.parse(sessionStorage.getItem("businessKindList")):data;
			var bannerWrap = $("#bannerWrapUl");
			for(var i=0;i<data.length;i++){
				var d = data[i];
				$('<li onclick="goExperience(\''+d.seq+'\')"><div><input type="radio" name="businessKindCd" id="businessKindCd'+i+'" class="vm"> <label for="upjongCd'+i+'" style="cursor:pointer !important;">'+d.name+'</label></div></li>').appendTo(bannerWrap);
			}
		}catch(e){
			this.errLogWrite("createBbannerWrapBtn Error : "+ e);
		}
	},
	createLeftMenu : function(data){
		try{
			data = data==undefined?JSON.parse(sessionStorage.getItem("menuList")):data;
			var menuHtml = '<div class="menuOut_on" style="border-bottom: #eee 1px solid;"><a href="javascript:;" onclick="goTrans()" style="color:#f50;font-weight:bold;">거래(전표)입력</a></div>';
			var leftMenu = $("#leftMenu");
			for(var i=0;i<data.leftList.length;i++){
				var d = data.leftList[i];
				if(d.topMenuCd!="SINGO" || ____MEM_KIND____!="MK_TEST"){
					if(d.menuTopStart){
						menuHtml +='<div class="menuOut" style="border-bottom: #eee 1px solid;"><a href="javascript:;" code="'+d.topMenuCd+'" checkCd="'+d.menuCd+'" link="'+d.url+'">'+d.topMenu+'</a></div>';
					}
					if(d.depth == "2"){
						if(d.menuTopStart){
							menuHtml +='<dl class="menuOver menuParent" style="display: none;"><dt><a href="javascript:;" code="'+d.topMenuCd+'" checkCd="'+d.menuCd+'" link="'+d.url+'" class="name">'+d.topMenu+'</a></dt>';
						}
						if(____MEM_KIND____!='MK_TEST'){
							menuHtml +='<dd class="sub submenu_mid" '+ (d.displayYn=='N'?'style="display:none"':'')+'>';
							if(d.menuCd!='') menuHtml +='<a href="'+d.url+'" code="'+d.subMenuCd+'" checkCd="'+d.menuCd+'">'+d.subMenu+'</a>';
							else menuHtml +='<a href="javascript:;" code="'+d.subMenuCd+'" checkCd="'+d.menuCd+'">'+d.subMenu+'</a>';
						}else{
							if(d.topMenuCd!='SINGO' && d.subMenuCd!='FIN_EXPORT' && d.subMenuCd!='INFO_CERTIFY' && d.subMenuCd!='FIN_TAXBILL' && d.subMenuCd!='INFO_TAXMEMBER'){
								menuHtml +='<dd class="sub submenu_mid">';
								if(d.menuCd!='') menuHtml +='<a href="'+d.url+'" code="'+d.subMenuCd+'" checkCd="'+d.menuCd+'">'+d.subMenu+'</a>';
								else menuHtml +='<a href="javascript:;" code="'+d.subMenuCd+'" checkCd="'+d.menuCd+'">'+d.subMenu+'</a>';
								menuHtml +='</dd>';
							}
						}
						if(d.menuSubLast || i==(data.leftList.length-1))	menuHtml +='</dl>';
					}
				}
			}
			leftMenu.html(menuHtml);
			
			if(data.reportList != undefined){
				if(data.reportList.length>0){
					var menuHtml = '<select class="" name="report" onchange="goReport(this)" style="width:160px;"><option value="">리포트 선택</option>';
					var leftReportMenu = $("#leftReportMenu");
					var pageCd = $("#pageCd").val();
					for(var i=0;i<data.reportList.length;i++){
						var d = data.reportList[i];
						menuHtml +='<option value="'+d.url+'" pageCd="'+d.pageCd+'"'+(d.pageCd==pageCd?' selected':'')+'>'+d.reportNm+'</option>';
					}
					menuHtml +='</select>';
					leftReportMenu.html(menuHtml);
					leftReportMenu.addClass("selectReportDiv");
				}
			}
			
			if($("#leftMenu").size()>0){ // erp메뉴의 경우 생성
				//변수
				var $menuOff = $(".lnb .menuOut"),
					$menuOn = $(".lnb .menuOver"),
					$menuLink = $(".lnb .menuOut a");
					$menuname = $(".lnb .menuOver .name"),
					$submenu = $(".lnb .menuOver .sub"),

				$menuOn.hide();
			 
			 	// 첫번째 메뉴 활/비활성
				if ( '' != '' ) {
					$menuOn.eq(Number('')).show();
					$menuOff.eq(Number('')).hide();
				}	
				$menuLink.each(function(index){
					var checkCd = $(this).attr("checkCd"); // 권한있는것만..
					if(checkCd != ""){
						$(this).click(function(){
							$menuOn.hide();
							$menuOff.show();
							var onMenu = $menuOn.eq(index).show();
							$("dd:not(hidden):first",onMenu).addClass("sub submenu_first");
							$("dd:not(hidden):last",onMenu).addClass("sub submenu_last");
							$menuOff.eq(index).hide();
						});
					}
				 });
			
				$menuname.css("font-weight", "bold").css("color", "#0081f7");
				
				var index = 0, leftActive = false;
				$("#leftMenu .menuOver, #sideMenu .menuOver").each(function(){
					$(this).find("a").each(function(){
						var code = $(this).attr("code");
						var pageCd = $("#pageCd").val(); if(pageCd == undefined) pageCd = "";

						if(pageCd=="MANAGE_SALE_P") pageCd="MANAGE_SALE_C"; // 상품별 매출/매입은 메뉴가 없기때문에 매출/매입관리 메뉴 활성화 처리
						
						if(pageCd==code && code!=""){
							// 탑메뉴 활성화
							$menuOn.eq(index).show();
							$menuOff.eq(index).hide();
			  
							// 서브 메뉴 활성화
							$(this).addClass("left_menu_active");
							leftActive = true;
							return false;
						}
					});
					if(leftActive == false)
						index++;
					else
						return false;
				});
				
				$("#layerLeftMenu").show();
			
				// 상단메뉴 생성 및 활성화
				var gnbItemIndex = 0;
				$("#leftMenu").find(".menuOver:visible, .menuOut:visible").each(function(){
					if(gnbItemIndex==0){
						$("#gnbItems").append('<li class="first"></li>');
					}
					url = $(this).find("a:first").attr("link");
					text = $(this).find("a:first").text();
					var code = $(this).find("a").attr("code");
					var checkCd = $(this).find("a").attr("checkcd");
			
					// 세금계산서 관리는 상위 메뉴에서 제외 
					if(code != "TAXINVOICE" && checkCd!=""){
						var gnbStatus = (gnbItemIndex == index) ? "on" : "off";
						var gnbItem = '<li class="gnb_' + gnbStatus + '"><a href="' + url + '"  tooltip-id="'+code+'">' + text + '</a></li>';
						$("#gnbItems").append(gnbItem);
					}
					gnbItemIndex++;
				});
				$("#gnbItems").append('<li class="last"></li>');
				
				// 전체보기 메뉴 생성
				var menuListAuto = [];
				var pop_list_all = $("#pop_list_all");
//				if(pop_list_all.length > 0){
					menuParent = new Array();
					$(".menuParent").each(function(){
						var startIndex = 0;
						var checkCd = $(this).find("a").attr("checkcd");
						var menuName = new Array();
						menuName[startIndex++] = $(this).find("dt a").text();
						$(this).find("dd a").each(function(sidx){
							menuName[startIndex+sidx] = $(this).text() + "$$" + $(this).attr("href") + "$$" + $(this).attr("code");
				
							/// 자동완성 필요데이터 추가
							var menuNameTrim = $(this).text().substring(2,$(this).text().length); 
							menuListAuto.push({"name":menuNameTrim, "value":menuNameTrim, "code":$(this).attr("code"), "link":$(this).attr("href"), "checkCd":checkCd});
						});
						
						if(checkCd != ""){
							menuParent.push(menuName);
						}		
					});
				
					
	
					// 탑 전체메뉴 생성
					for(var i=0; i<menuParent.length; i++){
						var divHTML = '<div class="pop_menu_list"> \
											<div class="pop_menu_title">#TOP_MENU#</div> \
											<ul> \
												#SUB_MENU# \
											</ul> \
										</div>';
						var subHTML = "";
						for(var j=0; j<menuParent[i].length; j++){		
							var className = "";	
							var menuName = menuParent[i][j].split("$$")[0];
							var menuLink = menuParent[i][j].split("$$")[1];
							var menuCode = menuParent[i][j].split("$$")[2];
							
							if(j==1) className = "first_li"; // 첫번째 li에 클래스명 추가				
							if(j==menuParent[i].length-1) className = (className!="") ? className + " last_li" : "last_li" ; // 마지막 li에 클래스명 추가
							
							if(className!="") className = 'class="' + className + '"';
							
							if(j==0)
								divHTML = divHTML.replace("#TOP_MENU#", menuName); // 메뉴이름
							else{
								subHTML += '<li><a '+ className +' code='+ menuCode +' href="' + menuLink + '">' + menuName.substring(2,menuName.length) + '</a></li>'; // 메뉴이름
							}
						};
				
						divHTML = divHTML.replace("#SUB_MENU#", subHTML);
						pop_list_all.append(divHTML);
					}
				if(createMenuList!=undefined)createMenuList();
//				}
				// 서비스 확인
				$("#leftMenu").find("[checkCd='']").click(function(e){
					openServiceAlarm($(this));
					e.preventDefault();
				});
			}
		}catch(e){
			this.errLogWrite("createLeftMenu Error : "+ e);
		}
		
	},
	createTicketInfo : function(data){
		try{
			data = data==undefined?JSON.parse(sessionStorage.getItem("ticketInfo")):data;
			$("body").prepend('<input type="hidden" id="tickets" name="tickets" value="'+ (data.ticket.freeCnt-0)+(data.ticket.remainCnt-0)+'" />');
			$("body").prepend('<input type="hidden" id="certifyDay" name="certifyDay" value="'+ data.taxCertify.DIFF_DAY+'" />');
			$("body").prepend('<input type="hidden" id="ticketsRemainCnt" name="ticketsRemainCnt" value="'+data.ticket.remainCnt+'" />');
			$("body").prepend('<input type="hidden" id="ticketsFreeCnt" name="ticketsFreeCnt" value="'+data.ticket.freeCnt+'" />');
			
			$("#ctlTicketsFreeCnt").text(setComma(data.ticket.freeCnt));
			$("#ctlTicketsRemainCnt").text(setComma(data.ticket.remainCnt));
			//$("#ctlTutorialTotal").text(setComma(tutorialTotal));
		}catch(e){
			this.errLogWrite("createTicketInfo Error : "+ e);
		}
	},
	setLoadTransDt : function(data){
		data = data==undefined?JSON.parse(sessionStorage.getItem("transTicketsInfo")):data;
		loadTransDtJson = data;
		if(this.____TARGET_OBJ____) setLoadTransDt(data, this.____TARGET_OBJ____);
	},
	errLogWrite : function(msg){
		if(window.console != undefined){
			window.console.log(msg);
		}
	}
	
};
