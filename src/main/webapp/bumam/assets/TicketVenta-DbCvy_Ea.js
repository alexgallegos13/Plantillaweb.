import{o as e}from"./rolldown-runtime-C0FnF6B9.js";import{n as t,t as n}from"./index-CyX9BHl4.js";var r=e(n(),1),i=async e=>{let t=await(await fetch(e)).blob(),n=new FileReader;return new Promise((e,r)=>{n.onloadend=()=>{e(String(n.result))},n.onerror=r,n.readAsDataURL(t)})},a=[``,`UNO`,`DOS`,`TRES`,`CUATRO`,`CINCO`,`SEIS`,`SIETE`,`OCHO`,`NUEVE`],o={10:`DIEZ`,11:`ONCE`,12:`DOCE`,13:`TRECE`,14:`CATORCE`,15:`QUINCE`,16:`DIECISÉIS`,17:`DIECISIETE`,18:`DIECIOCHO`,19:`DIECINUEVE`},s=[`VEINTE`,`VEINTIUNO`,`VEINTIDÓS`,`VEINTITRÉS`,`VEINTICUATRO`,`VEINTICINCO`,`VEINTISÉIS`,`VEINTISIETE`,`VEINTIOCHO`,`VEINTINUEVE`],c=[``,``,`VEINTE`,`TREINTA`,`CUARENTA`,`CINCUENTA`,`SESENTA`,`SETENTA`,`OCHENTA`,`NOVENTA`],l=[``,`CIENTO`,`DOSCIENTOS`,`TRESCIENTOS`,`CUATROCIENTOS`,`QUINIENTOS`,`SEISCIENTOS`,`SETECIENTOS`,`OCHOCIENTOS`,`NOVECIENTOS`];function u(e){if(e<10)return a[e];if(e<20)return o[e];if(e<30)return s[e-20];let t=Math.floor(e/10),n=e%10;return n>0?`${c[t]} Y ${a[n]}`:c[t]}function d(e){if(e===0)return``;if(e===100)return`CIEN`;let t=Math.floor(e/100),n=e%100;if(t===0)return u(n);let r=l[t];return n>0?`${r} ${u(n)}`:r}function f(e){if(e===0)return`CERO`;if(e<1e3)return d(e);let t=Math.floor(e/1e6),n=Math.floor(e%1e6/1e3),r=e%1e3,i=[];return t>0&&i.push(t===1?`UN MILLÓN`:`${f(t)} MILLONES`),n>0&&i.push(n===1?`MIL`:`${d(n)} MIL`),r>0&&i.push(d(r)),i.join(` `)}function p(e,t){let[n,r]=e.toFixed(2).split(`.`);return`SON: ${f(parseInt(n,10))} CON ${r}/100 ${t}`}var m=e=>String(e??``).replace(/[&<>"']/g,e=>({"&":`&amp;`,"<":`&lt;`,">":`&gt;`,'"':`&quot;`,"'":`&#39;`})[e]);function h(e){let t=[2,1,3,1,1,2,1,3,2,1,2,2,1,1,3,2,1,2,3,1,1,2,1,1,2,3,1,2,2,1,1,3],n=10,r=[];for(let e=0;e<t.length;e++){let i=t[e];e%2==0&&r.push(`<rect x="${n}" y="0" width="${i*1.5}" height="32" fill="#000" />`),n+=i*1.5}return`
    <svg width="${n+10}" height="36" viewBox="0 0 ${n+10} 36" style="margin: 0 auto; display: block;">
      ${r.join(``)}
    </svg>
    <div style="font-family: 'Courier New', monospace; font-size: 10px; font-weight: 900; letter-spacing: 2px; text-align: center; margin-top: 2px;">
      *BOL-${e}*
    </div>
  `}var g=async(e,n,a)=>{let o=n?.dataventas??{},s=Array.isArray(n?.productos)?n.productos:[],c=Array.isArray(n?.metodosPago)?n.metodosPago:[],l=o?.fecha,u=new Date(l||Date.now()),d=n.dataempresa?.simbolo_moneda??`S/`,f=p(Number(o?.monto_total??0)+Number(o?.propina??0),n.dataempresa?.nombre_moneda),g=u.toLocaleDateString(`es-PE`,{day:`2-digit`,month:`2-digit`,year:`numeric`}),_=u.toLocaleTimeString(`es-PE`,{hour:`2-digit`,minute:`2-digit`,second:`2-digit`}),v=n?.dataempresa?.logo;if(typeof v==`string`&&v.trim()&&v!==`-`)try{await i(v)}catch{}let y=``;try{let e=`${n.dataempresa?.id_fiscal||`20608945123`}|${o.nro_comprobante||`B001-0005423`}|${o.monto_total}|${o.sub_total}|${o.total_impuestos}|${g}${_}|`;y=await r.toDataURL(e,{margin:1,width:140})}catch{y=``}let b=s.map(e=>`
        <tr style="border-bottom: 1px dashed #ccc;">
          <td colspan="4" style="padding: 4px 0 1px; font-weight: 900; font-size: 13px; text-transform: uppercase;">
            ${m(e.productos?.codigo_barras?`[${e.productos?.codigo_barras}] `:``)}${m(e.productos?.nombre??e.descripcion)}
          </td>
        </tr>
        <tr style="border-bottom: 1px dashed #ddd;">
          <td style="font-weight: 900; font-size: 13px; padding-bottom: 4px; width: 15%;">${m(e.cantidad)}</td>
          <td style="font-size: 11px; padding-bottom: 4px; width: 20%; text-align: center;">UND</td>
          <td style="font-family: 'Courier New', monospace; font-size: 12px; padding-bottom: 4px; width: 30%; text-align: right;">${d} ${Number(e.precio_venta??0).toFixed(2)}</td>
          <td style="font-family: 'Courier New', monospace; font-weight: 900; font-size: 13px; padding-bottom: 4px; width: 35%; text-align: right;">${d} ${Number(e.total??0).toFixed(2)}</td>
        </tr>`).join(``),x=c.map(e=>{let t=String(e.tipo??``).toLowerCase().trim()===`efectivo`;return`
        <tr>
          <td style="text-align: left; font-weight: 900; font-size: 12px; padding: 2px 0;">${m(e.tipo).toUpperCase()}:</td>
          <td style="text-align: right; font-weight: 900; font-size: 12px; padding: 2px 0; font-family: 'Courier New', monospace;">${d} ${Number(e.monto??0).toFixed(2)}</td>
        </tr>
        ${t&&Number(e.vuelto??0)>0?`<tr><td style="font-size: 11px; padding: 1px 0; color: #555;">VUELTO:</td><td style="text-align: right; font-size: 11px; padding: 1px 0; font-family: 'Courier New', monospace;">${d} ${Number(e.vuelto??0).toFixed(2)}</td></tr>`:``}`}).join(``),S=`<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8" />
<title>${m(n.nombreComprobante??`Boleta Electrónica`)}</title>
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
    {/* Encabezado */}
    <div class="center" style="margin-bottom: 4px;">
      <div style="font-size: 19px; font-weight: 900; letter-spacing: 0.5px; text-transform: uppercase;">
        ${m(n.dataempresa?.nombre||`POLLERÍA "EL FOGÓN DE ORO"`)}
      </div>
      <div style="font-size: 11px; font-weight: bold; margin-top: 1px;">
        RUC: ${m(n.dataempresa?.id_fiscal||`20608945123`)}
      </div>
      <div style="font-size: 10px; font-weight: bold; color: #333;">
        ${m(n.dataempresa?.direccion_fiscal||`Av. El Porvenir 124, Lima`)}
      </div>
    </div>

    <div class="linea-doble"></div>

    {/* Comprobante */}
    <div style="border: 2px solid #000; padding: 4px 2px; text-align: center; font-size: 15px; font-weight: 900; text-transform: uppercase; letter-spacing: 1px;">
      ${m(n.nombreComprobante||`BOLETA DE VENTA ELECTRÓNICA`)}
    </div>
    <div style="text-align: center; font-size: 16px; font-weight: 900; margin: 4px 0; font-family: 'Courier New', monospace;">
      N° ${m(o?.nro_comprobante||`B001-0005423`)}
    </div>

    <div class="linea-punteada"></div>

    {/* Metadata */}
    <div style="font-size: 11px; font-weight: bold; line-height: 1.4;">
      <div style="display: flex; justify-content: space-between;">
        <span>FECHA: ${g}</span>
        <span>HORA: ${_}</span>
      </div>
      <div>CAJERO: <strong>${m(n.nombrecajero||`Cajero Turno`)}</strong></div>
    </div>

    <div class="linea-punteada"></div>

    {/* Cliente */}
    <div style="font-size: 11px; font-weight: bold; line-height: 1.35;">
      <div>CLIENTE: <strong>${m(n.dataCliente?.nombres||`CLIENTES VARIOS`)}</strong></div>
      <div>DOC. IDENT: <strong>${m(n.dataCliente?.identificador_fiscal||`-`)}</strong></div>
      ${n.dataCliente?.direccion&&n.dataCliente.direccion!==`-`?`<div>DIRECCIÓN: ${m(n.dataCliente.direccion)}</div>`:``}
    </div>

    <div class="linea-punteada"></div>

    {/* Detalle Platos */}
    <table style="width: 100%; border-collapse: collapse;">
      <thead>
        <tr style="border-bottom: 2px solid #000; font-size: 11px; font-weight: 900;">
          <th style="text-align: left; padding-bottom: 3px; width: 15%;">CANT</th>
          <th style="text-align: center; padding-bottom: 3px; width: 20%;">UM</th>
          <th style="text-align: right; padding-bottom: 3px; width: 30%;">PRECIO</th>
          <th style="text-align: right; padding-bottom: 3px; width: 35%;">TOTAL</th>
        </tr>
      </thead>
      <tbody>
        ${b}
      </tbody>
    </table>

    <div class="linea-punteada"></div>

    {/* Totales */}
    <div style="font-size: 12px; font-weight: bold; line-height: 1.4;">
      <div style="display: flex; justify-content: space-between;">
        <span>OP. GRAVADA (SUBTOTAL):</span>
        <span style="font-family: 'Courier New', monospace;">${d} ${Number(o?.sub_total??0).toFixed(2)}</span>
      </div>
      <div style="display: flex; justify-content: space-between;">
        <span>IGV (${n.dataempresa?.valor_impuesto??18}%):</span>
        <span style="font-family: 'Courier New', monospace;">${d} ${Number(o?.total_impuestos??0).toFixed(2)}</span>
      </div>
      ${Number(o?.propina??0)>0?`<div style="display: flex; justify-content: space-between;">
               <span>PROPINA VOLUNTARIA:</span>
               <span style="font-family: 'Courier New', monospace;">${d} ${Number(o?.propina??0).toFixed(2)}</span>
             </div>`:``}

      <div class="linea-doble"></div>

      <div style="display: flex; justify-content: space-between; align-items: baseline; font-size: 21px; font-weight: 900; margin: 4px 0;">
        <span>TOTAL:</span>
        <span style="font-family: 'Courier New', monospace;">${d} ${(Number(o?.monto_total??0)+Number(o?.propina??0)).toFixed(2)}</span>
      </div>
    </div>

    <div style="font-size: 10px; font-weight: 900; margin: 4px 0; text-transform: uppercase;">
      SON: ${m(f)}
    </div>

    <div class="linea-punteada"></div>

    {/* Forma de pago */}
    <div style="font-size: 11px; font-weight: 900; margin-bottom: 3px;">
      MEDIO DE PAGO:
    </div>
    <table style="width: 100%; border-collapse: collapse;">
      <tbody>
        ${x}
      </tbody>
    </table>

    <div class="linea-doble"></div>

    {/* QR SUNAT y Barcode */}
    ${y?`<div style="text-align: center; margin: 6px 0;">
             <img src="${y}" style="width: 130px; height: 130px; display: block; margin: 0 auto;" />
           </div>`:`<div style="margin: 6px 0;">${h(String(o?.nro_comprobante||`5423`).slice(-5))}</div>`}

    <div class="center" style="font-size: 10px; font-weight: bold; line-height: 1.3; margin-top: 4px;">
      ${m(n.dataempresa?.pie_pagina_ticket||`¡Gracias por su preferencia! Vuelva pronto`)}<br/>
      Representación impresa de Comprobante Electrónico SUNAT
    </div>

    <div style="text-align: center; font-size: 10px; font-weight: bold; margin-top: 8px; border-top: 1px dashed #666; padding-top: 4px; letter-spacing: 2px;">
      - - - - - ✂ CORTE DE TICKET - - - - -
    </div>
  </div>
</body>
</html>`;return e===`html`?S:(t(S,a),{success:!0})};export{g as TicketVenta,g as default};