const $=s=>document.querySelector(s),esc=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c])),rp=n=>'Rp '+Number(n).toLocaleString('id-ID');
const localToday=()=>{const now=new Date();now.setMinutes(now.getMinutes()-now.getTimezoneOffset());return now.toISOString().slice(0,10)};
async function api(p,m='GET',b){
  const isForm=b instanceof FormData;
  const headers={};
  if(b&&!isForm)headers['Content-Type']='application/json';
  const token=sessionStorage.getItem('teletabisSessionToken');
  if(token)headers.Authorization=`Bearer ${token}`;
  const r=await fetch('/api'+p,{method:m,credentials:'omit',headers:Object.keys(headers).length?headers:undefined,body:b?(isForm?b:JSON.stringify(b)):undefined}),d=await r.json().catch(()=>({}));
  if(!r.ok){const e=new Error(d.error||'Terjadi kesalahan');e.status=r.status;throw e}
  return d
}
const toast=(m,ok=true)=>{const t=$('#toast');t.textContent=m;t.className=ok?'ok':'err';t.hidden=false;setTimeout(()=>t.hidden=true,3500)};
const tbl=(h,r)=>`<div class="tw"><table><tr>${h.map(x=>`<th>${x}</th>`).join('')}</tr>${r.map(x=>`<tr>${x.map(c=>`<td>${c}</td>`).join('')}</tr>`).join('')||'<tr><td colspan="'+h.length+'">Belum ada data</td></tr>'}</table></div>`;
let me=null,services=[],adminServices=[],inventoryItems=[],currentIp='';

function setupPasswordVisibility(){
  document.querySelectorAll('input[type="password"]').forEach(input=>{
    const wrapper=document.createElement('div');
    wrapper.className='password-field';
    input.parentNode.insertBefore(wrapper,input);
    wrapper.append(input);
    const button=document.createElement('button');
    button.type='button';
    button.className='password-toggle';
    button.dataset.act='toggle-password';
    button.setAttribute('aria-label','Lihat password');
    button.setAttribute('aria-pressed','false');
    button.textContent='Lihat';
    wrapper.append(button)
  })
}

async function init(){
  const page=document.body.dataset.page;
  setupPasswordVisibility();
  try{const session=await api('/me');me=session.user;currentIp=session.ip}catch(e){if(e.status===401)sessionStorage.removeItem('teletabisSessionToken');else throw e}
  const staff=me&&me.role!=='customer';
  if(me&&(page==='login'||staff&&page!=='dashboard'&&!(page==='inventory'&&me.role==='admin_operasional'))){location.replace('/dashboard');return}
  if(page==='dashboard'&&!me){location.replace('/login');return}
  if(page==='inventory'&&(!me||me.role!=='admin_operasional')){location.replace(me?'/dashboard':'/login');return}
  if(page==='home'||page==='services'||page==='dashboard'&&me.role==='customer')services=await api('/services');
  renderNav(page);
  if(page==='home')renderHomeServices();
  if(page==='services')renderServices();
  if(page==='login')refreshCaptcha($('#f-login')).catch(e=>toast(e.message,false));
  if(page==='dashboard')initDashboard();
  if(page==='inventory')initInventory();
  setupServiceImages();
  if(me)window.setInterval(async()=>{
    if(document.visibilityState!=='visible')return;
    try{await api('/me')}catch(e){if(e.status===401){sessionStorage.removeItem('teletabisSessionToken');location.replace('/login')}}
  },5000);
}

function renderNav(page){
  const staff=me&&me.role!=='customer';
  $('.brand').href=staff?'/dashboard':'/';
  const links=staff?me.role==='admin_operasional'&&page==='inventory'?'<a href="/dashboard">Kategori admin</a>':'':`<a href="/"${page==='home'?' aria-current="page"':''}>Beranda</a><a href="/layanan"${page==='services'?' aria-current="page"':''}>Layanan</a><a href="/tentang-kami"${page==='about'?' aria-current="page"':''}>Tentang kami</a>`;
  const account=me?`${!staff?'<a href="/dashboard">Dashboard</a>':''}<a href="/login" target="_blank" rel="noopener">Masuk di tab baru</a><span class="nav-user">${esc(me.name)} · <b>${esc(me.role)}</b></span><button class="nav-cta" data-act="out">Keluar</button>`:`<a class="nav-cta" href="/login"${page==='login'?' aria-current="page"':''}>Masuk</a>`;
  $('#nav').innerHTML=links+account;
}

async function refreshCaptcha(form){
  const c=await api('/captcha');
  form.elements.captchaId.value=c.id;
  form.elements.captchaAnswer.value='';
  $('#captcha-question').textContent=c.question
}

