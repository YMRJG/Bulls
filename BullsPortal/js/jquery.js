$(document).ready(function(){

//gnb mobile	
$("a.mobile_menu").click(function(){

	if($(this).hasClass("on")){
		$("body").addClass("fix");
		$(this).removeClass("on");
		$(".gnbinner > ul").show();
		$("#container").addClass("right");
		$("#container").animate({'right' : 349},300);	
	}else{
		$(this).addClass("on");
		$(".gnbinner > ul").hide();
		$("body").removeClass("fix");
		$("#container").removeClass("right");
		$("#container").animate({'right' : 0},300);
	}
	return false;
});
	$("#container").click(function(){
		if($(this).hasClass("right")){
			$(this).animate({'right' : 0},300);
			$("body").removeClass("fix");
			$(this).removeClass("right");
			$("a.mobile_menu").addClass("on");
		}	
	});
});


$(document).ready(function(){	
	$(".gnbinner > ul > li > a").click(function(){	
		var win_w = $(window).width();
		if(win_w <= 768){	
			$(this).parent().find("ul").slideUp();
			$(this).removeClass("active");
			
			if($(this).attr("id") == "now") {
					$(this).removeAttr("id");
				return false;
			}
				$(this).attr("id","now");
				$(this).parent().find("ul").slideDown();
				$(this).addClass("active");
				$(this).parent().siblings().find("ul").slideUp();
				$(this).parent().siblings().find(">a").removeClass("active");
				$(this).parent().siblings().find(">a").removeAttr("id");	
				
			return false;
		}
	});
});
	
//��ũ�� �Ǹ鼭 ���ϴ� �޴�
$(document).ready(function(){
    $(window).scroll(function(){ 
       if($(window).scrollTop() > 0) { 
			$('.headArea').addClass('headerbg');
          }else{
			  $('.headArea').removeClass('headerbg');
		  }		  
  }); 
}); 

//���� ��
$(document).ready(function(){
	$("a.sub_tab").click(function(){
		$(this).parent().find("ul").fadeToggle();
		return false;
	});
}); 

//customer news
$(document).ready(function(){
	$(".newsinner dt > a,a.more").click(function(){

		if($(this).closest("li").hasClass("active")){ 	
					$(this).closest("li").find("a.more").removeClass("on");
					$(this).closest("li").removeClass("active");
					
					return false;
					
				}else{
					$(this).closest("li").find("a.more").addClass("on");
					$(this).closest("li").addClass("active");		
				}
				$(this).closest("li").siblings().removeClass("active");
				$(this).closest("li").siblings().find("a.more").removeClass("on");
			return false;
	});
}); 
//customer input file
/*
$(document).ready(function(){
	$('li.file_wrap input[type="file"]').change(function(){
		$("li.file_wrap #filename").val($(this).val());
	});
});
*/