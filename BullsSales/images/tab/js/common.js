
$(function(){

	$('select').selectBox();
	designed_rdoObj('.rdobox');
	designed_chkObj('.chkbox');
	designed_filObj('input[type="file"]');	

});

	function popup(url, width, height, top, scroll) {
	var filename = url.split(".htm")[0];
	var name = filename.split("/")[filename.split("/").length - 1]; 
	var left = screen.availWidth / 2 - (width / 2)
	window.open(url, name, 'width=' + width + ', height=' + height + ', scrollbars=' + scroll + ' ,top=' + top + ',left=' + left + '');
	}
	
	function fnClose() {
    window.close();
	}
	
////////// radio button //////////
function designed_rdoObj(obj) {

	if($(obj).find('input:checked')) {
		$(obj).find('input:checked').parent().addClass('on')
	}
	if($(obj).find('input:disabled')) {
		$(obj).find('input:disabled').parent().addClass('non')
	}

	$(obj).find('input').each(function() {

		var inp = $(this);
		var lab = $(this).parent().find('label');
		var myname = inp.attr('name')

		inp.focus(function() {
			if(!$(this).is(':checked')) {
				if(!$(this).is(':disabled')) {
					$(this).attr('checked',true);
				}
			}
			$(obj).find('input[name='+myname+']').parent().removeClass('on');
			$(this).parent().addClass('on');
			$(this).parent().addClass('focuson');
		})

		inp.blur(function() {
			$(this).parent().removeClass('focuson');
		})

		lab.click(function() {
			if(!inp.is(':checked')) {
				if(!inp.is(':disabled')) {
					inp.focus();
				}
			}
		})
	})

} // end : designed_rdoObj


////////// checkbox //////////
function designed_chkObj(obj) {

	$(obj).find('input').each(function() {
		$(this).click(function() {
			if($(this).parent().hasClass('on')) {
				$(this).parent().removeClass('on')
			}else{
				$(this).parent().addClass('on')
			}
		});

		$(this).focus(function() {
			$(this).parent().addClass('focuson');
		})

		$(this).blur(function() {
			$(this).parent().removeClass('focuson');
		})
	})

} // end : designed_chkObj

////////// filebox //////////
function designed_filObj(obj) {

	$('input[type="file"]').focus(function() {
		$(this).prev('label').addClass('focuson');
	})
	
	$('input[type="file"]').blur(function() {
		$(this).prev('label').removeClass('focuson');
	})

} // end : designed_filObj
