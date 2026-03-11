<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<script type="text/javascript">
var Tab5 = (function() {
    function createTab() {
        return {
            title: 'Tab 5: Excel Manager',
            layout: 'border',
            style: 'margin: 15px;',
            items: [
                // NORTH: Action buttons using HTML
                {
                    xtype: 'panel',
                    region: 'north',
                    height: 120,
                    cls: 'form-section card',
                    margin: '0 0 15 0',
                    html: '<div style="padding: 20px;">' +
                        '<div class="section-title" style="margin-bottom: 15px;">Excel Actions</div>' +
                        '<div style="display: flex; gap: 15px; flex-wrap: wrap; align-items: center;">' +
                            '<button onclick="window.location=\'/eighttab/api/excel/download\'" ' +
                                'style="padding: 10px 20px; background: #3498db; color: white; border: none; border-radius: 4px; cursor: pointer;">' +
                                '<i class="x-fa fa-download"></i> Download Data</button>' +
                            '<button onclick="window.location=\'/eighttab/api/excel/template\'" ' +
                                'style="padding: 10px 20px; background: #3498db; color: white; border: none; border-radius: 4px; cursor: pointer;">' +
                                '<i class="x-fa fa-file-excel-o"></i> Get Template</button>' +
                            '<div style="border-left: 1px solid #ddd; height: 30px; margin: 0 10px;"></div>' +
                            '<form id="excelUploadForm" enctype="multipart/form-data" style="display: flex; gap: 10px; align-items: center;">' +
                                '<input type="file" id="excelFileInput" name="file" accept=".xlsx,.xls" ' +
                                    'style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;" />' +
                                '<button type="button" onclick="Tab5.uploadExcel()" ' +
                                    'style="padding: 10px 20px; background: #27ae60; color: white; border: none; border-radius: 4px; cursor: pointer;">' +
                                    '<i class="x-fa fa-upload"></i> Upload</button>' +
                            '</form>' +
                        '</div>' +
                    '</div>'
                },
                // CENTER: Grid (ExtJS required for data display)
                {
                    xtype: 'grid',
                    region: 'center',
                    store: PrefixStoreModule.getStore(),
                    cls: 'grid-enhanced grid-card',
                    style: 'border: 1px solid #e5e7eb; background: white;',
                    columnLines: false,
                    viewConfig: {
                        stripeRows: true,
                        emptyText: '<div class="empty-state">No records found. Upload an Excel file to add data.</div>',
                        deferEmptyText: false,
                        trackOver: true
                    },
                    columns: [
                        { text: 'ID', dataIndex: 'id', width: 80, align: 'center', sortable: true,
                            renderer: function(v) { return '<span class="cell-id">' + v + '</span>'; }
                        },
                        { text: 'PREFIX NAME', dataIndex: 'prefixName', flex: 1, minWidth: 140, sortable: true,
                            renderer: function(v) { return '<span class="cell-name">' + v + '</span>'; }
                        },
                        { text: 'GENDER', dataIndex: 'gender', flex: 1, minWidth: 100, sortable: true,
                            renderer: function(value) {
                                var classMap = { 'M': 'badge--gender-m', 'F': 'badge--gender-f', 'U': 'badge--gender-u' };
                                var cls = classMap[value] || 'badge--gender-u';
                                return '<span class="badge ' + cls + '">' + (value || 'N/A') + '</span>';
                            }
                        },
                        { text: 'PREFIX TYPE', dataIndex: 'prefixOf', flex: 1.5, minWidth: 160, sortable: true,
                            renderer: function(v) { return '<span class="cell-muted">' + v + '</span>'; }
                        }
                    ],
                    tbar: {
                        padding: '12 15',
                        cls: 'toolbar-card',
                        items: [
                            { xtype: 'component', html: '<div class="section-title">Prefix Data</div>' }
                        ]
                    }
                }
            ],
            listeners: {
                activate: function() {
                    PrefixStoreModule.getStore().load();
                }
            }
        };
    }

    // Upload Excel using plain JavaScript
    function uploadExcel() {
        var fileInput = document.getElementById('excelFileInput');
        var file = fileInput.files[0];

        if (!file) {
            alert('Please select an Excel file first');
            return;
        }

        var formData = new FormData();
        formData.append('file', file);

        var xhr = new XMLHttpRequest();
        xhr.open('POST', '/eighttab/api/excel/upload', true);

        xhr.onload = function() {
            if (xhr.status === 200) {
                alert('Excel uploaded successfully! New records have been added.');
                PrefixStoreModule.getStore().load();
                fileInput.value = '';
            } else {
                var message = 'Upload failed.';
                try {
                    var result = JSON.parse(xhr.responseText);
                    if (result.message) message = result.message;
                } catch (e) {}
                alert(message);
            }
        };

        xhr.onerror = function() {
            alert('Upload failed. Please check your connection.');
        };

        xhr.send(formData);
    }

    return {
        create: createTab,
        uploadExcel: uploadExcel
    };
})();
</script>

