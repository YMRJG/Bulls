function ajaxLoader(el, options, position) {
    // Becomes this.options
    var defaults = {
        bgColor: '#fff',
        duration: 10,
        opacity: 0.7,
        classOveride: false
    }
    this.options = jQuery.extend(defaults, options);
    this.container = $(el);

    this.init = function () {
        var container = this.container;
        // Delete any other loaders
        this.remove();
        // Create the overlay 
        var overlay = $('<div></div>').css({
            'background-color': this.options.bgColor,
            'opacity': this.options.opacity,
            'width': container.width(),
            'height': container.height(),
            'position': position == null ? 'absolute' : position,
            'top': '0px',
            'left': '0px',
            'z-index': 99999
        }).addClass('ajax_overlay');
        // add an overiding class name to set new loader style 
        if (this.options.classOveride) {
            overlay.addClass(this.options.classOveride);
        }
        // insert overlay and loader into DOM 
        container.append(
			overlay.append(
				$('<div></div>').addClass('ajax_loader')
			).fadeIn(this.options.duration)
		);
    };

    this.remove = function () {
        var overlay = this.container.children(".ajax_overlay");
        if (overlay.length) {
            overlay.fadeOut(this.options.classOveride, function () {
                overlay.remove();
            });
        }
    }

    this.init();
}


function loaderRemove(loader) {
    if (loader) loader.remove();
}

var handleAjaxError = function (XMLHttpRequest, textStatus, errorThrown) {
    if (XMLHttpRequest.status == 401 || textStatus == "_Logon_") {
        $.Alert("세션이 종료되었습니다.\n로그인 페이지로 이동합니다.");
        window.location.replace("/Account/SessionTimeOut");
    }
    else {
        $.Alert("에러가 발생하였습니다.\n다시 시도하여 주세요!");
    }
};