<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<script type="text/javascript">
var Tab3 = (function() {

    var staticStaffData = [
        { name: 'Dr. John Smith', staffCode: 'DOC001', userType: 'Doctor' },
        { name: 'Jane Wilson', staffCode: 'STF002', userType: 'Staff' },
        { name: 'Dr. Emily Brown', staffCode: 'CON003', userType: 'Consultant' },
        { name: 'Michael Johnson', staffCode: 'STF004', userType: 'Staff' },
        { name: 'Dr. Sarah Davis', staffCode: 'DOC005', userType: 'Doctor' },
        { name: 'Robert Martinez', staffCode: 'STF006', userType: 'Staff' },
        { name: 'Dr. Lisa Anderson', staffCode: 'CON007', userType: 'Consultant' },
        { name: 'David Thompson', staffCode: 'STF008', userType: 'Staff' },
        { name: 'Dr. Jennifer Garcia', staffCode: 'DOC009', userType: 'Doctor' },
        { name: 'William Lee', staffCode: 'STF010', userType: 'Staff' },
        { name: 'Dr. Amanda White', staffCode: 'DOC011', userType: 'Doctor' },
        { name: 'Christopher Harris', staffCode: 'STF012', userType: 'Staff' },
        { name: 'Dr. Patricia Clark', staffCode: 'CON013', userType: 'Consultant' },
        { name: 'Daniel Lewis', staffCode: 'STF014', userType: 'Staff' },
        { name: 'Dr. Barbara Robinson', staffCode: 'DOC015', userType: 'Doctor' },
        { name: 'Matthew Walker', staffCode: 'STF016', userType: 'Staff' },
        { name: 'Dr. Susan Hall', staffCode: 'CON017', userType: 'Consultant' },
        { name: 'Andrew Young', staffCode: 'STF018', userType: 'Staff' },
        { name: 'Dr. Nancy King', staffCode: 'DOC019', userType: 'Doctor' },
        { name: 'Joshua Wright', staffCode: 'STF020', userType: 'Staff' },
        { name: 'Dr. Karen Scott', staffCode: 'DOC021', userType: 'Doctor' },
        { name: 'Ryan Adams', staffCode: 'STF022', userType: 'Staff' },
        { name: 'Dr. Betty Nelson', staffCode: 'CON023', userType: 'Consultant' },
        { name: 'Kevin Carter', staffCode: 'STF024', userType: 'Staff' },
        { name: 'Dr. Dorothy Mitchell', staffCode: 'DOC025', userType: 'Doctor' },
        { name: 'Brandon Perez', staffCode: 'STF026', userType: 'Staff' },
        { name: 'Dr. Helen Roberts', staffCode: 'CON027', userType: 'Consultant' },
        { name: 'Jason Turner', staffCode: 'STF028', userType: 'Staff' },
        { name: 'Dr. Sandra Phillips', staffCode: 'DOC029', userType: 'Doctor' },
        { name: 'Tyler Campbell', staffCode: 'STF030', userType: 'Staff' }
    ];

    function filterData(allData, nameFilter, typeFilter) {
        return allData.filter(function(record) {
            var matchName = !nameFilter || record.name.toLowerCase().indexOf(nameFilter.toLowerCase()) !== -1;
            var matchType = !typeFilter || record.userType === typeFilter;
            return matchName && matchType;
        });
    }

    function createTab() {
        var staffStore = Ext.create('Ext.data.Store', {
            storeId: 'patientListStore',
            fields: ['name', 'staffCode', 'userType', 'phone', 'dept', 'status', 'joiningDate'],
            pageSize: 10,
            data: staticStaffData,
            proxy: {
                type: 'memory',
                enablePaging: true,
                reader: {
                    type: 'json'
                }
            },
            autoLoad: true
        });

        function doSearch() {
            var nameVal = Ext.getCmp('searchName') ? Ext.getCmp('searchName').getValue() : '';
            var typeVal = Ext.getCmp('searchType') ? Ext.getCmp('searchType').getValue() : '';

            staffStore.clearFilter(true);

            staffStore.filterBy(function(record) {
                var matchName = true;
                var matchType = true;

                if (nameVal && nameVal.trim() !== '') {
                    matchName = record.get('name').toLowerCase().indexOf(nameVal.toLowerCase()) !== -1;
                }

                if (typeVal && typeVal.trim() !== '') {
                    matchType = record.get('userType') === typeVal;
                }

                return matchName && matchType;
            });
        }

        var searchDebounceTimer = null;
        var DEBOUNCE_DELAY = 300;

        function debouncedSearch() {
            clearTimeout(searchDebounceTimer);
            searchDebounceTimer = setTimeout(function() {
                doSearch();
            }, DEBOUNCE_DELAY);
        }

        return {
            title: 'Tab 3: Staff Directory',
            layout: 'fit',
            style: 'margin: 15px;',
            items: [
                {
                    xtype: 'grid',
                    id: 'patientListGrid',
                    cls: 'grid-enhanced grid-card',
                    columnLines: false,
                    style: 'border: 1px solid #e5e7eb; background: white;',
                    store: staffStore,
                    tbar: {
                        cls: 'toolbar-card',
                        padding: '16 16',
                        items: [
                            {
                                xtype: 'component',
                                html: '<div class="section-title">Staff Directory</div>',
                                margin: '0 20 0 0'
                            },
                            '->',
                            {
                                xtype: 'textfield',
                                id: 'searchName',
                                width: 220,
                                emptyText: 'Search by Name...',
                                enableKeyEvents: true,
                                listeners: { keyup: debouncedSearch }
                            },
                            { xtype: 'tbspacer', width: 10 },
                            {
                                xtype: 'combobox',
                                id: 'searchType',
                                store: Ext.create('Ext.data.Store', {
                                    fields: ['type'],
                                    data: [{ 'type': 'Staff' }, { 'type': 'Doctor' }, { 'type': 'Consultant' }]
                                }),
                                displayField: 'type',
                                valueField: 'type',
                                width: 150,
                                emptyText: 'User Type',
                                queryMode: 'local',
                                editable: false,
                                listeners: { change: function() { doSearch(); } }
                            },
                            { xtype: 'tbspacer', width: 10 },
                            {
                                xtype: 'button',
                                text: 'Clear',
                                cls: 'btn-danger',
                                handler: function() {
                                    Ext.getCmp('searchName').reset();
                                    Ext.getCmp('searchType').reset();
                                    staffStore.clearFilter();
                                }
                            }
                        ]
                    },
                    columns: [
                        {
                            text: 'Name',
                            dataIndex: 'name',
                            flex: 2,
                            minWidth: 150,
                            renderer: function(v) { return '<b>' + v + '</b>'; }
                        },
                        {
                            text: 'CODE',
                            dataIndex: 'staffCode',
                            flex: 1,
                            minWidth: 100,
                            renderer: function(v) { return '<span class="cell-code">' + v + '</span>'; }
                        },
                        {
                            text: 'USER TYPE',
                            dataIndex: 'userType',
                            flex: 1,
                            minWidth: 110,
                            renderer: function(value) {
                                var classMap = {
                                    'Staff': 'badge--type-staff',
                                    'Doctor': 'badge--type-doctor',
                                    'Consultant': 'badge--type-consultant'
                                };
                                var cls = classMap[value] || 'badge--type-staff';
                                return '<span class="badge ' + cls + '">' + value + '</span>';
                            }
                        },

                    ],
                    bbar: {
                        xtype: 'pagingtoolbar',
                        store: staffStore,
                        displayInfo: true,
                        displayMsg: '<span class="muted-text">Displaying {0} - {1} of {2}</span>',
                        emptyMsg: '<span class="muted-text">No records found</span>'
                    }
                }
            ]
        };
    }

    return {
        create: createTab
    };
})();
</script>

