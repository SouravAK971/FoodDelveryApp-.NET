<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrdersGraph.aspx.cs" Inherits="FoodHouse.OrdersGraph" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Orders Graph</title>

    <!-- Chart.js CDN -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Orders by Payment Method</h2>

        <canvas id="ordersChart" width="400" height="200"></canvas>

        <!-- Hidden field to pass data -->
        <asp:HiddenField ID="hfChartData" runat="server" />
    </form>

    <script>
        var data = JSON.parse(document.getElementById('<%= hfChartData.ClientID %>').value);

        var labels = Object.keys(data);
        var values = Object.values(data);

        var ctx = document.getElementById('ordersChart').getContext('2d');

        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Total Orders',
                    data: values,
                    backgroundColor: 'rgba(54, 162, 235, 0.6)'
                }]
            }
        });
    </script>
</body>
</html>
