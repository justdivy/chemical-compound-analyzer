<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chemical Analysis Result</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Share+Tech+Mono&family=Rajdhani:wght@400;600;700&display=swap" rel="stylesheet">
</head>
<body>
    <canvas id="moleculeCanvas"></canvas>

    <!-- Floating periodic element badges -->
    <div class="element-badge" style="top:8%;left:5%">H<span>1</span></div>
    <div class="element-badge" style="top:15%;right:7%">O<span>8</span></div>
    <div class="element-badge" style="bottom:20%;left:8%">C<span>6</span></div>
    <div class="element-badge" style="bottom:10%;right:5%">N<span>7</span></div>

    <div class="main-container">
        <div class="card">
            <div class="card-header">
                <div class="atom-icon">
                    <div class="nucleus"></div>
                    <div class="orbit orbit-1"></div>
                    <div class="orbit orbit-2"></div>
                    <div class="orbit orbit-3"></div>
                </div>
                <h2>Analysis <span>Result</span></h2>
            </div>

            <div class="divider"><span>? COMPOUND DATA ?</span></div>

            <div class="info-row">
                <span class="info-label">Formula</span>
                <span class="info-value"><%= request.getAttribute("formula") %></span>
            </div>
            <div class="info-row">
                <span class="info-label">Compound</span>
                <span class="info-value" style="font-size:13px;color:#d4fff5;"><%= request.getAttribute("compoundName") %></span>
            </div>

            <h3>  Element Composition</h3>
            <table>
                <tr>
                    <th>Element</th>
                    <th>Atom Count</th>
                </tr>
                <%
                    Map<String, Integer> elements =
                    (Map<String, Integer>) request.getAttribute("elements");
                    for (Map.Entry<String, Integer> entry : elements.entrySet()) {
                %>
                <tr>
                    <td><%= entry.getKey() %></td>
                    <td><%= entry.getValue() %></td>
                </tr>
                <%  } %>
            </table>

            <div class="weight-block">
                <span class="weight-label">Molecular Weight</span>
                <div>
                    <span class="weight-value"><%= request.getAttribute("weight") %></span>
                    <span class="weight-unit">g/mol</span>
                </div>
            </div>

            <a href="index.html" class="back-link">Analyze Another Compound</a>

            <div class="card-footer">
                <span>Molecular Engine v2.4</span>
                <span class="dot"> </span>
                <span>IUPAC Standards</span>
            </div>
        </div>
    </div>

    <script>
        const canvas = document.getElementById('moleculeCanvas');
        const ctx = canvas.getContext('2d');
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
        const nodes = Array.from({length: 35}, () => ({
            x: Math.random() * canvas.width,
            y: Math.random() * canvas.height,
            vx: (Math.random() - 0.5) * 0.6,
            vy: (Math.random() - 0.5) * 0.6,
            r: Math.random() * 3 + 2
        }));
        function draw() {
            ctx.clearRect(0, 0, canvas.width, canvas.height);
            nodes.forEach(n => {
                n.x += n.vx; n.y += n.vy;
                if (n.x < 0 || n.x > canvas.width) n.vx *= -1;
                if (n.y < 0 || n.y > canvas.height) n.vy *= -1;
            });
            for (let i = 0; i < nodes.length; i++) {
                for (let j = i + 1; j < nodes.length; j++) {
                    const dx = nodes[i].x - nodes[j].x;
                    const dy = nodes[i].y - nodes[j].y;
                    const dist = Math.sqrt(dx*dx + dy*dy);
                    if (dist < 140) {
                        ctx.beginPath();
                        ctx.strokeStyle = `rgba(0,255,180,${0.12 * (1 - dist/140)})`;
                        ctx.lineWidth = 1;
                        ctx.moveTo(nodes[i].x, nodes[i].y);
                        ctx.lineTo(nodes[j].x, nodes[j].y);
                        ctx.stroke();
                    }
                }
            }
            nodes.forEach(n => {
                ctx.beginPath();
                ctx.arc(n.x, n.y, n.r, 0, Math.PI * 2);
                ctx.fillStyle = 'rgba(0,255,180,0.5)';
                ctx.fill();
            });
            requestAnimationFrame(draw);
        }
        draw();
    </script>
</body>
</html>
