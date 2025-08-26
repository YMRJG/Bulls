/*if(location.href.indexOf("www.")==-1 && navigator.appName!='Microsoft Internet Explorer'){
	var hrefTemp=location.href.replace("xn--ob0bs79awa206c7ov.com","www.xn--ob0bs79awa206c7ov.com");
	hrefTemp=hrefTemp.replace("성공하세요.com","www.성공하세요.com");
	if(location.protocol == "http:"){
		window.location.href=hrefTemp.replace("http","https");
	}
}else if(location.href.indexOf("www.")==-1 && navigator.appName=='Microsoft Internet Explorer'){
		var hrefTemp=location.href.replace("xn--ob0bs79awa206c7ov.com","www.xn--ob0bs79awa206c7ov.com");
		hrefTemp=hrefTemp.replace("성공하세요.com","www.성공하세요.com");
		if(location.protocol == "http:"){
			window.location.href=hrefTemp.replace("http","https");
		}
}else{
	 if(location.protocol == "http:"){ 
			window.location.href=location.href.replace("http","https");
	}
}*/
/*
 if(location.protocol == "http:"){
		window.location.href=location.href.replace("http","https");
}*/
 
 /*else{
	if(location.protocol == "http:"){
		window.location.href=location.href.replace("http","https");
	}
}*/
// 대리점 조회

function fn_searchAgengList(frm){
	var objCodeNm = frm.find("input[name=agCodeNm]");
	var codeNm = $.trim(objCodeNm.val());
	if(codeNm.length<2){
		alert("대리점명은 최소 2자리 이상 입력해야합니다.");
		objCodeNm.focus();
		return;
	}
	
	$.post("/join/searchAgency.apro", "agCodeNm="+codeNm, function(data){
		if(data.status == "success"){
			if(data.list.length>0){
				var select = frm.find("select[name=agCode]");
				var items = data.list;
				select.find("option:gt(0)").remove();
				
				for(var i=0; i<items.length; i++){
					select.append("<option value='"+items[i].CODE+"'>"+items[i].AGENT_NM+"("+items[i].CODE+")</option>");
				}
				
				$("#idAgCodeSelect").show();
				$("#idAgCodeNm").hide();
			}else{
				alert("검색된 대리점이 없습니다.");
				return;
			}
				
		}else{
			alert(data.msg);
		}
	},"json");
}	

// 아이디 중복확인
function fn_checkMemberJung(frm){
	var objId = frm.find("input[name=id]");
	var id = $.trim(objId.val());
	if(id.length<6){
		alert("아이디는 최소 6자리 이상 입력해야합니다.");
		objId.focus();
		return;
	}
	
	if(!regExpPattern("email").test(id)){
		alert("아이디는 이메일 형식으로만 가능합니다.");
		return;
	}
	
	$.post("/join/checkMemberId.apro", "id="+id, function(data){
		if(data.status == "success"){
			if(data.useable=="Y"){
				$("#idMemberIdJungMsg").html("<font color='green'>사용가능한 아이디입니다.</font>");
				objId.attr("checkId", id); // 확인 완료된 아이디 부여
			}else{
				$("#idMemberIdJungMsg").html("<font color='red'>사용불가능한 아이디입니다.</font>");
				objId.attr("checkId","").val("").focus();
				return;
			}					
		}else{
			alert(data.msg);
		}
	},"json");
}

//이메일 중복확인
function fn_checkMemberEmailJung(frm){
	
	var objEmail = frm.find("input[name=email]");
	var email = $.trim(objEmail.val());
	var oldEmail = objEmail.attr("data-value"); // 현재사용중인메일
	
	if(!regExpPattern("email").test(email)){
		alert("이메일이 올바르지 않습니다.");
		return;
	}
	
	if(email != oldEmail){ 
		$.post("/join/checkMemberEmail.apro", "email="+email, function(data){
			if(data.status == "success"){
				if(data.useable=="Y"){
					$("#idMemberEmailJungMsg").html("<font color='green'>사용가능한 이메일입니다.</font>");
					objEmail.attr("checkEmail", email); // 확인 완료된 이메일 부여
				}else{
					$("#idMemberEmailJungMsg").html("<font color='red'>사용불가능한 이메일입니다.</font>");
					objEmail.attr("checkEmail","").val("").focus();
					return;
				}					
			}else{
				alert(data.msg);
			}
		},"json");
	}else{
		$("#idMemberEmailJungMsg").html("<font color='green'>사용가능한 이메일입니다.</font>");
		objEmail.attr("checkEmail", email); // 확인 완료된 이메일 부여
	}
}

function idAndEmail(frm){
	
	var objId = frm.find("input[name=id]");
	var checkId = objId.val()==objId.attr("checkId");
	if(checkId==true){
		$("input[name=email]").val(objId.val());
	}else{
		alert("아이디 중복 체크를 하지 않으셨습니다.");
		return;
	}
}

