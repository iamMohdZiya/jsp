<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Mednet Labs - Training Assignment Application</title>
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/extjs/6.2.0/classic/theme-triton/resources/theme-triton-all.css">

    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/extjs/6.2.0/ext-all.js"></script>
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/extjs/6.2.0/classic/theme-triton/theme-triton.js"></script>
    <script type='text/javascript' src='dwr/engine.js'></script>
    <script type='text/javascript' src='dwr/util.js'></script>
    <script type='text/javascript' src='dwr/interface/PrefixService.js'></script>

<style type="text/css">
    /* Reset & ExtJS Overrides */
    html, body { margin: 0; padding: 0; height: 100%; font-family: sans-serif; }
    .x-tab-bar, .x-panel-body, .x-tabpanel-body, .x-tab, .x-tab-text { visibility: visible !important; }
    .x-tab-bar, .x-panel-body, .x-tabpanel-body { display: block !important; }
    .x-tab { display: inline-block !important; }
    .x-tab-bar-body-el { display: flex !important; overflow-x: auto !important; }

    /* Layout & Forms */
    .form-row, .inline-form { display: flex; flex-wrap: wrap; gap: 15px; align-items: flex-end; }
    .inline-form { gap: 10px; align-items: center; }
    .form-group { flex: 1; min-width: 180px; }
    .form-group label { display: block; font-weight: 600; margin-bottom: 5px; font-size: 13px; }
    .form-input, .form-select { width: 100%; padding: 8px 10px; border: 1px solid #ccc; border-radius: 4px; font-size: 14px; box-sizing: border-box; }
    .form-actions { margin-top: 15px; text-align: right; }
    .separator { border-left: 1px solid #ccc; height: 25px; margin: 0 10px; }

    /* Buttons */
    .btn { padding: 8px 16px; border: none; border-radius: 4px; cursor: pointer; font-size: 14px; color: #fff; }
    .btn:disabled { opacity: 0.6; cursor: not-allowed; }
    .btn-primary { background: #3498db; }
    .btn-success { background: #27ae60; }
    .btn-danger { background: #e74c3c; margin-right: 10px; }
    .btn-large { padding: 12px 24px; font-size: 16px; }

    /* Utilities (Tables, Center Content, JSON) */
    .info-table { width: 100%; border-collapse: collapse; }
    .info-table td { padding: 8px 10px; border-bottom: 1px solid #eee; }

    .center-content { display: flex; flex-direction: column; align-items: center; justify-content: center; height: 100%; text-align: center; padding: 40px; }
    .pdf-icon { font-size: 64px; margin-bottom: 20px; }

    .json-display { margin: 0; padding: 15px; background: #f5f5f5; font-family: monospace; white-space: pre-wrap; overflow: auto; height: 100%; }
</style>

    <script type="text/javascript" src="${pageContext.request.contextPath}/js/stores/staticStores.js"></script>
    <script type="text/javascript" src="${pageContext.request.contextPath}/js/stores/prefixS.js"></script>
    <script type="text/javascript" src="${pageContext.request.contextPath}/js/utils/searching.js"></script>
    <script type="text/javascript" src="${pageContext.request.contextPath}/js/tab8.js"></script>
</head>
<body>
    <%@ include file="jsp/tab1.jsp" %>
    <%@ include file="jsp/tab2.jsp" %>
    <%@ include file="jsp/tab3.jsp" %>
    <%@ include file="jsp/tab4.jsp" %>
    <%@ include file="jsp/tab5.jsp" %>
    <%@ include file="jsp/tab6.jsp" %>
    <%@ include file="jsp/tab7.jsp" %>
    <script type="text/javascript" src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>