const servicePhoto=s=>{
  const image=s.image_path?`<img src="${esc(s.image_path)}" alt="${esc(s.name)}" loading="lazy">`:'';
  return `<div class="service-photo"><span class="photo-placeholder" aria-hidden="true"><img src="/logo.png" alt=""></span>${image}</div>`
};
const servicePrice=s=>s.discount_price==null?`<b>${rp(s.price)}</b>`:`<span class="sale-price"><b>${rp(s.discount_price)}</b><del>${rp(s.price)}</del></span>`;
const serviceCard=s=>`<article class="service-card">${servicePhoto(s)}<div class="service-card-body"><h2>${esc(s.name)}</h2><p>${esc(s.description||'Tanyakan detail perawatan ini kepada tim Teletabis Salon.')}</p><div class="service-meta">${servicePrice(s)}<span>${s.minutes} menit</span></div><button class="service-detail-button" type="button" data-act="service-details" data-id="${s.id}">Lihat detail <span aria-hidden="true">→</span></button></div></article>`;
function setupServiceImages(){
  $('#app').querySelectorAll('.service-photo img,.service-admin-photo img,.salon-photo-frame img,.team-photo-frame img').forEach(img=>{
    const frame=img.parentElement;
    img.addEventListener('load',()=>frame.classList.add('photo-ready'),{once:true});
    img.addEventListener('error',()=>img.remove(),{once:true});
    if(img.complete&&img.naturalWidth)frame.classList.add('photo-ready')
  })
}
function renderHomeServices(){
  $('#home-service-list').innerHTML=services.slice(0,3).map((s,i)=>`<article class="home-service">${servicePhoto(s)}<div class="home-service-body"><span class="service-number">0${i+1}</span><h3>${esc(s.name)}</h3><p>${esc(s.description||'Tanyakan detail perawatan ini kepada tim Teletabis Salon.')}</p><div class="service-meta">${servicePrice(s)}<span>${s.minutes} menit</span></div><button class="service-detail-button" type="button" data-act="service-details" data-id="${s.id}">Lihat detail <span aria-hidden="true">→</span></button></div></article>`).join('');
  setupServiceImages()
}
function renderServices(){
  $('#service-list').innerHTML=services.map(serviceCard).join('');
  setupServiceImages()
}

function initDashboard(){
  document.querySelectorAll('[data-role]').forEach(el=>{el.hidden=el.dataset.role!==me.role});
  const identity=`${me.role==='admin_operasional'?'Admin Operasional':me.role==='admin_keamanan'?'Admin Keamanan':me.role==='kasir'?'Kasir':'Pelanggan'} - ${me.name}`;
  const watermark=$('#dashboard-watermark');
  $('#watermark-identity').textContent=identity;
  $('#watermark-ip').textContent=currentIp||'Tidak tersedia';
  watermark.hidden=false;
  $('#booking-title').textContent=me.role==='customer'?'Booking Saya':'Booking Kasir';
  const isAdmin=me.role==='admin_operasional'||me.role==='admin_keamanan';
  $('#booking-panel').hidden=isAdmin;
  $('#password-warning').hidden=!me.mustChange;
  if(me.role==='customer'){
    $('#booking-services').innerHTML=services.map(s=>
      `<div class="booking-service-entry"><label class="booking-service-option"><input type="checkbox" name="service_ids" value="${s.id}"><span>${esc(s.name)} — ${rp(s.discount_price??s.price)}</span></label>${s.optional_materials.length?`<fieldset class="booking-addons"><legend>Bahan opsional</legend>${s.optional_materials.map(option=>`<label class="booking-addon-option"><input type="checkbox" data-option-service="${s.id}" data-option-id="${option.id}" disabled><span>${esc(option.name)} + ${rp(option.additional_price)}</span></label>`).join('')}</fieldset>`:''}</div>`
    ).join('');
    $('#booking-date').min=localToday()
  }
  if(isAdmin){
    $('#f-pw').hidden=false;
    initAdminCategories()
  }else{
    load().catch(e=>toast(e.message,false));
    if(me.role==='kasir'){
      loadCashierInventory().catch(e=>toast(e.message,false));
      window.setInterval(()=>{
        if(document.visibilityState==='visible')loadCashierInventory().catch(e=>toast(e.message,false))
      },30000);
      document.addEventListener('visibilitychange',()=>{
        if(document.visibilityState==='visible')loadCashierInventory().catch(e=>toast(e.message,false))
      })
    }
  }
}

