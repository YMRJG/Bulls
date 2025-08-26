HOTKEY = function(){ 
	var key; 
	var opt; 
	var func; 
}; 

HotKeyEnable = true; 
var HotKeys = new Array(); 

jQuery.fn.addKey = function(key, fnc, opt){ 
	//단축키 등록하는 함수 
	return this.each(function(){ 
		if(typeof this.HotKeys == "undefined"){ 
			this.HotKeys = []; 
		} 
		opt = jQuery.extend({ 
			ctrl:false, 
			alt:false, 
			Shift:false, 
			afterDo:false, 
			onlyThis:false 
			}, opt); 
		if(typeof key == "string"){ 
			key.toUpperCase(); 
			key = key.charCodeAt(0); 
		} 
		this.HotKeys[key] = new HOTKEY(); 
		this.HotKeys[key].key = key; 
		this.HotKeys[key].opt = opt; 
		this.HotKeys[key].func = fnc; 
	}); 
}; 

jQuery.fn.removeKey = function(key){
	//단축키 삭제하는 함수 
	this.HotKeys[key].length = 0; 
	this.HotKeys[key] = null; 
}; 

jQuery.fn.hotkeyOn = function(){ 
	//단축키 활성화 
	return jQuery(this).keydown(this.hotKeyAccept); 
}; 

jQuery.fn.hotkeyOff = function(){ 
	//단축키 비활성화 
	return jQuery(this).unbind("keydown", this.hotKeyAccept); 
}; 

jQuery.fn.hotKeyAccept = function(e){
	//단축키를 실제로 처리하는 부분 
	if(HotKeyEnable == false || this.HotKeys.length == 0) return;
	
	var tar = e.target || e.srcElement; 
	var key = e.keyCode; 
	
	for(var i in this.HotKeys){ 
		if(key == i){ 
			if(this.HotKeys[i].opt.onlyThis == true && tar != this) break; if(e.shiftKey == this.HotKeys[i].opt.Shift && e.ctrlKey == this.HotKeys[i].opt.ctrl && e.altKey == this.HotKeys[i].opt.alt){
				if(typeof this.HotKeys[i].func == "function"){
					this.HotKeys[i].func(tar); 
				}else{
					(Function(this.HotKeys[i].func))(); 
				} 
				
				if(this.HotKeys[i].afterDo == true){
					return true;
				}else{
					return false;
				} 
			} 
		} 
	} 
}; 

jQuery.hotkeyEnable = function(){ 
	HotKeyEnable = true; 
}; 

jQuery.hotkeyDisable = function(){ 
	HotKeyEnable = false; 
};
