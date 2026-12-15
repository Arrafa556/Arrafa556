import html
import pyodbc

CONN_STR = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=localhost\\SQLEXPRESS;"
    "DATABASE=TokoKelentong;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

# Pilih hanya kolom yang aman dipublikasikan (tanpa NomerHp)
QUERY = """
SELECT Nama, Kota, Tanggal, Keterangan, Produk, Jumlah, Total
FROM vw_PesananLengkap
ORDER BY Tanggal
"""

with pyodbc.connect(CONN_STR) as conn:
    cur = conn.cursor()
    cur.execute(QUERY)
    kolom = [k[0] for k in cur.description]
    baris = cur.fetchall()

kepala = "".join(f"<th>{html.escape(k)}</th>" for k in kolom)
isi = ""
for b in baris:
    sel = "".join(f"<td>{html.escape(str(v if v is not None else ''))}</td>" for v in b)
    isi += f"        <tr>{sel}</tr>\n"

halaman = f"""<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Data Pesanan</title>
  <style>
    body {{ font-family: Arial, sans-serif; max-width: 960px; margin: 40px auto; padding: 0 16px; }}
    h1 {{ color: #3b8ea5; }}
    .bungkus {{ overflow-x: auto; }}
    table {{ border-collapse: collapse; width: 100%; }}
    th, td {{ border: 1px solid #ccc; padding: 8px 12px; text-align: left; }}
    th {{ background: #3b8ea5; color: #fff; }}
    tr:nth-child(even) {{ background: #f3f7f9; }}
  </style>
</head>
<body>
  <h1>Data Pesanan</h1>
  <p>{len(baris)} baris data.</p>
  <div class="bungkus">
    <table>
      <thead><tr>{kepala}</tr></thead>
      <tbody>
{isi}      </tbody>
    </table>
  </div>
</body>
</html>
"""

with open("index.html", "w", encoding="utf-8") as f:
    f.write(halaman)

print("index.html dibuat:", len(baris), "baris")