async function load(){
  const staff=me.role!=='customer',b=await api('/bookings');
  const statuses=[
    {value:'menunggu',label:'Menunggu'},
    {value:'dikonfirmasi',label:'Dikonfirmasi'},
    {value:'selesai',label:'Selesai'},
    {value:'batal',label:'Batal'},
    {value:'ditolak',label:'Ditolak'}
  ];
  const toRows=bookings=>bookings.map(x=>{
    const statusLabel=statuses.find(item=>item.value===x.status)?.label||x.status;
    const serviceName=esc(x.service)+(x.optional_materials.length
      ?`<small class="booking-option-list">Bahan tambahan: ${x.optional_materials.map(item=>esc(item.name)).join(', ')}</small>`
      :'');
    const status=staff
      ?['batal','ditolak'].includes(x.status)
        ?`<span class="booking-status-pill status-${esc(x.status)}" title="Status final">${esc(statusLabel)}</span>`
        :`<select class="booking-status-select status-${esc(x.status)}" data-sel data-id="${x.id}" data-current="${esc(x.status)}"${x.status==='selesai'?' disabled':''}>${statuses.map(item=>`<option value="${item.value}"${item.value===x.status?' selected':''}>${item.label}</option>`).join('')}</select>`
      :esc(x.status);
    const stock=Array.isArray(x.stock_shortages)
      ?x.stock_shortages.length
        ?`<div class="booking-stock-warning" role="alert"><strong>⚠ Stok kurang</strong><ul>${x.stock_shortages.map(item=>`<li>${esc(item.name)}: tersedia ${stockNumber(item.available)} ${esc(item.unit)}, butuh ${stockNumber(item.required)} ${esc(item.unit)}</li>`).join('')}</ul></div>`
        :'<span class="booking-stock-ready">Stok cukup</span>'
      :'—';
    return[
      esc(x.date),esc(x.time),serviceName,rp(x.price),esc(x.customer),status,
      esc(x.rejection_reason||'—'),...(staff?[stock]:[]),
      `<button class="secondary-button" type="button" data-act="booking-history" data-id="${x.id}">Riwayat</button>`
    ]
  });
  if(!staff){
    $('#bk').innerHTML=tbl(['Tanggal','Jam','Layanan','Nominal','Pelanggan','Status','Alasan penolakan','Riwayat'],toRows(b));
    return
  }
  $('#booking-error').hidden=true;
  const headers=['Tanggal','Jam','Layanan','Nominal','Pelanggan','Status','Alasan penolakan','Kondisi stok','Riwayat'];
  $('#bk').innerHTML=statuses.map(({value,label})=>{
    const bookings=b.filter(item=>item.status===value).sort((a,c)=>{
      const direction=value==='selesai'||value==='batal'||value==='ditolak'?-1:1;
      return direction*(a.date+' '+a.time).localeCompare(c.date+' '+c.time)
    });
    return`<section class="booking-status-group status-group-${value}">
      <h3><span class="booking-status-pill status-${value}">${label}</span><span class="booking-status-count">${bookings.length}</span></h3>
      ${tbl(headers,toRows(bookings))}
    </section>`
  }).join('')
}

