// 페이지 호출
function pageCmd(code){
	var url = "";
	var frontDomain = "";
	switch(code){		
	case "MAIN":
		url = frontDomain;
		break;
		
	case "NOTICE" :
		url = frontDomain + "/board/notice.apro";
		break;
		
	default:
		url = frontDomain + "/?page_id=" + code;
		break;
	}
	
	location.href = url;
}
