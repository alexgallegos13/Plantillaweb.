import{n as e}from"./index-CyX9BHl4.js";var t=e=>String(e??``).replace(/[&<>"']/g,e=>({"&":`&amp;`,"<":`&lt;`,">":`&gt;`,'"':`&quot;`,"'":`&#39;`})[e]);function n(e){let t=[2,1,3,1,1,2,1,3,2,1,2,2,1,1,3,2,1,2,3,1,1,2,1,1,2,3,1,2,2,1,1,3],n=10,r=[];for(let e=0;e<t.length;e++){let i=t[e];e%2==0&&r.push(`<rect x="${n}" y="0" width="${i*1.5}" height="34" fill="#000" />`),n+=i*1.5}return`
    <svg width="${n+10}" height="38" viewBox="0 0 ${n+10} 38" style="margin: 0 auto; display: block;">
      ${r.join(``)}
    </svg>
    <div style="font-family: 'Courier New', monospace; font-size: 10px; font-weight: 900; letter-spacing: 2px; text-align: center; margin-top: 2px;">
      *PRE-${e}*
    </div>
  `}var r=async(r,i,a)=>{let o=i?.dataempresa??{},s=i?.dataMesa??{},c=Array.isArray(i?.productos)?i.productos:[],l=o?.simbolo_moneda??`S/`,u=Number(i?.subtotal??0),d=Number(i?.igv??0),f=Number(i?.total??0),p=i?.porcentajeIgv??18,m=new Date,h=m.toLocaleDateString(`es-PE`,{day:`2-digit`,month:`2-digit`,year:`numeric`}),g=m.toLocaleTimeString(`es-PE`,{hour:`2-digit`,minute:`2-digit`,second:`2-digit`}),_=c.map(e=>`
        <tr style="border-bottom: 1px dashed #bbb;">
          <td style="padding: 4px 0; font-weight: 900; font-size: 13px; width: 12%; vertical-align: top;">
            ${t(e.cantidad)}x
          </td>
          <td style="padding: 4px 4px; font-weight: 900; font-size: 13px; width: 63%; text-transform: uppercase; vertical-align: top;">
            ${t(e.descripcion??e.productos?.nombre??`-`)}
          </td>
          <td style="padding: 4px 0; font-weight: 900; font-size: 13px; width: 25%; text-align: right; font-family: 'Courier New', monospace; vertical-align: top;">
            ${l} ${Number(e.total??0).toFixed(2)}
          </td>
        </tr>`).join(``),v=`<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8" />
<title>Precuenta - ${t(s?.nombre??`Mesa`)}</title>
<style>
  @page {
    size: 80mm auto;
    margin: 0;
  }
  * {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
  }
  html, body {
    width: 100%;
    background-color: #f3f4f6;
    color: #000;
    font-family: "Courier New", Courier, monospace;
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }
  .ticket-container {
    width: 76mm;
    margin: 10px auto;
    background: #ffffff;
    padding: 5mm 3.5mm;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
    border: 1px solid #d1d5db;
    border-radius: 6px;
    line-height: 1.25;
  }
  @media print {
    html, body {
      background: transparent !important;
      padding: 0 !important;
      margin: 0 !important;
    }
    .ticket-container {
      width: 76mm !important;
      margin: 0 auto !important;
      padding: 3mm 2mm !important;
      box-shadow: none !important;
      border: none !important;
      border-radius: 0 !important;
    }
  }
  .linea-doble {
    border-top: 3px double #000;
    margin: 6px 0;
  }
  .linea-punteada {
    border-top: 2px dashed #000;
    margin: 6px 0;
  }
  .center {
    text-align: center;
  }
</style>
</head>
<body>
  <div class="ticket-container">
    <div class="center" style="margin-bottom: 4px;">
      <div style="font-size: 19px; font-weight: 900; letter-spacing: 0.5px; text-transform: uppercase;">
        ${t(o?.nombre||`POLLERÍA "EL FOGÓN DE ORO"`)}
      </div>
      <div style="font-size: 11px; font-weight: bold; margin-top: 1px;">
        RUC: 20608945123 • Sede Principal
      </div>
      <div style="font-size: 10px; font-weight: bold; color: #333;">
        ${t(o?.direccion_fiscal||`Av. El Porvenir 124, Lima`)}
      </div>
    </div>

    <div class="linea-doble"></div>

    <div style="border: 2px solid #000; padding: 4px; text-align: center; font-size: 16px; font-weight: 900; letter-spacing: 1px;">
      *** PRE-CUENTA DE CONSUMO ***
    </div>

    <div style="background: #000; color: #fff; padding: 6px 4px; text-align: center; font-size: 20px; font-weight: 900; text-transform: uppercase; margin: 6px 0; border-radius: 4px;">
      MESA: ${t(s?.nombre??`01`)}
    </div>

    <div style="font-size: 12px; font-weight: 900; padding: 2px 0;">
      <div style="display: flex; justify-content: space-between;">
        <span>FECHA: ${h}</span>
        <span>HORA: ${g}</span>
      </div>
    </div>

    <div class="linea-punteada"></div>

    <table style="width: 100%; border-collapse: collapse;">
      <thead>
        <tr style="border-bottom: 2px solid #000; font-size: 11px; font-weight: 900; text-transform: uppercase;">
          <th style="text-align: left; padding-bottom: 3px;">CANT</th>
          <th style="text-align: left; padding-bottom: 3px;">DESCRIPCIÓN</th>
          <th style="text-align: right; padding-bottom: 3px;">TOTAL</th>
        </tr>
      </thead>
      <tbody>
        ${_}
      </tbody>
    </table>

    <div class="linea-punteada"></div>

    {/* Totales */}
    <div style="font-size: 13px; font-weight: bold; line-height: 1.4;">
      <div style="display: flex; justify-content: space-between;">
        <span>OP. GRAVADA (SUBTOTAL):</span>
        <span style="font-family: 'Courier New', monospace;">${l} ${u.toFixed(2)}</span>
      </div>
      <div style="display: flex; justify-content: space-between;">
        <span>IGV (${p}%):</span>
        <span style="font-family: 'Courier New', monospace;">${l} ${d.toFixed(2)}</span>
      </div>
      
      <div class="linea-doble"></div>

      <div style="display: flex; justify-content: space-between; align-items: baseline; font-size: 20px; font-weight: 900; margin: 4px 0;">
        <span>TOTAL A PAGAR:</span>
        <span style="font-family: 'Courier New', monospace;">${l} ${f.toFixed(2)}</span>
      </div>
    </div>

    <div class="linea-doble"></div>

    {/* Código de barras */}
    <div style="margin: 6px 0;">
      ${n(String(Date.now()).slice(-5))}
    </div>

    <div class="center" style="font-size: 10px; font-weight: 900; line-height: 1.3; margin-top: 6px;">
      ESTE DOCUMENTO NO ES COMPROBANTE DE PAGO<br/>
      SOLICITE SU BOLETA O FACTURA EN CAJA<br/>
      ¡GRACIAS POR SU PREFERENCIA!
    </div>

    <div style="text-align: center; font-size: 10px; font-weight: bold; margin-top: 8px; border-top: 1px dashed #666; padding-top: 4px; letter-spacing: 2px;">
      - - - - - ✂ CORTE DE TICKET - - - - -
    </div>
  </div>
</body>
</html>`;if(r===`html`)return v;e(v,a)};export{r as PrecuentaTicket,r as default};