async function loadAdminSecurity(){
  const[st,us,au,bk]=await Promise.all([api('/admin/stats'),api('/admin/users'),api('/admin/audit'),api('/admin/backups')]);
  $('#st').innerHTML=Object.entries(st).map(([k,v])=>`<div class="svc"><b>${v}</b><span>${esc(k)}</span></div>`).join('');
  $('#us').innerHTML=tbl(['Nama','Email','Role','HP (dekripsi)','Tersimpan di DB'],us.map(u=>[esc(u.name),esc(u.email),esc(u.role),esc(u.phone),`<code>${esc(u.phone_cipher)}</code>`]));
  $('#au').innerHTML=tbl(['Waktu','User','Aksi','Detail','IP'],au.map(x=>[esc(x.ts.slice(0,19).replace('T',' ')),esc(x.user_id??'-'),esc(x.action),esc(x.detail),esc(x.ip)]));
  $('#bkp').innerHTML=bk.map(f=>`<li>${esc(f.file)}<br><code>SHA-256: ${esc(f.sha256)}</code><br><button class="secondary-button" type="button" data-act="restore-backup" data-file="${esc(f.file)}"${!/^[a-f0-9]{64}$/i.test(f.sha256)?' disabled':''}>Pulihkan backup ini</button></li>`).join('')||'<li>Belum ada backup</li>';
}
async function loadAdminServices(){
  const inventoryPromise=api('/admin/inventory').catch(error=>({error}));
  const[serviceList,inventoryResult]=await Promise.all([api('/admin/services'),inventoryPromise]);
  if(inventoryResult.error){
    inventoryItems=[];
    toast('Daftar layanan dimuat, tetapi barang layanan tidak tersedia: '+inventoryResult.error.message,false)
  }else inventoryItems=inventoryResult;
  adminServices=serviceList;
  $('#admin-services').innerHTML=tbl(['Foto','Layanan','Harga','Aksi'],serviceList.map(s=>[
    `<div class="service-admin-photo"><span class="service-no-image">${s.image_path?'Foto tidak ditemukan':'Belum ada foto'}</span>${s.image_path?`<img class="service-admin-thumb" src="${esc(s.image_path)}" alt="Foto ${esc(s.name)}" loading="lazy">`:''}</div>`,
    `${esc(s.name)}<br><small>${esc(s.description||'')}</small>`,servicePrice(s),`<div class="service-actions"><button class="secondary-button" type="button" data-act="edit-service-materials" data-id="${s.id}">Atur barang (${s.materials.length})</button><button class="secondary-button" type="button" data-act="service-image-picker" data-id="${s.id}">Ganti foto</button><input class="service-row-upload" type="file" accept="image/jpeg,image/png,image/webp" data-service-upload="${s.id}" aria-label="Pilih foto ${esc(s.name)}"><button class="secondary-button" type="button" data-act="edit-service" data-id="${s.id}">Edit</button><button class="danger-button" type="button" data-act="delete-service" data-id="${s.id}" data-name="${esc(s.name)}">Hapus</button></div>`
  ]));
  setupServiceImages()
}
function initAdminCategories(){
  const show=()=>{
    const category=location.hash.slice(1);
    const securityRole=me.role==='admin_keamanan',operationsRole=me.role==='admin_operasional';
    const security=securityRole&&category==='security',servicesPage=operationsRole&&category==='services';
    $('#admin-categories').hidden=security||servicesPage;
    $('#admin-security').hidden=!security;
    $('#admin-services-page').hidden=!servicesPage;
    $('#f-pw').hidden=false;
    $('#password-warning').hidden=!me.mustChange;
    if(security)loadAdminSecurity().catch(e=>toast(e.message,false));
    if(servicesPage)loadAdminServices().catch(e=>toast(e.message,false))
  };
  window.addEventListener('hashchange',show);
  show()
}
const stockNumber=value=>Number(value).toLocaleString('id-ID',{maximumFractionDigits:2});
async function loadInventory(){
  inventoryItems=await api('/admin/inventory');
  const options=inventoryItems.map(item=>`<option value="${item.id}">${esc(item.nama_barang)} (${stockNumber(item.stok)} ${esc(item.satuan)})</option>`).join('');
  $('#stock-item').innerHTML=options;
  $('#log-item').innerHTML='<option value="">Semua barang</option>'+inventoryItems.map(item=>`<option value="${item.id}">${esc(item.nama_barang)}</option>`).join('');
  $('#inventory-initial-list').innerHTML=tbl(['Barang','Stok saat ini','Stok awal yang ditambahkan'],inventoryItems.map(item=>[
    esc(item.nama_barang),`${stockNumber(item.stok)} ${esc(item.satuan)}`,
    `<input aria-label="Stok awal ${esc(item.nama_barang)}" data-initial-stock="${item.id}" type="number" min="0" max="99999999.99" step="0.01" value="0">`
  ]));
  renderInventoryItems();
  await loadInventoryLogs($('#log-item').value)
}
function renderInventoryItems(){
  const query=$('#inventory-search').value.trim().toLocaleLowerCase('id-ID');
  const category=$('#inventory-category').value;
  const filtered=inventoryItems.filter(item=>(!category||item.kategori===category)&&item.nama_barang.toLocaleLowerCase('id-ID').includes(query));
  $('#inventory-list').innerHTML=tbl(['Nama','Kategori','Jenis','Satuan','Stok','Stok minimum','Aksi'],filtered.map(item=>{
    const badges=(item.stok===0?'<span class="inventory-empty">Habis</span>':'')+
      (item.stok<=item.stok_minimum?'<span class="inventory-low">Stok menipis</span>':'');
    return[
      esc(item.nama_barang),esc(item.kategori),item.jenis==='alat'?'Alat':'Habis pakai',esc(item.satuan),
      `${stockNumber(item.stok)} ${esc(item.satuan)}<br>${badges}`,
      `${stockNumber(item.stok_minimum)} ${esc(item.satuan)}`,
      `<div class="service-actions"><button class="secondary-button" type="button" data-act="edit-inventory" data-id="${item.id}">Edit</button><button class="secondary-button" type="button" data-act="inventory-logs" data-id="${item.id}">Riwayat</button><button class="danger-button" type="button" data-act="delete-inventory" data-id="${item.id}" data-name="${esc(item.nama_barang)}">Hapus</button></div>`
    ]
  }))
}
async function loadCashierInventory(){
  const items=await api('/inventory');
  inventoryItems=items;
  renderCashierInventory()
}
function renderCashierInventory(){
  const query=$('#cashier-inventory-search').value.trim().toLocaleLowerCase('id-ID');
  const category=$('#cashier-inventory-category').value;
  const filtered=inventoryItems.filter(item=>
    (!category||item.kategori===category)&&item.nama_barang.toLocaleLowerCase('id-ID').includes(query)
  );
  $('#cashier-inventory-list').innerHTML=tbl(['Nama','Kategori','Jenis','Satuan','Stok','Stok minimum','Kondisi'],filtered.map(item=>{
    const badges=(item.stok===0?'<span class="inventory-empty">Habis</span>':'')+
      (item.stok>0&&item.stok<=item.stok_minimum?'<span class="inventory-low">Stok menipis</span>':'')+
      (item.stok>item.stok_minimum?'<span class="inventory-good">Aman</span>':'');
    return[
      esc(item.nama_barang),esc(item.kategori),item.jenis==='alat'?'Alat':'Habis pakai',esc(item.satuan),
      `${stockNumber(item.stok)} ${esc(item.satuan)}`,`${stockNumber(item.stok_minimum)} ${esc(item.satuan)}`,badges
    ]
  }))
}
async function loadInventoryLogs(inventoryId=''){
  const query=inventoryId?'?inventory_id='+encodeURIComponent(inventoryId):'';
  const logs=await api('/admin/inventory/logs'+query);
  $('#inventory-logs').innerHTML=tbl(['Waktu','Barang','Jenis','Jumlah','Stok sebelum → sesudah','Keterangan','Booking','Dicatat oleh'],logs.map(item=>[
    esc(String(item.created_at).slice(0,19).replace('T',' ')),esc(item.nama_barang),esc(item.tipe),
    item.tipe==='dibuat'?'—':`${Number(item.jumlah)>0?'+':''}${stockNumber(item.jumlah)}`,
    `${stockNumber(item.stok_sebelum)} → ${stockNumber(item.stok_sesudah)}`,esc(item.keterangan),
    item.booking_id?'#'+esc(item.booking_id):'—',esc(item.pembuat||'—')
  ]))
}
function initInventory(){
  loadInventory().catch(e=>toast(e.message,false))
}