// 가입요청
function fn_registMember(frm){
	var bChk = $.validate(frm);
	var yak1 = $("#yak1");
	var yak2 = $("#yak2");

	if(bChk == true){
		var objAgencyCd = frm.find("input[name=joinAgencyCd]:checked");
		var objId = frm.find("input[name=id]");
		var checkId = objId.val()==objId.attr("checkId");
		var passwd = frm.find("input[name=passwd]");
		var passwdChk = frm.find("input[name=passwdChk]");
		var objEmail = frm.find("input[name=email]");
		var checkEmail = objEmail.val()==objEmail.attr("checkEmail");
		
		if(objAgencyCd.val()=="MEM2"){
			if($("#idAgCodeSelect").css("display")=="none" || frm.find("select[name=agCode]").val()==""){
				alert("대리점명을 선택하세요.");
				return;
			}
		}
		else if(checkId==false){
			alert("아이디 중복여부를 확인하세요.");
			return;
		} else if($.trim(passwd.val()) != $.trim(passwdChk.val())){
			alert("비밀번호와 비밀번호 확인이 일치하지 않습니다.");
			passwd.focus();
			return;/*
		} else if(checkEmail==false){
			alert("이메일 중복여부를 확인하세요.");
			return;*/
		} else if(yak1.is(":checked") == false){
			alert("이용약관에 동의하여 주세요.");
			yak1.focus();
			return;
		}else if(yak2.is(":checked") == false){
			alert("개인정보 수집 및 이용에 동의하여 주세요.");
			yak2.focus();
			return;
		}
		
		if(confirm("회원가입을 진행하시겠습니까?")){
			var params = frm.serialize();
			var ssldomain = frm.find("input[name=domain]").val();
			jQuery.getJSON(ssldomain+"/join/insertMember.apro?callback=?&"+params, 
				function(data) {
					if(data.status == "success"){
						$("#btnMemberJoin").hide();
						frm.submit();
					}else{
						alert(data.msg);
					}
			});
/*			$.ajax({ 
				type : "GET" 
				, url : ssldomain+"/join/insertMember.apro" //"https://www.xn--ob0bs79awa206c7ov.com/join/insertMember.apro" //
				, data:params
				, dataType : "jsonp" 
				, jsonp : "jsonp" 
				, contentType: "application/json; charset=utf-8"
				, jsonpCallback : "callback" 
				, success : function(data) {
					if(data.status == "success"){
						frm.submit();
					}else{
						alert(data.msg);
					}
				}
			});*/
		/*	$.post(ssldomain+"/join/insertMember.apro", params  ,  function(data){
				if(data.status == "success"){
					frm.submit();
				}else{
					alert(data.msg);
				}
			},"json");*/
		}
	}
}

function fn_popInfo(kind, text){
	if(kind=="id"){
		// $("#imgTitle").attr({"src":"/front/img/join/title04_id.jpg", "alt":"아이디 찾기"});
		$("#imgTitle").html("아이디 찾기");
		$("#find_ok").html('<strong>'+text+'</strong> 으로 아이디를 전송하였습니다.<br>\
							해당 이메일을 확인하여 주시기 바랍니다. 감사합니다.');
	}else if(kind=="pass"){
		// $("#imgTitle").attr({"src":"/front/img/join/title04_pass.jpg", "alt":"비밀번호 찾기"});
		$("#imgTitle").html("비밀번호 찾기");
		$("#find_ok").html('<strong>'+text+'</strong> 으로 임시 비밀번호를 전송하였습니다.<br>\
											해당 이메일을 확인하여 주시기 바랍니다. 감사합니다.');
	}
	$("#pop_find").show();
}

// 아이디/비번 찾기
function fn_findAccount($frm){
	var bChk = $.validate($frm);
	var kind = $frm.find("input[name=kind]").val();
	var email = $frm.find("input[name=email]").val();
	var action = $frm.attr("action");
	
	if(bChk == true){
		var params = $frm.serialize();
		jQuery.getJSON(action+"?callback=?&"+params, 
			function(data) {
				if(data.status == "success"){
					if(data.flag=="Y") {
						fn_popInfo(kind, email);
					} else {
						alert("일치하는 회원이 존재하지 않습니다. ");
					}
				}else{
					alert(decodeURI(data.msg));
				}
		});
		
	/*	$.post(action, params, function(data){
			if(data.status == "success"){
				if(data.flag=="Y") {
					fn_popInfo(kind, email);
				} else {
					alert("일치하는 회원이 존재하지 않습니다. ");
				}
			}else{
				alert(data.msg);
			}
		},"json");*/
	}
	return false;
}

$(document).ready(function(){
	$.ajaxSetup({async:true});
})
