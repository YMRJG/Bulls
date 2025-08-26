/* $(window.document).ready(function(){
  	$(window.document).on("contextmenu", function(event){return false;});	//우클릭방지
    $(window.document).on("selectstart", function(event){return false;});	//더블클릭을 통한 선택방지
    $(window.document).on("dragstart"	, function(event){return false;});	//드래그
});

$(document).ready(function(){
			$(document).bind('keydown',function(e){
				if ( e.keyCode == 123 ) {
					e.preventDefault();
					e.returnValue = false;
				}
			});
		});
*/


//$(function(){

//	$('select').selectBox();
	


//});

	function popup(url, width, height, top, scroll) {
	//var filename = url.split(".html")[0];
	//var name = filename.split("/")[filename.split("/").length - 1]; 
	var left = screen.availWidth / 2 - (width / 2)
	window.open(url, "NTSADD", 'width=' + width + ', height=' + height + ', scrollbars=' + scroll + ' ,top=' + top + ',left=' + left + '');
	}
	
	function fnClose() {
    window.close();
	}

	function OnlyNumber(id)  //영문과 기호입력 방지
	{
		if((event.keyCode<48)||(event.keyCode>57))
		{
         alert('숫자만 입력 하세요!!');
		 document.getElementById(id).value="";
		 return false;
		}
	}
	function goPage(val){
	location.href=val;
}