const fd=f=>Object.fromEntries(new FormData(f));
const resetServiceForm=()=>{
  const form=$('#f-service'),preview=$('#service-image-preview');
  form.reset();form.elements.id.value='';
  $('#service-form-title').textContent='Tambah layanan';
  $('#service-submit').textContent='Tambah layanan';
  form.querySelector('[data-act="cancel-service-edit"]').hidden=true;
  preview.hidden=true;
  $('#service-image-preview-img').removeAttribute('src');
  $('#service-image-preview-name').textContent=''
};
const resetInventoryForm=()=>{
  const form=$('#f-inventory');
  form.reset();
  form.elements.id.value='';
  $('#inventory-form-title').textContent='Tambah Barang';
  $('#inventory-submit').textContent='Tambah Barang';
  form.querySelector('[data-act="cancel-inventory-edit"]').hidden=true
};
document.addEventListener('submit',async e=>{
  const f=e.target,id=f.getAttribute('id'),d=fd(f);
  if(!['f-login','f-reg','f-book','f-pw','f-delete-service','f-delete-inventory','f-service','f-inventory','f-stock','f-initial-stock','f-service-materials'].includes(id))return;
  e.preventDefault();
  try{
    if(id==='f-login'){
      const session=await api('/login','POST',d);
      if(/^[a-f0-9]{64}$/.test(session.token||''))sessionStorage.setItem('teletabisSessionToken',session.token);
      else throw new Error('Server masih memakai versi login lama. Restart server dengan Ctrl+C, lalu jalankan npm start lagi.');
      location.assign('/dashboard')
    }
    else if(id==='f-reg'){await api('/register','POST',d);toast('Pendaftaran berhasil, silakan masuk');f.reset()}
    else if(id==='f-book'){
      d.service_ids=[...f.querySelectorAll('input[name="service_ids"]:checked')].map(input=>input.value);
      if(!d.service_ids.length)throw new Error('Pilih setidaknya satu layanan');
      d.optional_materials=d.service_ids.map(serviceId=>({
        service_id:serviceId,
        inventory_ids:[...f.querySelectorAll(`[data-option-service="${CSS.escape(serviceId)}"]:checked`)].map(input=>input.dataset.optionId)
      })).filter(selection=>selection.inventory_ids.length);
      await api('/bookings','POST',d);
      toast('Booking berhasil dibuat');
      f.reset();
      f.querySelectorAll('[data-option-service]').forEach(input=>{input.disabled=true;input.checked=false});
      await load()
    }
    else if(id==='f-pw'){await api('/password','POST',d);toast('Password berhasil diganti');f.reset();me.mustChange=false;$('#password-warning').hidden=true}
    else if(id==='f-delete-service'){await api('/admin/services/'+encodeURIComponent(d.serviceId),'DELETE',{password:d.password});$('#delete-service-dialog').close();f.reset();toast('Layanan dihapus dari katalog');await loadAdminServices()}
    else if(id==='f-delete-inventory'){
      await api('/admin/inventory/'+encodeURIComponent(d.inventoryId),'DELETE');
      $('#delete-inventory-dialog').close();
      f.reset();
      toast('Barang dihapus dari daftar');
      await loadInventory()
    }
    else if(id==='f-service'){
      const serviceId=d.id,body=new FormData(f);
      body.delete('id');
      await api('/admin/services'+(serviceId?'/'+encodeURIComponent(serviceId):''),serviceId?'PUT':'POST',body);
      resetServiceForm();
      toast(serviceId?'Layanan berhasil diperbarui':'Layanan berhasil ditambahkan');
      await loadAdminServices()
    }
    else if(id==='f-inventory'){
      const itemId=d.id;
      delete d.id;
      await api('/admin/inventory'+(itemId?'/'+encodeURIComponent(itemId):''),itemId?'PUT':'POST',d);
      resetInventoryForm();
      toast(itemId?'Barang berhasil diperbarui':'Barang berhasil ditambahkan');
      await loadInventory()
    }
    else if(id==='f-stock'){
      const itemId=d.item_id,type=d.type,body={type,note:d.note};
      if(type==='koreksi')body.stok_aktual=d.jumlah;
      else body.jumlah=d.jumlah;
      await api('/admin/inventory/'+encodeURIComponent(itemId)+'/stock','PATCH',body);
      f.reset();
      toast('Mutasi stok berhasil disimpan');
      await loadInventory()
    }
    else if(id==='f-initial-stock'){
      const items=[...f.querySelectorAll('[data-initial-stock]')].map(input=>({
        inventory_id:input.dataset.initialStock,stok:input.value
      })).filter(item=>Number(item.stok)>0);
      if(!items.length)throw new Error('Isi jumlah stok untuk setidaknya satu barang');
      await api('/admin/inventory/initial-stock','POST',{items});
      toast('Stok awal berhasil disimpan');
      await loadInventory()
    }
    else if(id==='f-service-materials'){
      const serviceId=d.serviceId;
      const materials=[...f.querySelectorAll('[data-material-check]:checked')].map(input=>{
        const quantity=f.querySelector(`[data-material-quantity="${CSS.escape(input.dataset.materialCheck)}"]`);
        const type=f.querySelector(`[data-material-type="${CSS.escape(input.dataset.materialCheck)}"]`);
        const price=f.querySelector(`[data-material-price="${CSS.escape(input.dataset.materialCheck)}"]`);
        return{
          inventory_id:input.dataset.materialCheck,jumlah_pakai:quantity.value,
          optional:type.value==='optional',additional_price:price.value
        }
      });
      await api('/admin/services/'+encodeURIComponent(serviceId)+'/materials','PUT',{materials});
      $('#service-materials-dialog').close();
      toast('Barang dan jumlah pakai layanan berhasil disimpan');
      await loadAdminServices()
    }
  }catch(x){
    if(id==='f-login')try{await refreshCaptcha(f)}catch(c){toast(c.message,false)}
    if(id==='f-delete-service')f.elements.password.value='';
    toast(x.message,false)
  }
});

