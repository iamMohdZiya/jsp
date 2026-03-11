<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<script type="text/javascript">
var Tab7 = (function() {

    function createTab() {
        return {
            title: 'Tab 7: PDF Generation',
            layout: 'fit',
            style: 'margin: 15px;',
            html: '<div style="display: flex; flex-direction: column; align-items: center; justify-content: center; height: 100%; padding: 40px; background: white; border-radius: 8px; box-shadow: 0 1px 3px rgba(0,0,0,0.1);">' +
                '<div style="text-align: center;">' +
                    '<div style="font-size: 64px; color: #dc2626; margin-bottom: 20px;">' +
                        '<i class="x-fa fa-file-pdf-o"></i>' +
                    '</div>' +
                    '<h2 style="color: #1f2937; font-size: 24px; margin-bottom: 10px;">Prefix Master PDF Download</h2>' +
                    '<p style="color: #6b7280; font-size: 14px; max-width: 400px; margin-bottom: 30px;">' +
                        'Download the Prefix Master table as a professional PDF document with all current records.' +
                    '</p>' +
                    '<button id="pdfGenerateBtn" onclick="Tab7.generatePdf()" ' +
                        'style="padding: 12px 30px; background: #27ae60; color: white; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; display: inline-flex; align-items: center; gap: 10px;">' +
                        '<i class="x-fa fa-refresh"></i> Generate & Download PDF' +
                    '</button>' +
                '</div>' +
            '</div>'
        };
    }

    function generatePdf() {
        var btn = document.getElementById('pdfGenerateBtn');
        var originalText = btn.innerHTML;

        btn.innerHTML = '<i class="x-fa fa-spinner fa-spin"></i> Generating PDF...';
        btn.disabled = true;
        btn.style.opacity = '0.7';

        var xhr = new XMLHttpRequest();
        xhr.open('GET', '/eighttab/api/pdf/generate', true);

        xhr.onload = function() {
            if (xhr.status === 200) {
                console.log('PDF generation successful');

                try {
                    var result = JSON.parse(xhr.responseText);
                    console.log('Generation response:', result);

                    btn.innerHTML = '<i class="x-fa fa-download"></i> Downloading...';

                    setTimeout(function() {
                        // Use iframe for download
                        var iframe = document.createElement('iframe');
                        iframe.style.display = 'none';
                        iframe.src = '/eighttab/api/pdf/download';
                        document.body.appendChild(iframe);

                        // Reset button
                        setTimeout(function() {
                            btn.innerHTML = originalText;
                            btn.disabled = false;
                            btn.style.opacity = '1';
                            document.body.removeChild(iframe);
                        }, 2000);
                    }, 500);
                } catch (e) {
                    console.error('Parse error:', e);
                    alert('Failed to parse PDF generation response: ' + e.message);
                    btn.innerHTML = originalText;
                    btn.disabled = false;
                    btn.style.opacity = '1';
                }
            } else {
                console.error('PDF generation failed:', xhr.status);
                btn.innerHTML = originalText;
                btn.disabled = false;
                btn.style.opacity = '1';

                try {
                    var error = JSON.parse(xhr.responseText);
                    var message = error.error || 'Failed to generate PDF. Please try again.';
                    alert(message);
                } catch (e) {
                    alert('Failed to generate PDF. Status: ' + xhr.status + '. Check server logs for details.');
                }
            }
        };

        xhr.onerror = function() {
            btn.innerHTML = originalText;
            btn.disabled = false;
            btn.style.opacity = '1';
            alert('Request failed. Please check your connection.');
        };

        xhr.send();
    }

    return {
        create: createTab,
        generatePdf: generatePdf
    };
})();
</script>

