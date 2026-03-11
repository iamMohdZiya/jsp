<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<script type="text/javascript">
var Tab6 = (function() {

    function updateJsonDisplay() {
        var store = PrefixStoreModule.getStore();
        if (!store) return;

        var records = store.getRange();
        var jsonData = {
            meta: { timestamp: new Date().toISOString(), totalRecords: records.length, status: 'OK' },
            data: records.map(function(record) { return record.getData(); })
        };

        var jsonElement = document.getElementById('jsonDisplayArea');
        if (jsonElement) {
            jsonElement.innerHTML = JSON.stringify(jsonData, null, 2);
        }
    }

    function createTab() {
        return {
            title: 'Tab 6: REST API Manager',
            layout: 'border',
            defaults: { border: false },
            items: [
                {
                    xtype: 'panel',
                    region: 'north',
                    height: 200,
                    bodyPadding: 15,
                    margin: '0 0 10 0',
                    html: '<h3>Create New Record via API</h3>' +
                        '<form id="restApiForm">' +
                        '<div class="form-row">' +
                            '<div class="form-group">' +
                                '<label>Prefix Name</label>' +
                                '<input type="text" id="apiPrefixName" class="form-input" placeholder="e.g., Sr." required />' +
                            '</div>' +
                            '<div class="form-group">' +
                                '<label>Gender</label>' +
                                '<select id="apiGender" class="form-select" required>' +
                                    '<option value="">Select...</option>' +
                                    '<option value="M">Male</option>' +
                                    '<option value="F">Female</option>' +
                                    '<option value="U">Unknown</option>' +
                                '</select>' +
                            '</div>' +
                            '<div class="form-group">' +
                                '<label>Prefix Type</label>' +
                                '<select id="apiPrefixOf" class="form-select">' +
                                    '<option value="">Select...</option>' +
                                    '<option value="Patient">Patient</option>' +
                                    '<option value="Doctor">Doctor</option>' +
                                    '<option value="Staff">Staff</option>' +
                                '</select>' +
                            '</div>' +
                        '</div>' +
                        '<div class="form-actions">' +
                            '<button type="button" onclick="Tab6.clearForm()" class="btn btn-danger">Clear Form</button>' +
                            '<button type="button" id="postApiBtn" onclick="Tab6.postToApi()" class="btn btn-success">POST to API</button>' +
                        '</div>' +
                        '</form>'
                },
                {
                    xtype: 'panel',
                    region: 'center',
                    layout: 'fit',
                    tbar: [{ xtype: 'component', html: '<b>Live JSON Response</b>' }],
                    html: '<pre id="jsonDisplayArea" class="json-display">// Waiting for data...</pre>'
                }
            ],
            listeners: {
                activate: function() {
                    var store = PrefixStoreModule.getStore();
                    if (store) {
                        store.load();
                        store.on('load', updateJsonDisplay);
                        if (store.getCount() > 0) updateJsonDisplay();
                    }
                },
                deactivate: function() {
                    var store = PrefixStoreModule.getStore();
                    if (store) store.un('load', updateJsonDisplay);
                }
            }
        };
    }

    function clearForm() {
        document.getElementById('apiPrefixName').value = '';
        document.getElementById('apiGender').value = '';
        document.getElementById('apiPrefixOf').value = '';
    }

    function postToApi() {
        var prefixName = document.getElementById('apiPrefixName').value;
        var gender = document.getElementById('apiGender').value;
        var prefixOf = document.getElementById('apiPrefixOf').value;

        if (!prefixName || !gender) {
            alert('Please fill in Prefix Name and Gender');
            return;
        }

        var values = { prefixName: prefixName, gender: gender, prefixOf: prefixOf };
        var btn = document.getElementById('postApiBtn');
        var originalText = btn.innerHTML;

        btn.innerHTML = 'Sending...';
        btn.disabled = true;

        var xhr = new XMLHttpRequest();
        xhr.open('POST', '/eighttab/api/prefix/create', true);
        xhr.setRequestHeader('Content-Type', 'application/json');

        xhr.onload = function() {
            btn.innerHTML = originalText;
            btn.disabled = false;

            if (xhr.status === 200) {
                try {
                    var result = JSON.parse(xhr.responseText);
                    if (result.success) {
                        alert(result.message || 'Record created!');
                        PrefixStoreModule.getStore().load();
                        updateJsonDisplay();
                        clearForm();
                    } else {
                        alert(result.message || 'Failed to create record');
                    }
                } catch (e) {
                    alert('Invalid response from server');
                }
            } else {
                alert('Failed to create record. Status: ' + xhr.status);
            }
        };

        xhr.onerror = function() {
            btn.innerHTML = originalText;
            btn.disabled = false;
            alert('Request failed.');
        };

        xhr.send(JSON.stringify(values));
    }

    return {
        create: createTab,
        clearForm: clearForm,
        postToApi: postToApi,
        updateJsonDisplay: updateJsonDisplay
    };
})();
</script>


