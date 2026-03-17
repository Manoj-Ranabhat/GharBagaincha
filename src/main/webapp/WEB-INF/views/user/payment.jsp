<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Processing Payment...</title>
</head>
<body>
    <h2>Redirecting to eSewa...</h2>
  <form id="esewaForm" action="https://uat.esewa.com.np/epay/main" method="POST">
        <input type="hidden" name="tAmt" value="${totalAmount}" />
        <input type="hidden" name="amt" value="${totalAmount}" />
        <input type="hidden" name="txAmt" value="0" />
        <input type="hidden" name="psc" value="0" />
        <input type="hidden" name="pdc" value="0" />
        <input type="hidden" name="scd" value="${productCode}" />
        <input type="hidden" name="pid" value="${transactionUuid}" />
        <input type="hidden" name="su" value="${successUrl}" />
        <input type="hidden" name="fu" value="${failUrl}" />
    </form>

    <script>
        document.getElementById("esewaForm").submit();
    </script>
</body>
</html>