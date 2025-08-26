Ext.override( Ext.form.ComboBox, {
    anyMatch: false,
    doQuery : function(q, forceAll){
        if(q === undefined || q === null){
            q = '';
        }
        var qe = {
            query: q,
            forceAll: forceAll,
            combo: this,
            cancel:false
        };
        if(this.fireEvent('beforequery', qe)===false || qe.cancel){
            return false;
        }
        q = qe.query;
        forceAll = qe.forceAll;
        if(forceAll === true || (q.length >= this.minChars)){
            if(this.lastQuery !== q){
                this.lastQuery = q;
                if(this.mode == 'local'){
                    this.selectedIndex = -1;
                    if(forceAll){
                        this.store.clearFilter();
                    }else{
                        this.store.filter(this.displayField, q, this.anyMatch);
                    }
                    this.onLoad();
                }else{
                    this.store.baseParams[this.queryParam] = q;
                    this.store.load({
                        params: this.getParams(q)
                    });
                    this.expand();
                }
            }else{
                this.selectedIndex = -1;
                this.onLoad();
            }
        }
    }
    ,onTypeAhead: function() {
        var nodes = this.view.getNodes();
        for( var i = 0; i < nodes.length; i++ )
        {
            var n = nodes[i];
            var d = this.view.getRecord( n ).data;
            var re = new RegExp( '(.*?)(' + this.getRawValue() + ')(.*)' );
            var h = d[this.displayField];
            h = h.replace( re, '$1<span class="mark-combo-match">$2</span>$3' );
            n.innerHTML = h;
        }
    }
});

/*
Ext.override(Ext.form.CompositeField, {
	clearInvalid : function() {
		this.eachItem(function(field){
			field.clearInvalid();
		});
	}
});

*/

