/* ##############################
 * Common javascript function
 * Version 0.1
 * Made by kusezoo
 * Desc : ajax 사용시 뒤로가기 사용가능하도록(이미 불러온 페이지는 다시 불러오지 않도록 처리)
          objContainer : ajax로 불러와 임포트 하는 컨테이너
          url : ajax 요청주소 
          param : 공통으로 검색 조건이 되는 파라미터(검색조건)
          func : url 처리가 완료됬을때 호출하는 함수
 * ##############################
*/
$.ajaxHistory = function($objContainer, url, param, fnc){
	
	// 히스토리 컨테이너 등록
	$("body").append("<div id='history_container' style='display:none'></div>"); 

	var base = this;
	var historyContainer = $("#history_container");
	var his_prefix = "history_cont_";
	//var regx = /[.*#=]/g;
	var regx = /page=[0-9]+/;
	var saveMaxPage = 20, currentPage = 0; // 최대 2건이 되면 저장된 2건 모두 삭제 진행
	var searchParam = param;

	// 불러온 페이지 아이디별로 보관
	base.savePage = function(){
		var hash = location.hash; if(hash == "") hash = "page=1";

		var arHash = hash.match(regx), idHash="";
		if(arHash instanceof Array) idHash = arHash[0];
		var id = his_prefix +  idHash.replace("=","");		// 히스토리 컨테이너에 해당 아이디로 저장되지 않았다면 보관		
		if(hash != ""){
			if(historyContainer.find("#"+id).size() == 0){
				// 히스토리 컨테이너 초기화
				if(currentPage >= saveMaxPage) {
					currentPage = 0;
					historyContainer.html("");
				}
				var data = "<div id='" + id + "'>" + $objContainer.html() + "</div>";
				historyContainer.append(data);
				currentPage++;
			}
		}
	};

	// 뒤로가기시 저장된 페이지 불러오기(없을경우 ajax 재요청)
	base.restorePage = function(){
		var hash = location.hash; if(hash == "") hash = "page=1";
		var arHash = hash.match(regx), idHash="";
		if(arHash instanceof Array) idHash = arHash[0];
		var id = his_prefix +  idHash.replace("=","");
		var targetId = historyContainer.find("#"+id);

		if(targetId.size() != 0){
			var data = targetId.html();
			$objContainer.html(data);
		}else{
			tempParam = hash.replace("#","");
			$.post(url, tempParam + "&" + searchParam, function(data){
				fnc(data);	
				if(searchParam.indexOf("&nohis")==-1) // 히스토리 저장할경우에만
					base.savePage($objContainer);
			});
		}
	};
	
	// 현 페이지 갱신
	base.refresh = function(){
		var hash = location.hash; if(hash == "") hash = "page=1";
		var arHash = hash.match(regx), idHash="";
		if(arHash instanceof Array) idHash = arHash[0];
		var id = his_prefix +  idHash.replace("=","");
		var targetId = historyContainer.find("#"+id).remove();
		historyContainer.html("");
		base.restorePage();
	};
	
	base.init = function(param){
		location.hash = "";
		searchParam = param;
		this.refresh();
	};

	// hashchange 이벤트 핸들러 등록
	$(window).bind("hashchange",function(){
		//console.log(location.hash);
		base.restorePage();		
	});
	
	// 초기 리스트 뷰
	base.restorePage();

	return base;
};
