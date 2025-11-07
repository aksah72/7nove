<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>Student Info</title>
  <style>
    body{font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial;margin:32px;background:#f7fafc;color:#0f172a}
    .container{max-width:700px;margin:0 auto;background:white;padding:18px;border-radius:8px;box-shadow:0 6px 18px rgba(15,23,42,0.08)}
    h1{margin:0 0 12px;font-size:20px}
    form{display:grid;grid-template-columns:repeat(2,1fr);gap:10px}
    label{font-size:13px}
    input{padding:8px;border:1px solid #cbd5e1;border-radius:6px;font-size:14px}
    .full{grid-column:1 / -1}
    button{padding:10px 14px;border-radius:8px;border:none;background:#2563eb;color:white;cursor:pointer}
    table{width:100%;border-collapse:collapse;margin-top:16px}
    th,td{padding:8px;border:1px solid #e2e8f0;text-align:left}
    th{background:#f1f5f9}
  </style>
</head>
<body>
  <div class="container">
    <h1>Student Record</h1>
    <form id="studentForm" onsubmit="return addRecord()">
      <div>
        <label for="name">Name</label>
        <input id="name" name="name" required>
      </div>
      <div>
        <label for="roll">Roll</label>
        <input id="roll" name="roll" required>
      </div>
      <div>
        <label for="section">Section</label>
        <input id="section" name="section">
      </div>
      <div>
        <label for="sem">Semester</label>
        <input id="sem" name="sem" type="number" min="1">
      </div>
      <div class="full">
        <label for="cgpa">CGPA</label>
        <input id="cgpa" name="cgpa" type="number" step="0.01" min="0" max="10">
      </div>
      <div class="full" style="display:flex;justify-content:flex-end">
        <button type="submit">Add</button>
      </div>
    </form>

    <table aria-label="Student table">
      <thead>
        <tr><th>Name</th><th>Roll</th><th>Section</th><th>Sem</th><th>CGPA</th></tr>
      </thead>
      <tbody id="records">
        <!-- rows appear here -->
      </tbody>
    </table>
  </div>

  <script>
    function addRecord(){
      const name = document.getElementById('name').value.trim();
      const roll = document.getElementById('roll').value.trim();
      const section = document.getElementById('section').value.trim();
      const sem = document.getElementById('sem').value.trim();
      const cgpa = document.getElementById('cgpa').value.trim();
      if(!name || !roll) return false;
      const tbody = document.getElementById('records');
      const tr = document.createElement('tr');
      tr.innerHTML = `<td>${escapeHtml(name)}</td><td>${escapeHtml(roll)}</td><td>${escapeHtml(section)}</td><td>${escapeHtml(sem)}</td><td>${escapeHtml(cgpa)}</td>`;
      tbody.appendChild(tr);
      document.getElementById('studentForm').reset();
      return false; // prevent real submit
    }
    function escapeHtml(s){return String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;').replaceAll("'","&#39;");}
  </script>
</body>
</html>

