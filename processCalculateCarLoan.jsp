S<%-- 
    Document   : CalculateCarLoan
    Created on : 14 Apr 2026, 3:20:24?pm
    Author     : DELL
--%>

<%@ page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Car Loan Calculation</title>
</head>
<body>

<h1>Perform Car Loan Calculation</h1>
<hr>

<%
    String amount = request.getParameter("amount");
    String period = request.getParameter("period");

    // IF form not submitted ? show form
    if (amount == null || period == null) {
%>

<form method="post">
    <fieldset>
        <legend>Loan Calculation</legend>

        <label>Loan Amount *</label>
        <input type="text" name="amount" placeholder="Amount" required>
        <br><br>

        <label>Period</label>
        <select name="period">
            <option value="3">3 years</option>
            <option value="4">4 years</option>
            <option value="5">5 years</option>
            <option value="7">7 years</option>
        </select>
        <br><br>

        <input type="submit" value="Submit">
        <input type="reset" value="Cancel">

    </fieldset>
</form>

<%
    } else {
        // PROCESS calculation
        double loanAmount = Double.parseDouble(amount);
        int loanPeriod = Integer.parseInt(period);

        double rate = 0.05;
        double totalLoan = loanAmount + (loanAmount * rate * loanPeriod);

        DecimalFormat df = new DecimalFormat("#.00");
%>

<h2 style="color:blue;">Details of car loan:</h2>

<p>Loan Request : <%= loanAmount %></p>
<p>Period of payment : <%= loanPeriod %></p>
<p>Total Loan (+ interest) : <%= df.format(totalLoan) %></p>

<%
    }
%>

<hr>
<p>©2026-Racha</p>

</body>
</html>