document.addEventListener('click',async e=>{
  const button=e.target.closest('[data-act]'),a=button&&button.dataset.act;
  if(!a)return;
  try{
    if(a==='captcha'){await refreshCaptcha($('#f-login'));return}
    if(a==='toggle-password'){
      const input=button.parentElement.querySelector('input');
      const visible=input.type==='password';
      input.type=visible?'text':'password';
      button.textContent=visible?'Sembunyikan':'Lihat';
      button.setAttribute('aria-label',visible?'Sembunyikan password':'Lihat password');
      button.setAttribute('aria-pressed',String(visible));
      return
    }
    if(a==='out'){await api('/logout','POST');sessionStorage.removeItem('teletabisSessionToken');location.assign('/');return}
    if(a==='verify'){const r=await api('/admin/verify');toast(r.ok?'Log audit utuh: tidak ada manipulasi ✔':'Log dimanipulasi! Entri #'+r.badId,r.ok)}
    if(a==='booking-history'){
      const entries=await api('/bookings/'+encodeURIComponent(button.dataset.id)+'/history');
      $('#booking-history-title').textContent='Riwayat booking #'+button.dataset.id;
      $('#booking-history-list').innerHTML=entries.length
        ?`<ol class="booking-timeline">${entries.map(item=>`<li class="booking-timeline-item">
          <span class="booking-timeline-dot${item.status?' status-'+esc(item.status):''}" aria-hidden="true"></span>
          <div class="booking-timeline-content"><div class="booking-timeline-heading">
            <strong>${esc(item.title)}</strong>${item.status_label?`<span class="booking-status-pill status-${esc(item.status)}">${esc(item.status_label)}</span>`:''}
            <time>${esc(item.ts)}</time></div><p>${esc(item.note)}</p><small>Dicatat oleh ${esc(item.actor||'—')}</small>
          </div></li>`).join('')}</ol>`
        :'<p>Belum ada riwayat perubahan untuk booking ini.</p>';
      $('#booking-history-dialog').showModal()
    }
    if(a==='close-booking-history')$('#booking-history-dialog').close();
    if(a==='backup'){await api('/admin/backup','POST');toast('Backup dibuat');await loadAdminSecurity()}
    if(a==='restore-backup'){
      const file=button.dataset.file;
      if(!window.confirm(`Pulihkan ${file}? Data saat ini akan diganti. Sistem membuat backup kondisi sekarang terlebih dahulu dan mengakhiri semua sesi.`))return;
      const result=await api('/admin/restore','POST',{file});
      sessionStorage.removeItem('teletabisSessionToken');
      toast(`Backup dipulihkan. Cadangan sebelum restore: ${result.safety_backup}`);
      window.setTimeout(()=>location.replace('/login'),1200)
    }
    if(a==='edit-inventory'){
      const item=inventoryItems.find(entry=>String(entry.id)===button.dataset.id);
      if(!item)throw new Error('Barang tidak ditemukan; muat ulang halaman');
      const form=$('#f-inventory');
      form.reset();
      form.elements.id.value=item.id;
      form.elements.nama_barang.value=item.nama_barang;
      form.elements.kategori.value=item.kategori;
      form.elements.jenis.value=item.jenis;
      form.elements.satuan.value=item.satuan;
      form.elements.stok_minimum.value=item.stok_minimum;
      $('#inventory-form-title').textContent='Edit Barang';
      $('#inventory-submit').textContent='Simpan Perubahan';
      form.querySelector('[data-act="cancel-inventory-edit"]').hidden=false;
      form.scrollIntoView({behavior:'smooth',block:'center'});
      form.elements.nama_barang.focus()
    }
    if(a==='cancel-inventory-edit')resetInventoryForm();
    if(a==='delete-inventory'){
      const form=$('#f-delete-inventory');
      form.reset();
      form.elements.inventoryId.value=button.dataset.id;
      $('#delete-inventory-name').textContent=button.dataset.name;
      $('#delete-inventory-dialog').showModal()
    }
    if(a==='cancel-delete-inventory')$('#delete-inventory-dialog').close();
    if(a==='inventory-logs'){
      $('#log-item').value=button.dataset.id;
      await loadInventoryLogs(button.dataset.id);
      $('#inventory-logs').scrollIntoView({behavior:'smooth',block:'center'})
    }
    if(a==='delete-service'){
      const form=$('#f-delete-service');
      form.reset();
      form.elements.serviceId.value=button.dataset.id;
      $('#delete-service-name').textContent=button.dataset.name;
      $('#delete-service-dialog').showModal();
      form.elements.password.focus()
    }
    if(a==='service-image-picker'){
      const input=button.parentElement.querySelector(`[data-service-upload="${CSS.escape(button.dataset.id)}"]`);
      if(!input)throw new Error('Kolom unggah foto tidak ditemukan');
      input.click()
    }
    if(a==='close-delete')$('#delete-service-dialog').close();
    if(a==='close-materials')$('#service-materials-dialog').close();
    if(a==='edit-service-materials'){
      const service=adminServices.find(item=>String(item.id)===button.dataset.id);
      if(!service)throw new Error('Data layanan tidak ditemukan; muat ulang halaman');
      const form=$('#f-service-materials'),used=new Map(service.materials.map(item=>[String(item.inventory_id),item]));
      form.elements.serviceId.value=service.id;
      $('#service-materials-name').textContent=service.name;
      $('#service-material-choices').innerHTML=inventoryItems.map(item=>{
        const material=used.get(String(item.id));
        const optional=material&&material.optional;
        return `<div class="service-material-option"><input type="checkbox" data-material-check="${item.id}" aria-label="Pilih ${esc(item.nama_barang)}"${material?' checked':''}><span>${esc(item.nama_barang)} · ${esc(item.satuan)}${item.jenis==='alat'?' · alat':''}</span><select data-material-type="${item.id}" aria-label="Jenis pemakaian ${esc(item.nama_barang)}"${material?'':' disabled'}><option value="required"${!optional?' selected':''}>Wajib</option><option value="optional"${optional?' selected':''}${item.jenis==='alat'?' disabled':''}>Opsional</option></select><input aria-label="Jumlah pakai ${esc(item.nama_barang)}" data-material-quantity="${item.id}" type="number" min="0.01" max="99999999.99" step="0.01" value="${material?material.jumlah_pakai:1}"${material?'':' disabled'}><input aria-label="Biaya tambahan ${esc(item.nama_barang)}" data-material-price="${item.id}" type="number" min="1" max="4294967295" step="1" placeholder="Biaya Rp"${optional?'':' disabled'} value="${optional?material.additional_price:''}"></div>`
      }).join('');
      $('#service-materials-dialog').showModal()
    }
    if(a==='service-details'){
      const service=services.find(item=>String(item.id)===button.dataset.id);
      if(!service)throw new Error('Detail layanan tidak tersedia; muat ulang halaman');
      const dialog=$('#service-details-dialog');
      $('#service-details-title').textContent=service.name;
      $('#service-details-description').textContent=service.description||'Tanyakan detail perawatan ini kepada tim Teletabis Salon.';
      $('#service-details-meta').innerHTML=`${servicePrice(service)}<span>${service.minutes} menit</span>`;
      $('#service-details-photo').innerHTML=service.image_path
        ?`<img src="${esc(service.image_path)}" alt="${esc(service.name)}">`
        :'<img src="/logo.png" alt="Logo Teletabis Salon">';
      dialog.showModal();
      return
    }
    if(a==='close-service-details')$('#service-details-dialog').close();
    if(a==='edit-service'){
      const service=adminServices.find(item=>String(item.id)===button.dataset.id);
      if(!service)throw new Error('Data layanan tidak ditemukan; muat ulang halaman');
      const form=$('#f-service');
      form.reset();
      form.elements.id.value=service.id;
      form.elements.name.value=service.name;
      form.elements.description.value=service.description||'';
      form.elements.price.value=service.price;
      form.elements.discount_price.value=service.discount_price??'';
      form.elements.minutes.value=service.minutes;
      const preview=$('#service-image-preview');
      if(service.image_path){
        $('#service-image-preview-img').src=service.image_path;
        $('#service-image-preview-name').textContent='Foto tersimpan · pilih file baru untuk menggantinya';
        preview.hidden=false
      }else{
        preview.hidden=true;
        $('#service-image-preview-img').removeAttribute('src');
        $('#service-image-preview-name').textContent='Belum ada foto tersimpan'
      }
      $('#service-form-title').textContent='Edit layanan';
      $('#service-submit').textContent='Simpan perubahan';
      form.querySelector('[data-act="cancel-service-edit"]').hidden=false;
      form.scrollIntoView({behavior:'smooth',block:'center'});
      form.elements.name.focus()
    }
    if(a==='cancel-service-edit'){
      resetServiceForm()
    }
    if(a==='panic'){
      if(!window.confirm('Akhiri semua sesi Admin Operasional dan kasir? Admin Keamanan dan customer tidak akan terpengaruh.'))return;
      const result=await api('/admin/lock-sessions','POST',{});
      toast(`${result.revoked} sesi Admin Operasional dan kasir berhasil dikunci`)
    }
  }catch(x){toast(x.message,false)}
});

