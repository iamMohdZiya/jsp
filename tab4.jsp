<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<script type="text/javascript">
var Tab4 = (function() {
    function createTab() {
        return {
            title: 'Tab 4: Prefix Manager',
            layout: 'border',
            defaults: { border: false },
            items: [
                {
                    xtype: 'panel',
                    region: 'north',
                    height: 200,
                    bodyPadding: 15,
                    margin: '0 0 10 0',
                    html: '<h3>Add New Prefix</h3>' +
                        '<form id="prefixHtmlForm">' +
                        '<div class="form-row">' +
                            '<div class="form-group">' +
                                '<label>Prefix Name</label>' +
                                '<input type="text" id="prefixNameInput" class="form-input" placeholder="e.g., Mr, Dr, Mrs" required />' +
                            '</div>' +
                            '<div class="form-group">' +
                                '<label>Gender</label>' +
                                '<select id="genderSelect" class="form-select" required>' +
                                    '<option value="">Select Gender...</option>' +
                                    '<option value="M">Male</option>' +
                                    '<option value="F">Female</option>' +
                                    '<option value="U">Unknown</option>' +
                                '</select>' +
                            '</div>' +
                            '<div class="form-group">' +
                                '<label>Prefix Of</label>' +
                                '<select id="prefixOfSelect" class="form-select">' +
                                    '<option value="">Select Type...</option>' +
                                    '<option value="Patient">Patient</option>' +
                                    '<option value="Doctor">Doctor</option>' +
                                    '<option value="Staff">Staff</option>' +
                                '</select>' +
                            '</div>' +
                        '</div>' +
                        '<div class="form-actions">' +
                            '<button type="button" onclick="Tab4.clearForm()" class="btn btn-danger">Clear</button>' +
                            '<button type="button" onclick="Tab4.savePrefix()" class="btn btn-success">Save Record</button>' +
                        '</div>' +
                        '</form>'
                },
                {
                    xtype: 'grid',
                    id: 'prefixGrid',
                    region: 'center',
                    store: PrefixStoreModule.getStore(),
                    tbar: [{ xtype: 'component', html: '<b>Existing Prefixes</b>' }, '->'],
                    columns: [
                        { text: 'ID', dataIndex: 'id', width: 80, align: 'center' },
                        { text: 'Prefix Name', dataIndex: 'prefixName', flex: 1 },
                        { text: 'Gender', dataIndex: 'gender', flex: 1 },
                        { text: 'Prefix Type', dataIndex: 'prefixOf', flex: 1.5 },
                        {
                            xtype: 'actioncolumn',
                            text: 'Action',
                            width: 80,
                            align: 'center',
                            items: [{
                                iconCls: 'x-fa fa-trash',
                                tooltip: 'Delete',
                                handler: function(grid, rowIndex) {
                                    var record = grid.getStore().getAt(rowIndex);
                                    if (confirm('Delete this prefix?')) {
                                        if (typeof PrefixService !== 'undefined') {
                                            PrefixService.deletePrefix(record.get('id'), {
                                                callback: function() {
                                                    alert('Deleted successfully');
                                                    PrefixStoreModule.getStore().load();
                                                },
                                                errorHandler: function(e) { alert('Error: ' + e); }
                                            });
                                        }
                                    }
                                }
                            }]
                        }
                    ]
                }
            ],
            listeners: {
                activate: function() {
                    var store = PrefixStoreModule.getStore();
                    if (store && !store.isLoading()) { store.load(); }
                }
            }
        };
    }

    function clearForm() {
        document.getElementById('prefixNameInput').value = '';
        document.getElementById('genderSelect').value = '';
        document.getElementById('prefixOfSelect').value = '';
    }

    function savePrefix() {
        var prefixName = document.getElementById('prefixNameInput').value;
        var gender = document.getElementById('genderSelect').value;
        var prefixOf = document.getElementById('prefixOfSelect').value;

        if (!prefixName || !gender) {
            alert('Please fill in Prefix Name and Gender');
            return;
        }

        var values = { prefixName: prefixName, gender: gender, prefixOf: prefixOf };

        if (typeof PrefixService === 'undefined') {
            alert('DWR Service not available.');
            return;
        }

        PrefixService.savePrefix(values, {
            callback: function() {
                alert('Prefix saved successfully!');
                PrefixStoreModule.getStore().load();
                clearForm();
            },
            errorHandler: function(errorString) {
                alert('Failed to save prefix: ' + errorString);
            }
        });
    }

    return {
        create: createTab,
        clearForm: clearForm,
        savePrefix: savePrefix
    };
})();
</script>

