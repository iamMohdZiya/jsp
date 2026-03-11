<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<script type="text/javascript">
var Tab1 = (function(){
    function createTab() {
        return {
            title: 'Tab 1: Dropdown',
            layout: 'vbox',
            bodyPadding: 20,
            defaults: { width: '100%', margin: '0 0 15 0' },
            items: [
                {
                    xtype: 'component',
                    html: '<h3>Select The Component From Here</h3>'
                },
                {
                    xtype: 'container',
                    layout: 'hbox',
                    items: [
                        {
                            xtype: 'component',
                            html: '<label class="field-label">Languages</label>' +
                                '<select id="html-dept" class="form-select">' +
                                '<option value="">Select Language</option>' +
                                '<option value="CT">JAVA</option>' +
                                '<option value="CYTO">PYTHON</option>' +
                                '<option value="XRAY">C++</option>' +
                                '<option value="HEMA">JAVASCRIPT</option>' +
                                '</select>'
                        }
                    ]
                },
                {
                    xtype: 'component',
                    html: '<hr/>'
                },
                {
                    xtype: 'container',
                    layout: 'hbox',
                    items: [
                        {
                            xtype: 'combobox',
                            fieldLabel: 'Select Language (ExtJS)',
                            labelAlign: 'top',
                            width: 250,
                            store: StaticStores.getLanguages(),
                            queryMode: 'local',
                            displayField: 'name',
                            valueField: 'abbr',
                            editable: true,
                            emptyText: 'Select Language'
                        }
                    ]
                }
            ]
        };
    }

    return {
        create: createTab
    };
})();
</script>