document.addEventListener('change',async e=>{
  if(e.target.matches('input[name="service_ids"]')){
    const options=[...document.querySelectorAll(`[data-option-service="${CSS.escape(e.target.value)}"]`)];
    for(const option of options){
      option.disabled=!e.target.checked;
      if(!e.target.checked)option.checked=false
    }
    return
  }
  if(e.target.matches('#f-inventory select[name="jenis"]')&&!$('#f-inventory').elements.id.value){
    $('#f-inventory').elements.stok_minimum.value=e.target.value==='alat'?'1':'5';
    return
  }
  if(e.target.matches('#stock-type')){
    $('#stock-quantity-label').textContent=e.target.value==='koreksi'?'Stok aktual':'Jumlah';
    $('#stock-quantity').min=e.target.value==='koreksi'?'0':'0.01';
    return
  }
  if(e.target.matches('#inventory-search,#inventory-category')){renderInventoryItems();return}
  if(e.target.matches('#cashier-inventory-category')){renderCashierInventory();return}
  if(e.target.matches('#log-item')){loadInventoryLogs(e.target.value).catch(error=>toast(error.message,false));return}
  if(e.target.matches('[data-material-check]')){
    const id=CSS.escape(e.target.dataset.materialCheck);
    const quantity=$(`#service-materials-dialog [data-material-quantity="${id}"]`);
    const type=$(`#service-materials-dialog [data-material-type="${id}"]`);
    const price=$(`#service-materials-dialog [data-material-price="${id}"]`);
    quantity.disabled=!e.target.checked;
    type.disabled=!e.target.checked;
    price.disabled=!e.target.checked||type.value!=='optional';
    return
  }
  if(e.target.matches('[data-material-type]')){
    const id=CSS.escape(e.target.dataset.materialType);
    const selected=$(`#service-materials-dialog [data-material-check="${id}"]`).checked;
    $(`#service-materials-dialog [data-material-price="${id}"]`).disabled=!selected||e.target.value!=='optional';
    return
  }
  if(e.target.matches('[data-service-upload]')){
    const input=e.target,file=input.files[0],serviceId=input.dataset.serviceUpload;
    if(!file)return;
    const form=new FormData();
    form.set('image',file);
    input.disabled=true;
    try{
      await api('/admin/services/'+encodeURIComponent(serviceId)+'/image','PUT',form);
      toast('Foto layanan berhasil diunggah dan ditampilkan di website');
      await loadAdminServices()
    }catch(error){toast(error.message,false)}
    finally{input.value='';input.disabled=false}
    return
  }
  if(e.target.matches('#f-service input[name="image"]')){
    const input=e.target,file=input.files[0],preview=$('#service-image-preview');
    if(!file){
      if(!$('#f-service').elements.id.value)preview.hidden=true;
      return
    }
    const objectUrl=URL.createObjectURL(file);
    const image=$('#service-image-preview-img');
    image.onload=()=>URL.revokeObjectURL(objectUrl);
    image.onerror=()=>{URL.revokeObjectURL(objectUrl);toast('Foto tidak dapat dibuka; pilih JPG, PNG, atau WebP yang valid',false)};
    image.src=objectUrl;
    $('#service-image-preview-name').textContent=file.name;
    preview.hidden=false;
    return
  }
  if(!e.target.matches('[data-sel]'))return;
  const select=e.target,bookingError=$('#booking-error');
  try{
    let rejectionReason='';
    if(select.value==='ditolak'){
      const entered=window.prompt('Masukkan alasan penolakan booking (wajib):');
      if(entered===null){select.value=select.dataset.current;return}
      rejectionReason=entered.trim();
      if(!rejectionReason||rejectionReason.length>500)throw new Error('Alasan penolakan wajib diisi (maksimal 500 karakter)')
    }
    await api('/bookings/'+select.dataset.id,'PATCH',{status:select.value,rejection_reason:rejectionReason});
    bookingError.hidden=true;
    toast('Status diperbarui');
    await load()
  }catch(x){
    select.value=select.dataset.current;
    bookingError.textContent=x.message;
    bookingError.hidden=false;
    toast(x.message,false)
  }
});

document.addEventListener('input',e=>{
  if(e.target.matches('#inventory-search'))renderInventoryItems()
  if(e.target.matches('#cashier-inventory-search'))renderCashierInventory()
});

init().catch(e=>toast(e.message,false));
