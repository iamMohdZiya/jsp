<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<script type="text/javascript">
var Tab2 = (function() {
    function showPatientPopup() {
        Ext.create('Ext.window.Window', {
            title: 'Patient Details & Notes',
            width: 900,
            height: 700,
            layout: 'border',
            modal: true,
            items: [
                {
                    region: 'north',
                    height: 280,
                    bodyPadding: 20,
                    scrollable: true,
                    html: '<h3>Patient Information</h3>' +
                        '<table class="info-table">' +
                            '<tr><td><b>Patient Name:</b></td><td>John Doe</td></tr>' +
                            '<tr><td><b>MRN:</b></td><td>MRN-2024-001</td></tr>' +
                            '<tr><td><b>Date Of Birth:</b></td><td>15-01-1990 (34 Years)</td></tr>' +
                            '<tr><td><b>Gender:</b></td><td>Male</td></tr>' +
                            '<tr><td><b>Address:</b></td><td>123 Medical Lane, Healthcare City, NY 10012</td></tr>' +
                            '<tr><td><b>Registration:</b></td><td>10-Feb-2024</td></tr>' +
                            '<tr><td><b>Status:</b></td><td>Active</td></tr>' +
                        '</table>'
                },
                {
                    region: 'center',
                    xtype: 'panel',
                    title: 'Medical Note',
                    layout: 'fit',
                    margin: 10,
                    items: [
                        {
                            xtype: 'htmleditor',
                            value: '<p><strong>Investigations Requested:</strong></p>' +
                                '<ul><li>Test 1</li><li>Test 2</li><li>Test 3</li></ul>',
                            enableColors: false,
                            enableAlignment: false
                        }
                    ]
                }
            ],
            buttons: [
                {
                    text: 'Save Notes',
                    handler: function() {
                        Ext.Msg.alert('Success', 'Patient notes have been saved successfully.');
                    }
                }
            ]
        }).show();
    }

    function createTab() {
        return {
            title: 'Tab 2: Patient Details',
            bodyPadding: 20,
            items: [
                {
                    xtype: 'button',
                    text: 'View Patient Details & Notes',
                    scale: 'medium',
                    handler: showPatientPopup
                }
            ]
        };
    }

    return {
        create: createTab
    };
})();
</script>

