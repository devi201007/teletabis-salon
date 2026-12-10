require('dotenv').config();
const express=require('express');
const mysql=require('mysql2/promise');
const bcrypt=require('bcryptjs');
const crypto=require('crypto');
const fs=require('fs');
const path=require('path');
const helmet=require('helmet');
const rateLimit=require('express-rate-limit');
const multer=require('multer');

const app=express();
const sha=value=>crypto.createHash('sha256').update(value).digest('hex');
const pool=mysql.createPool({
  host:process.env.DB_HOST||'127.0.0.1',
  port:Number(process.env.DB_PORT||3306),
  user:process.env.DB_USER||'root',
  password:process.env.DB_PASSWORD||'',
  database:process.env.DB_NAME||'teletabis_salon',
  waitForConnections:true,
  connectionLimit:10,
  queueLimit:0,
  timezone:'Z',
  dateStrings:true
});

const keyFile=path.join(__dirname,'.datakey');
if(!fs.existsSync(keyFile))fs.writeFileSync(keyFile,crypto.randomBytes(32).toString('hex'),{flag:'wx'});
const key=Buffer.from(fs.readFileSync(keyFile,'utf8').trim(),'hex');
if(key.length!==32)throw new Error('.datakey must contain a 32-byte hexadecimal key');
const encrypt=value=>{
  const iv=crypto.randomBytes(12),cipher=crypto.createCipheriv('aes-256-gcm',key,iv);
  const data=Buffer.concat([cipher.update(value,'utf8'),cipher.final()]);
  return[iv,cipher.getAuthTag(),data].map(part=>part.toString('base64')).join('.');
};
const decrypt=value=>{
  if(!value)return'';
  try{
    const[iv,tag,data]=value.split('.').map(part=>Buffer.from(part,'base64'));
    const cipher=crypto.createDecipheriv('aes-256-gcm',key,iv);
    cipher.setAuthTag(tag);
    return Buffer.concat([cipher.update(data),cipher.final()]).toString('utf8')
  }catch{return'[gagal dekripsi]'}
};

const servicesSeed=[
  ['Potong Rambut Wanita',75000,45],['Potong Rambut Pria',50000,30],['Hair Wash',35000,30],
  ['Creambath',120000,60],['Hair Spa',150000,60],['Hair Mask',130000,45],
  ['Hair Coloring Basic',350000,120],['Hair Coloring Premium',550000,180],['Highlight Rambut',450000,180],
  ['Bleaching',600000,180],['Smoothing',450000,150],['Rebonding',500000,180],
  ['Keratin Treatment',700000,180],['Hair Extension',800000,180],['Hair Styling',100000,60],
  ['Blow Dry',80000,45],['Manicure',100000,45],['Pedicure',100000,45],
  ['Manicure Pedicure Paket',180000,75],['Nail Art Basic',150000,60],['Nail Art Premium',300000,90],
  ['Eyebrow Shaping',75000,30],['Eyelash Extension',250000,120],['Facial Basic',150000,60],
  ['Facial Acne',250000,75],['Facial Brightening',300000,75],['Totok Wajah',175000,45],
  ['Body Scrub',250000,60],['Body Spa',350000,90],['Makeup Party',500000,120]
];
const serviceDescriptions={
  'Potong Rambut Wanita':'Potongan rambut yang disesuaikan dengan bentuk wajah, tekstur rambut, dan gaya yang kamu inginkan.',
  'Potong Rambut Pria':'Potong dan rapikan rambut dengan gaya pilihanmu, dilengkapi finishing agar tampak bersih dan rapi.',
  'Hair Wash':'Keramas dan bilas rambut dengan pijatan lembut untuk membantu membersihkan kulit kepala dan menyegarkan rambut.',
  'Creambath':'Perawatan rambut dengan krim bernutrisi dan pijatan kulit kepala untuk membantu rambut terasa lebih lembut dan rileks.',
  'Hair Spa':'Perawatan intensif dengan masker rambut dan pijatan untuk membantu menjaga kelembapan serta kilau rambut.',
  'Hair Mask':'Masker rambut bernutrisi untuk membantu merawat rambut kering atau kusam agar terasa lebih halus.',
  'Hair Coloring Basic':'Pewarnaan rambut satu warna dengan pilihan warna yang dikonsultasikan terlebih dahulu bersama stylist.',
  'Hair Coloring Premium':'Pewarnaan rambut premium dengan konsultasi warna dan aplikasi lebih detail untuk hasil yang lebih personal.',
  'Highlight Rambut':'Teknik pewarnaan pada beberapa bagian rambut untuk memberi dimensi dan aksen warna.',
  'Bleaching':'Proses mencerahkan warna rambut sebagai persiapan warna tertentu, dengan konsultasi kondisi rambut sebelumnya.',
  'Smoothing':'Perawatan pelurusan untuk membantu rambut tampak lebih halus dan mudah diatur.',
  'Rebonding':'Perawatan pelurusan rambut untuk hasil yang tampak lebih lurus, rapi, dan tahan lama.',
  'Keratin Treatment':'Perawatan keratin untuk membantu menghaluskan tampilan rambut dan mengurangi kesan kusut.',
  'Hair Extension':'Penambahan rambut untuk memberi panjang atau volume sesuai gaya dan warna yang dikonsultasikan.',
  'Hair Styling':'Penataan rambut untuk acara atau aktivitas khusus sesuai inspirasi gaya pilihanmu.',
  'Blow Dry':'Pengeringan sekaligus penataan dengan blow dryer untuk hasil rambut yang lebih bervolume dan rapi.',
  'Manicure':'Perawatan kuku tangan meliputi merapikan bentuk kuku, membersihkan kutikula, dan merawat tangan.',
  'Pedicure':'Perawatan kuku kaki meliputi merapikan kuku, membersihkan area kuku, dan perawatan kaki yang menenangkan.',
  'Manicure Pedicure Paket':'Paket perawatan lengkap untuk kuku tangan dan kaki agar tampak rapi dan terawat.',
  'Nail Art Basic':'Hiasan kuku dengan desain sederhana dan pilihan warna yang dapat disesuaikan.',
  'Nail Art Premium':'Desain nail art lebih detail dengan pilihan dekorasi dan sentuhan artistik sesuai inspirasimu.',
  'Eyebrow Shaping':'Merapikan bentuk alis agar terlihat seimbang dan sesuai dengan karakter wajah.',
  'Eyelash Extension':'Aplikasi extension bulu mata untuk memberi tampilan lebih lentik dan bervolume.',
  'Facial Basic':'Perawatan wajah dasar meliputi pembersihan dan perawatan kulit agar terasa lebih segar.',
  'Facial Acne':'Perawatan wajah yang difokuskan untuk kulit berjerawat dengan tahapan yang disesuaikan kondisi kulit.',
  'Facial Brightening':'Perawatan wajah untuk membantu kulit tampak lebih cerah dan terasa lebih segar.',
  'Totok Wajah':'Pijatan lembut pada titik-titik wajah untuk membantu memberi sensasi rileks dan menyegarkan.',
  'Body Scrub':'Eksfoliasi tubuh dengan scrub untuk membantu mengangkat sel kulit mati dan membuat kulit terasa lebih halus.',
  'Body Spa':'Rangkaian perawatan tubuh yang menenangkan untuk membantu tubuh terasa rileks dan kulit terawat.',
  'Makeup Party':'Riasan untuk pesta atau acara spesial, disesuaikan dengan tema acara dan gaya yang kamu inginkan.'
};

const asyncRoute=handler=>(req,res,next)=>Promise.resolve(handler(req,res,next)).catch(next);
const execute=async(sql,params=[])=>{
  const[result]=await pool.execute(sql,params);
  return result
};
const rows=async(sql,params=[])=>{
  const[result]=await pool.execute(sql,params);
  return result
};
const row=async(sql,params=[])=>{
  const[result]=await pool.execute(sql,params);
  return result[0]||null
};
const transaction=async handler=>{
  const connection=await pool.getConnection();
  try{
    await connection.beginTransaction();
    const result=await handler(connection);
    await connection.commit();
    return result
  }catch(error){
    await connection.rollback();
    throw error
  }finally{connection.release()}
};

const audit=async(userId,action,detail,ip)=>{
  const connection=await pool.getConnection();
  let locked=false;
  try{
    const[lockRows]=await connection.query('SELECT GET_LOCK(?, 5) AS acquired',['teletabis_audit_chain']);
    if(lockRows[0].acquired!==1)throw new Error('Could not acquire audit-log lock');
    locked=true;
    await connection.beginTransaction();
    const[previousRows]=await connection.execute('SELECT hash FROM audit_log ORDER BY id DESC LIMIT 1 FOR UPDATE');
    const previous=previousRows[0]?.hash||'GENESIS';
    const timestamp=new Date().toISOString().slice(0,23).replace('T',' ');
    const safeDetail=String(detail||'').slice(0,200);
    const hash=sha(previous+timestamp+String(userId||'')+action+safeDetail);
    await connection.execute(
      'INSERT INTO audit_log(ts,user_id,action,detail,ip,prev_hash,hash) VALUES(?,?,?,?,?,?,?)',
      [timestamp,userId||null,action,safeDetail,ip||'',previous,hash]
    );
    await connection.commit()
  }catch(error){
    await connection.rollback();
    throw error
  }finally{
    if(locked)await connection.query('SELECT RELEASE_LOCK(?)',['teletabis_audit_chain']);
    connection.release()
  }
};

const permissions={
  customer:['booking:create','booking:own'],
  kasir:['booking:all','booking:update','inventory:view'],
  admin_operasional:['admin:operations','inventory:view'],
  admin_keamanan:['admin:security']
};
const can=(role,permission)=>{
  const allowed=permissions[role]||[];
  return allowed.includes('*')||allowed.includes(permission)
};
const need=permission=>asyncRoute(async(req,res,next)=>{
  if(can(req.user.role,permission))return next();
  await audit(req.user.id,'AKSES_DITOLAK',permission+' '+req.path,req.ip);
  res.status(403).json({error:'Anda tidak memiliki izin'})
});
const DAY=864e5;
const publicUser=user=>({id:user.id,name:user.name,role:user.role,mustChange:Date.now()-Number(user.pw_changed)>90*DAY});
const captchas=new Map();
const policy=/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^\w\s]).{8,}$/;
const policyMessage='Password minimal 8 karakter dengan huruf besar, huruf kecil, angka, dan simbol';
const loginTimeAllowed=(now=new Date())=>{
  const parts=new Intl.DateTimeFormat('en-GB',{timeZone:'Asia/Jakarta',hour:'2-digit',minute:'2-digit',hourCycle:'h23'}).formatToParts(now);
  const hour=Number(parts.find(part=>part.type==='hour').value);
  const minute=Number(parts.find(part=>part.type==='minute').value);
  return hour*60+minute>=540&&hour*60+minute<1260
};
const jakartaDate=()=>{
  const parts=new Intl.DateTimeFormat('en-CA',{timeZone:'Asia/Jakarta',year:'numeric',month:'2-digit',day:'2-digit'}).formatToParts(new Date());
  const values=Object.fromEntries(parts.map(part=>[part.type,part.value]));
  return`${values.year}-${values.month}-${values.day}`
};
const auth=asyncRoute(async(req,res,next)=>{
  const match=/^Bearer ([a-f0-9]{64})$/.exec(req.get('authorization')||'');
  if(!match)return res.status(401).json({error:'Belum login'});
  const session=await row(
    'SELECT u.*,s.expires FROM sessions s JOIN users u ON u.id=s.user_id WHERE s.token_hash=?',
    [sha(match[1])]
  );
  if(!session||Number(session.expires)<Date.now())return res.status(401).json({error:'Sesi berakhir'});
  req.user=session;
  req.token=match[1];
  next()
});

const upload=multer({storage:multer.memoryStorage(),limits:{fileSize:5*1024*1024,files:1}});
const imageDirectory=path.join(__dirname,'public','images','services');
const imageType=buffer=>{
  if(buffer.length>=3&&buffer[0]===0xff&&buffer[1]===0xd8&&buffer[2]===0xff)return'jpg';
  if(buffer.length>=8&&buffer.subarray(0,8).equals(Buffer.from([137,80,78,71,13,10,26,10])))return'png';
  if(buffer.length>=12&&buffer.toString('ascii',0,4)==='RIFF'&&buffer.toString('ascii',8,12)==='WEBP')return'webp';
  return null
};
const normalizedImageName=value=>String(value||'').normalize('NFKD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/(?:\.(?:jpe?g|png|webp))+$/,'').replace(/[^a-z0-9]+/g,'');
const imageSlug=value=>String(value||'').normalize('NFKD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'');
const serviceImageAliases={
  'Manicure Pedicure Paket':['manicure padicure pake']
};
const serviceImageNames=name=>[name,...(serviceImageAliases[name]||[])].map(normalizedImageName);
const reconcileServiceImages=async()=>{
  fs.mkdirSync(imageDirectory,{recursive:true});
  const [services,files]=await Promise.all([
    rows('SELECT id,name,image_path FROM services'),
    fs.promises.readdir(imageDirectory,{withFileTypes:true})
  ]);
  const imageFiles=files.filter(file=>file.isFile()&&/\.(jpe?g|png|webp)$/i.test(file.name)).map(file=>file.name);
  for(const service of services){
    let filename=null;
    if(service.image_path&&service.image_path.startsWith('/images/services/')){
      const currentName=path.basename(service.image_path);
      if(imageFiles.includes(currentName)){
        const bytes=await fs.promises.readFile(path.join(imageDirectory,currentName));
        if(imageType(bytes))continue;
        await execute('UPDATE services SET image_path=NULL WHERE id=?',[service.id])
      }
    }
    if(!filename){
      const expectedNames=serviceImageNames(service.name);
      filename=imageFiles.find(file=>expectedNames.includes(normalizedImageName(path.parse(file).name)))||null
    }
    if(!filename){
      if(service.image_path)await execute('UPDATE services SET image_path=NULL WHERE id=?',[service.id]);
      continue
    }
    const sourcePath=path.join(imageDirectory,filename);
    const bytes=await fs.promises.readFile(sourcePath);
    const extension=imageType(bytes);
    if(!extension){
      if(service.image_path)await execute('UPDATE services SET image_path=NULL WHERE id=?',[service.id]);
      continue
    }
    const canonicalName=`${imageSlug(service.name)}-${service.id}.${extension}`;
    if(filename!==canonicalName){
      const canonicalPath=path.join(imageDirectory,canonicalName);
      try{
        await fs.promises.copyFile(sourcePath,canonicalPath,fs.constants.COPYFILE_EXCL)
      }catch(error){
        if(error.code!=='EEXIST')throw error
      }
    }
    const publicPath='/images/services/'+canonicalName;
    if(service.image_path!==publicPath)await execute('UPDATE services SET image_path=? WHERE id=?',[publicPath,service.id])
  }
};
const saveServiceImage=async file=>{
  if(!file)return null;
  const extension=imageType(file.buffer);
  if(!extension)throw Object.assign(new Error('File harus berupa gambar JPG, PNG, atau WebP yang valid'),{status:400});
  fs.mkdirSync(imageDirectory,{recursive:true});
  const filename=crypto.randomUUID()+'.'+extension;
  await fs.promises.writeFile(path.join(imageDirectory,filename),file.buffer,{flag:'wx'});
  return'/images/services/'+filename
};
const removeServiceImage=async imagePath=>{
  if(!imagePath||!imagePath.startsWith('/images/services/'))return;
  const filename=path.basename(imagePath);
  await fs.promises.unlink(path.join(imageDirectory,filename)).catch(error=>{
    if(error.code!=='ENOENT')throw error
  })
};
const parseService=form=>{
  const name=String(form.name||'').trim();
  const description=String(form.description||'').trim();
  const price=Number(form.price),discount=form.discount_price===''||form.discount_price==null?null:Number(form.discount_price);
  const minutes=Number(form.minutes);
  if(!name||name.length>120||!description||description.length>1500||!Number.isSafeInteger(price)||price<1||!Number.isInteger(minutes)||minutes<1||minutes>1440)
    throw Object.assign(new Error('Nama, penjelasan, harga, atau durasi layanan tidak valid'),{status:400});
  if(discount!==null&&(!Number.isSafeInteger(discount)||discount<1||discount>=price))
    throw Object.assign(new Error('Harga diskon harus lebih kecil dari harga normal'),{status:400});
  return{name,description,price,discount,minutes}
};
const ensureServiceDescriptions=async()=>{
  const columns=await rows("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='services' AND COLUMN_NAME=? ",['description']);
  if(!columns.length)await execute('ALTER TABLE services ADD COLUMN description TEXT NULL AFTER name');
  for(const[name,description]of Object.entries(serviceDescriptions))
    await execute("UPDATE services SET description=? WHERE name=? AND (description IS NULL OR TRIM(description)='')",[description,name])
};

app.set('trust proxy',process.env.TRUST_PROXY==='1'?1:false);
app.use(helmet({contentSecurityPolicy:{directives:{
  ...helmet.contentSecurityPolicy.getDefaultDirectives(),
  'style-src':["'self'",'https://fonts.googleapis.com'],
  'font-src':["'self'",'https://fonts.gstatic.com','data:'],
  'upgrade-insecure-requests':null
}}}));
app.use(express.json({limit:'10kb'}));
app.use(express.static(path.join(__dirname,'public')));
app.get(['/','/login','/layanan','/tentang-kami','/dashboard','/admin/inventory'],(req,res)=>{
  const page={'/':'index.html','/login':'login.html','/layanan':'layanan.html','/tentang-kami':'tentang-kami.html','/dashboard':'dashboard.html','/admin/inventory':'inventory.html'}[req.path];
  res.sendFile(path.join(__dirname,'public',page))
});
const limiter=rateLimit({windowMs:60000,limit:20,message:{error:'Terlalu banyak permintaan, coba lagi nanti'}});

app.post('/api/register',limiter,asyncRoute(async(req,res)=>{
  const{name,email,phone,password}=req.body||{};
  if(!name||String(name).length>60||!/^\S+@\S+\.\S+$/.test(email||'')||!/^\d{8,15}$/.test(phone||''))
    return res.status(400).json({error:'Data tidak valid (cek nama, email, dan no. HP 8-15 digit)'});
  if(!policy.test(password||''))return res.status(400).json({error:policyMessage});
  const connection=await pool.getConnection();
  let userId;
  try{
    await connection.beginTransaction();
    const passwordHash=bcrypt.hashSync(password,10);
    const[created]=await connection.execute(
      'INSERT INTO users(name,email,phone_enc,pass_hash,pw_changed) VALUES(?,?,?,?,?)',
      [String(name).trim(),String(email).toLowerCase(),encrypt(String(phone)),passwordHash,Date.now()]
    );
    userId=created.insertId;
    await connection.execute('INSERT INTO pw_history(user_id,hash) VALUES(?,?)',[userId,passwordHash]);
    await connection.commit()
  }catch(error){
    await connection.rollback();
    if(error.code==='ER_DUP_ENTRY')return res.status(409).json({error:'Email sudah terdaftar'});
    throw error
  }finally{connection.release()}
  await audit(userId,'REGISTRASI',String(email),req.ip);
  res.json({ok:true})
}));

app.get('/api/captcha',limiter,asyncRoute(async(_req,res)=>{
  const now=Date.now();
  for(const[id,captcha]of captchas)if(captcha.expires<=now)captchas.delete(id);
  if(captchas.size>=5000)return res.status(503).json({error:'CAPTCHA sedang tidak tersedia, coba lagi nanti'});
  const a=crypto.randomInt(2,10),b=crypto.randomInt(2,10),id=crypto.randomBytes(24).toString('hex');
  captchas.set(id,{answer:String(a+b),expires:now+3*60000});
  res.set('Cache-Control','no-store').json({id,question:`${a} + ${b} = ?`})
}));

app.post('/api/login',limiter,asyncRoute(async(req,res)=>{
  const{email,password,captchaId,captchaAnswer}=req.body||{};
  const key=String(captchaId||''),captcha=captchas.get(key);
  captchas.delete(key);
  if(!captcha||captcha.expires<Date.now()||String(captchaAnswer||'').trim()!==captcha.answer){
    await audit(null,'CAPTCHA_GAGAL','',req.ip);
    return res.status(400).json({error:'Jawaban CAPTCHA salah atau sudah kedaluwarsa'})
  }
  const user=await row('SELECT * FROM users WHERE email=?',[String(email||'').toLowerCase()]);
  if(user&&Number(user.locked_until)>Date.now()){
    await audit(user.id,'LOGIN_TERKUNCI','',req.ip);
    return res.status(423).json({error:'Akun terkunci 15 menit karena terlalu banyak percobaan gagal'})
  }
  if(!user||!bcrypt.compareSync(String(password||''),user.pass_hash)){
    if(user){
      const failures=Number(user.failed)+1;
      await execute('UPDATE users SET failed=?,locked_until=? WHERE id=?',[failures>=5?0:failures,failures>=5?Date.now()+15*60000:0,user.id])
    }
    await audit(user?.id||null,'LOGIN_GAGAL',String(email||'').slice(0,80),req.ip);
    return res.status(401).json({error:'Email atau password salah'})
  }
  if(process.env.LOGIN_HOURS_ENABLED==='1'&&user.role!=='customer'&&!loginTimeAllowed()){
    await audit(user.id,'LOGIN_DILUAR_JAM_KERJA','',req.ip);
    return res.status(403).json({error:'Login admin dan kasir hanya tersedia pukul 09.00–21.00 WIB setiap hari'})
  }
  await execute('UPDATE users SET failed=0,locked_until=0 WHERE id=?',[user.id]);
  const token=crypto.randomBytes(32).toString('hex');
  await execute('INSERT INTO sessions(token_hash,user_id,expires) VALUES(?,?,?)',[sha(token),user.id,Date.now()+2*3600e3]);
  await audit(user.id,'LOGIN_BERHASIL','',req.ip);
  res.set('Cache-Control','no-store').json({user:publicUser(user),token})
}));

app.post('/api/logout',auth,asyncRoute(async(req,res)=>{
  await execute('DELETE FROM sessions WHERE token_hash=?',[sha(req.token)]);
  await audit(req.user.id,'LOGOUT','',req.ip);
  res.json({ok:true})
}));
app.get('/api/me',auth,(req,res)=>res.json({user:publicUser(req.user),ip:req.ip}));
app.get('/api/services',asyncRoute(async(_req,res)=>{
  const [serviceRows,optionRows]=await Promise.all([
    rows('SELECT id,name,description,price,discount_price,minutes,image_path FROM services WHERE active=1 ORDER BY sort_order,id'),
    rows(`SELECT som.service_id,som.inventory_id,som.jumlah_pakai,som.additional_price,i.nama_barang,i.satuan
      FROM service_optional_materials som JOIN inventory i ON i.id=som.inventory_id
      WHERE i.deleted_at IS NULL AND i.jenis='habis_pakai' ORDER BY som.service_id,i.nama_barang`)
  ]);
  const optionsByService=new Map();
  for(const option of optionRows){
    const serviceId=String(option.service_id);
    if(!optionsByService.has(serviceId))optionsByService.set(serviceId,[]);
    optionsByService.get(serviceId).push({
      id:Number(option.inventory_id),name:option.nama_barang,unit:option.satuan,
      quantity:Number(option.jumlah_pakai),additional_price:Number(option.additional_price)
    })
  }
  res.json(serviceRows.map(service=>({...service,optional_materials:optionsByService.get(String(service.id))||[]})))
}));

app.post('/api/password',auth,limiter,asyncRoute(async(req,res)=>{
  const{oldPassword,newPassword}=req.body||{};
  if(!bcrypt.compareSync(String(oldPassword||''),req.user.pass_hash))return res.status(401).json({error:'Password lama salah'});
  if(!policy.test(newPassword||''))return res.status(400).json({error:policyMessage});
  const history=await rows('SELECT hash FROM pw_history WHERE user_id=? ORDER BY id DESC LIMIT 3',[req.user.id]);
  if(history.some(item=>bcrypt.compareSync(newPassword,item.hash)))return res.status(400).json({error:'Password tidak boleh sama dengan 3 password terakhir'});
  const hash=bcrypt.hashSync(newPassword,10),changedAt=Date.now();
  await transaction(async connection=>{
    await connection.execute('UPDATE users SET pass_hash=?,pw_changed=? WHERE id=?',[hash,changedAt,req.user.id]);
    await connection.execute('INSERT INTO pw_history(user_id,hash) VALUES(?,?)',[req.user.id,hash])
  });
  await audit(req.user.id,'GANTI_PASSWORD','',req.ip);
  res.json({ok:true})
}));

app.post('/api/bookings',auth,need('booking:create'),asyncRoute(async(req,res)=>{
  const{date,time}=req.body||{};
  const requestedServices=req.body?.service_ids??(req.body?.service_id==null?[]:[req.body.service_id]);
  const requestedOptions=req.body?.optional_materials??[];
  if(!Array.isArray(requestedServices)||requestedServices.length===0||
     requestedServices.some(id=>!/^[1-9]\d*$/.test(String(id)))||
     new Set(requestedServices.map(String)).size!==requestedServices.length||
     !Array.isArray(requestedOptions)||requestedOptions.length>requestedServices.length||
     !/^\d{4}-\d{2}-\d{2}$/.test(date||'')||date<jakartaDate()||!/^(09|1\d|20):[0-5]\d$/.test(time||''))
    return res.status(400).json({error:'Data booking tidak valid (jam operasional 09:00-20:59)'});
  const requestedServiceIds=new Set(requestedServices.map(String));
  const optionsByService=new Map();
  for(const entry of requestedOptions){
    if(!entry||!/^[1-9]\d*$/.test(String(entry.service_id))||!requestedServiceIds.has(String(entry.service_id))||
       !Array.isArray(entry.inventory_ids)||entry.inventory_ids.length>200||
       entry.inventory_ids.some(id=>!/^[1-9]\d*$/.test(String(id)))||
       new Set(entry.inventory_ids.map(String)).size!==entry.inventory_ids.length||
       optionsByService.has(String(entry.service_id)))
      return res.status(400).json({error:'Pilihan bahan opsional tidak valid'});
    optionsByService.set(String(entry.service_id),entry.inventory_ids.map(String))
  }
  const recent=await row('SELECT COUNT(DISTINCT created) AS count FROM bookings WHERE user_id=? AND created>?',[req.user.id,Date.now()-36e5]);
  if(Number(recent.count)>=5){
    await audit(req.user.id,'INDIKASI_PENIPUAN','>5 booking/jam',req.ip);
    return res.status(429).json({error:'Aktivitas mencurigakan terdeteksi, booking diblokir sementara'})
  }
  const lockConnection=await pool.getConnection();
  let slotLocked=false;
  let bookingIds=[];
  const createdAt=Date.now();
  try{
    const[lockRows]=await lockConnection.query('SELECT GET_LOCK(?,5) AS acquired',['booking:'+date+':'+time]);
    if(lockRows[0].acquired!==1)return res.status(503).json({error:'Slot sedang diproses, coba lagi sebentar'});
    slotLocked=true;
    bookingIds=await transaction(async connection=>{
      const placeholders=requestedServices.map(()=>'?').join(',');
      const[serviceRows]=await connection.execute(
        `SELECT id,price,discount_price FROM services WHERE id IN (${placeholders}) AND active=1 FOR UPDATE`,
        requestedServices
      );
      if(serviceRows.length!==requestedServices.length)return [];
      const[slots]=await connection.execute(
        "SELECT COUNT(DISTINCT user_id) AS count FROM bookings WHERE booking_date=? AND booking_time=? AND status NOT IN ('batal','ditolak')",
        [date,time]
      );
      const[existing]=await connection.execute(
        "SELECT COUNT(*) AS count FROM bookings WHERE user_id=? AND booking_date=? AND booking_time=? AND status NOT IN ('batal','ditolak')",
        [req.user.id,date,time]
      );
      if(Number(slots[0].count)>=3&&!Number(existing[0].count))return [];
      const servicesById=new Map(serviceRows.map(service=>[String(service.id),service]));
      const ids=[];
      for(const requestedId of requestedServices){
        const service=servicesById.get(String(requestedId));
        const selectedOptions=optionsByService.get(String(requestedId))||[];
        let addOnPrice=0;
        let optionalRows=[];
        if(selectedOptions.length){
          const[configuredOptions]=await connection.execute(
            `SELECT som.inventory_id,som.jumlah_pakai,som.additional_price,i.nama_barang
             FROM service_optional_materials som JOIN inventory i ON i.id=som.inventory_id
             WHERE som.service_id=? AND som.inventory_id IN (${selectedOptions.map(()=>'?').join(',')})
               AND i.deleted_at IS NULL AND i.jenis='habis_pakai' ORDER BY som.inventory_id FOR UPDATE`,
            [service.id,...selectedOptions]
          );
          if(configuredOptions.length!==selectedOptions.length)
            throw Object.assign(new Error('Pilihan bahan opsional sudah tidak tersedia. Muat ulang halaman.'),{status:409});
          optionalRows=configuredOptions;
          addOnPrice=optionalRows.reduce((total,option)=>total+Number(option.additional_price),0);
        }
        const price=Number(service.discount_price==null?service.price:service.discount_price)+addOnPrice;
        if(!Number.isSafeInteger(price)||price>4294967295)
          throw Object.assign(new Error('Total harga layanan dan bahan opsional melewati batas'),{status:400});
        const[created]=await connection.execute(
          'INSERT INTO bookings(user_id,service_id,booking_date,booking_time,created,price) VALUES(?,?,?,?,?,?)',
          [req.user.id,service.id,date,time,createdAt,price]
        );
        for(const option of optionalRows){
          await connection.execute(
            'INSERT INTO booking_optional_materials(booking_id,inventory_id,nama_barang,jumlah_pakai,additional_price) VALUES(?,?,?,?,?)',
            [created.insertId,option.inventory_id,option.nama_barang,option.jumlah_pakai,option.additional_price]
          )
        }
        ids.push(created.insertId)
      }
      return ids
    })
  }finally{
    try{
      if(slotLocked)await lockConnection.query('SELECT RELEASE_LOCK(?)',['booking:'+date+':'+time])
    }finally{lockConnection.release()}
  }
  if(!bookingIds.length)return res.status(409).json({error:'Layanan tidak tersedia atau slot jam tersebut sudah penuh'});
  for(const bookingId of bookingIds)await audit(req.user.id,'BOOKING_DIBUAT','#'+bookingId,req.ip);
  res.json({ids:bookingIds})
}));

app.get('/api/bookings',auth,asyncRoute(async(req,res)=>{
  const all=can(req.user.role,'booking:all');
  const sql=`SELECT b.id,DATE_FORMAT(b.booking_date,'%Y-%m-%d') AS date,TIME_FORMAT(b.booking_time,'%H:%i') AS time,b.status,b.rejection_reason,b.price,sv.name AS service,u.name AS customer,b.service_id,b.stok_dipotong
    FROM bookings b JOIN services sv ON sv.id=b.service_id JOIN users u ON u.id=b.user_id
    ${all?'':'WHERE b.user_id=?'} ORDER BY b.booking_date,b.booking_time,b.id`;
  const bookings=await rows(sql,all?[]:[req.user.id]);
  const optionalByBooking=new Map();
  if(bookings.length){
    const options=await rows(
      `SELECT booking_id,nama_barang,additional_price FROM booking_optional_materials
       WHERE booking_id IN (${bookings.map(()=>'?').join(',')}) ORDER BY booking_id,inventory_id`,
      bookings.map(booking=>booking.id)
    );
    for(const option of options){
      const bookingId=String(option.booking_id);
      if(!optionalByBooking.has(bookingId))optionalByBooking.set(bookingId,[]);
      optionalByBooking.get(bookingId).push({name:option.nama_barang,additional_price:Number(option.additional_price)})
    }
  }
  const withOptions=bookings.map(booking=>({
    ...booking,optional_materials:optionalByBooking.get(String(booking.id))||[]
  }));
  if(!can(req.user.role,'inventory:view')){
    return res.json(withOptions.map(({service_id,stok_dipotong,...booking})=>booking))
  }
  const pending=withOptions.filter(booking=>booking.status==='menunggu'&&!Number(booking.stok_dipotong));
  const serviceIds=[...new Set(pending.map(booking=>String(booking.service_id)))];
  const materialsByService=new Map();
  if(serviceIds.length){
    const materials=await rows(
      `SELECT sm.service_id,i.nama_barang,i.satuan,sm.jumlah_pakai AS required_qty,i.stok AS available_qty
       FROM service_materials sm JOIN inventory i ON i.id=sm.inventory_id
       WHERE sm.service_id IN (${serviceIds.map(()=>'?').join(',')}) AND i.jenis='habis_pakai' AND i.deleted_at IS NULL
       ORDER BY sm.service_id,i.nama_barang`,
      serviceIds
    );
    for(const material of materials){
      const serviceId=String(material.service_id);
      if(!materialsByService.has(serviceId))materialsByService.set(serviceId,[]);
      materialsByService.get(serviceId).push({
        name:material.nama_barang,
        unit:material.satuan,
        required:Number(material.required_qty),
        available:Number(material.available_qty)
      })
    }
  }
  const optionalStockByBooking=new Map();
  const pendingIds=pending.map(booking=>booking.id);
  if(pendingIds.length){
    const selected=await rows(
      `SELECT bom.booking_id,bom.nama_barang,bom.jumlah_pakai AS required_qty,i.satuan,i.stok AS available_qty
       FROM booking_optional_materials bom JOIN inventory i ON i.id=bom.inventory_id
       WHERE bom.booking_id IN (${pendingIds.map(()=>'?').join(',')}) AND i.deleted_at IS NULL
       ORDER BY bom.booking_id,bom.inventory_id`,
      pendingIds
    );
    for(const material of selected){
      const bookingId=String(material.booking_id);
      if(!optionalStockByBooking.has(bookingId))optionalStockByBooking.set(bookingId,[]);
      optionalStockByBooking.get(bookingId).push({
        name:material.nama_barang,unit:material.satuan,required:Number(material.required_qty),available:Number(material.available_qty)
      })
    }
  }
  res.json(withOptions.map(({service_id,stok_dipotong,...booking})=>{
    const materials=booking.status==='menunggu'&&!Number(stok_dipotong)
      ?[...(materialsByService.get(String(service_id))||[]),...(optionalStockByBooking.get(String(booking.id))||[])]
      :[];
    return{
      ...booking,
      stock_shortages:materials.length
        ?materials.filter(material=>material.available<material.required)
        :null
    }
  }))
}));
app.get('/api/bookings/:id/history',auth,asyncRoute(async(req,res)=>{
  if(!validInventoryId(req.params.id))return res.status(400).json({error:'ID booking tidak valid'});
  const booking=await row(
    'SELECT b.user_id,b.created,u.name AS customer FROM bookings b JOIN users u ON u.id=b.user_id WHERE b.id=?',
    [req.params.id]
  );
  if(!booking)return res.status(404).json({error:'Booking tidak ditemukan'});
  if(!can(req.user.role,'booking:all')&&String(booking.user_id)!==String(req.user.id))
    return res.status(403).json({error:'Anda tidak memiliki izin'});
  const detail='#'+req.params.id;
  const entries=await rows(
    `SELECT DATE_FORMAT(a.ts,'%Y-%m-%d %H:%i:%s') AS ts,a.action,a.detail,u.name AS actor
     FROM audit_log a LEFT JOIN users u ON u.id=a.user_id
     WHERE a.action IN ('BOOKING_DIBUAT','BOOKING_STATUS') AND (a.detail=? OR a.detail LIKE ?)
     ORDER BY a.id`,
    [detail,detail+' ->%']
  );
  if(!entries.some(entry=>entry.action==='BOOKING_DIBUAT')){
    entries.unshift({
      ts:new Date(Number(booking.created)).toISOString().slice(0,19).replace('T',' '),
      action:'BOOKING_DIBUAT',detail,actor:booking.customer
    })
  }
  const labels={menunggu:'Menunggu',dikonfirmasi:'Dikonfirmasi',selesai:'Selesai',batal:'Dibatalkan',ditolak:'Ditolak'};
  const formatTimestamp=value=>{
    const date=new Date(String(value).replace(' ','T')+'Z');
    return new Intl.DateTimeFormat('id-ID',{timeZone:'Asia/Jakarta',dateStyle:'medium',timeStyle:'short'}).format(date)
  };
  res.json(entries.map(entry=>{
    if(entry.action==='BOOKING_DIBUAT')return{
      ts:formatTimestamp(entry.ts),title:'Booking diajukan',status:'menunggu',status_label:labels.menunggu,
      note:'Pengajuan booking berhasil dicatat.',actor:entry.actor||'—'
    };
    const match=/^#\d+ -> (menunggu|dikonfirmasi|selesai|batal|ditolak)(?: \| ([\s\S]*))?$/.exec(entry.detail);
    if(!match)return{
      ts:formatTimestamp(entry.ts),title:'Pembaruan booking',status:'',status_label:'',note:entry.detail,actor:entry.actor||'—'
    };
    const[,status,reason='']=match;
    return{
      ts:formatTimestamp(entry.ts),title:'Status booking diperbarui',status,status_label:labels[status],
      note:reason?'Alasan penolakan: '+reason:'Status berubah menjadi '+labels[status]+'.',
      actor:entry.actor||'—'
    }
  }))
}));
app.get('/api/inventory',auth,need('inventory:view'),asyncRoute(async(_req,res)=>{
  const items=await rows(
    'SELECT id,nama_barang,kategori,jenis,satuan,stok,stok_minimum FROM inventory WHERE deleted_at IS NULL ORDER BY kategori,nama_barang'
  );
  res.json(items.map(item=>({...item,stok:Number(item.stok),stok_minimum:Number(item.stok_minimum)})))
}));
app.patch('/api/bookings/:id',auth,need('booking:update'),asyncRoute(async(req,res)=>{
  const{status}=req.body||{};
  const rejectionReason=String(req.body?.rejection_reason||'').trim();
  if(!['menunggu','dikonfirmasi','selesai','batal','ditolak'].includes(status))return res.status(400).json({error:'Status tidak valid'});
  if(status==='ditolak'&&(!rejectionReason||rejectionReason.length>500))
    return res.status(400).json({error:'Alasan penolakan wajib diisi (maksimal 500 karakter)'});
  if(!validInventoryId(req.params.id))return res.status(400).json({error:'ID booking tidak valid'});
  const result=await transaction(async connection=>{
    const[bookings]=await connection.execute(
      'SELECT id,service_id,status,stok_dipotong FROM bookings WHERE id=? FOR UPDATE',[req.params.id]
    );
    const booking=bookings[0];
    if(!booking)throw Object.assign(new Error('Booking tidak ditemukan'),{status:404});
    if(['batal','ditolak'].includes(booking.status))
      throw Object.assign(new Error('Booking yang sudah dibatalkan atau ditolak tidak dapat diubah. Customer harus membuat booking baru.'),{status:409});
    let deducted=false,refunded=false;
    if(['dikonfirmasi','selesai'].includes(status)&&!Number(booking.stok_dipotong)){
      await connection.execute('SELECT id FROM services WHERE id=? FOR UPDATE',[booking.service_id]);
      const[materials]=await connection.execute(
        'SELECT inventory_id,jumlah_pakai FROM service_materials WHERE service_id=? ORDER BY inventory_id',
        [booking.service_id]
      );
      const[optionalMaterials]=await connection.execute(
        'SELECT inventory_id,jumlah_pakai FROM booking_optional_materials WHERE booking_id=? ORDER BY inventory_id',
        [req.params.id]
      );
      const totalUsage=new Map();
      for(const material of [...materials,...optionalMaterials]){
        const key=String(material.inventory_id);
        totalUsage.set(key,(totalUsage.get(key)||0)+Number(material.jumlah_pakai))
      }
      const locked=[];
      for(const[inventoryId,usage]of totalUsage){
        const[items]=await connection.execute(
          'SELECT id,nama_barang,satuan,stok,jenis,deleted_at FROM inventory WHERE id=? FOR UPDATE',[inventoryId]
        );
        if(items.length&&items[0].jenis==='habis_pakai'&&!items[0].deleted_at)
          locked.push({...items[0],usage})
      }
      const format=value=>Number(value).toLocaleString('id-ID',{maximumFractionDigits:2});
      const insufficient=locked.filter(item=>Math.round(Number(item.stok)*100)<Math.round(item.usage*100));
      if(insufficient.length){
        throw Object.assign(new Error(insufficient.map(item=>
          `Stok '${item.nama_barang}' tidak cukup. Sisa ${format(item.stok)} ${item.satuan}, butuh ${format(item.usage)} ${item.satuan}.`
        ).join(' ')),{status:409})
      }
      if(locked.length){
        for(const item of locked){
          const before=Math.round(Number(item.stok)*100)/100;
          const after=(Math.round(Number(item.stok)*100)-Math.round(item.usage*100))/100;
          await connection.execute('UPDATE inventory SET stok=? WHERE id=?',[after,item.id]);
          await connection.execute(
            "INSERT INTO inventory_logs(inventory_id,booking_id,tipe,jumlah,stok_sebelum,stok_sesudah,nama_barang,keterangan,created_by) VALUES(?,?,'keluar',?,?,?,?,?,?)",
            [item.id,req.params.id,item.usage,before,after,item.nama_barang,'Pemakaian booking #'+req.params.id,req.user.id]
          );
          await connection.execute(
            'INSERT INTO booking_inventory_usage(booking_id,inventory_id,nama_barang,jumlah_pakai) VALUES(?,?,?,?)',
            [req.params.id,item.id,item.nama_barang,item.usage]
          )
        }
        deducted=true
      }
    }else if(['batal','ditolak'].includes(status)&&Number(booking.stok_dipotong)){
      const[usages]=await connection.execute(
        'SELECT inventory_id,nama_barang,jumlah_pakai FROM booking_inventory_usage WHERE booking_id=? ORDER BY inventory_id',
        [req.params.id]
      );
      for(const usage of usages){
        const[items]=await connection.execute('SELECT id,stok FROM inventory WHERE id=? FOR UPDATE',[usage.inventory_id]);
        if(!items.length)throw new Error('Barang untuk pengembalian booking #'+req.params.id+' tidak ditemukan');
        const before=Math.round(Number(items[0].stok)*100)/100;
        const after=(Math.round(Number(items[0].stok)*100)+Math.round(Number(usage.jumlah_pakai)*100))/100;
        if(after>99999999.99)throw new Error('Stok melewati batas penyimpanan saat pengembalian booking #'+req.params.id);
        await connection.execute('UPDATE inventory SET stok=? WHERE id=?',[after,usage.inventory_id]);
        await connection.execute(
          "INSERT INTO inventory_logs(inventory_id,booking_id,tipe,jumlah,stok_sebelum,stok_sesudah,nama_barang,keterangan,created_by) VALUES(?,?,'masuk',?,?,?,?,?,?)",
          [usage.inventory_id,req.params.id,usage.jumlah_pakai,before,after,usage.nama_barang,(status==='ditolak'?'Penolakan':'Pembatalan')+' booking #'+req.params.id,req.user.id]
        )
      }
      await connection.execute('DELETE FROM booking_inventory_usage WHERE booking_id=?',[req.params.id]);
      refunded=Number(booking.stok_dipotong)===1
    }
    const shouldBeCut=Number(booking.stok_dipotong)===1||deducted;
    await connection.execute(
      'UPDATE bookings SET status=?,rejection_reason=?,stok_dipotong=? WHERE id=?',
      [status,status==='ditolak'?rejectionReason:null,refunded?0:(shouldBeCut?1:0),req.params.id]
    );
    return{deducted,refunded}
  });
  await audit(req.user.id,'BOOKING_STATUS','#'+req.params.id+' -> '+status+(status==='ditolak'?' | '+rejectionReason:''),req.ip);
  res.json({ok:true,...result})
}));

const operationsAdmin=need('admin:operations');
const securityAdmin=need('admin:security');
const validInventoryId=value=>/^[1-9]\d*$/.test(String(value||''));
const inventoryNumber=(value,label)=>{
  const number=Number(value);
  if(value===undefined||value===null||String(value).trim()===''||!Number.isFinite(number)||number<0||number>99999999.99||Number(number.toFixed(2))!==number)
    throw Object.assign(new Error(label+' tidak valid (maksimal 2 angka desimal)'),{status:400});
  return number
};
const parseInventoryItem=form=>{
  const name=String(form.nama_barang||'').trim();
  const category=String(form.kategori||'').trim();
  const type=String(form.jenis||'').trim();
  const unit=String(form.satuan||'').trim();
  if(!name||name.length>160||!['Rambut','Kuku','Mata & Alis','Wajah & Badan','Makeup'].includes(category)||
     !['habis_pakai','alat'].includes(type)||!unit||unit.length>30)
    throw Object.assign(new Error('Nama, kategori, jenis, atau satuan barang tidak valid'),{status:400});
  const minimum=inventoryNumber(form.stok_minimum,'Stok minimum');
  return{name,category,type,unit,minimum}
};
app.get('/api/admin/inventory',auth,operationsAdmin,asyncRoute(async(_req,res)=>{
  const items=await rows('SELECT id,nama_barang,kategori,jenis,satuan,stok,stok_minimum FROM inventory WHERE deleted_at IS NULL ORDER BY kategori,nama_barang');
  res.json(items.map(item=>({...item,stok:Number(item.stok),stok_minimum:Number(item.stok_minimum)})))
}));
app.post('/api/admin/inventory',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  const item=parseInventoryItem(req.body||{});
  const created=await transaction(async connection=>{
    const[result]=await connection.execute(
      'INSERT INTO inventory(nama_barang,kategori,jenis,satuan,stok,stok_minimum) VALUES(?,?,?,?,0,?)',
      [item.name,item.category,item.type,item.unit,item.minimum]
    );
    await connection.execute(
      "INSERT INTO inventory_logs(inventory_id,tipe,jumlah,stok_sebelum,stok_sesudah,nama_barang,keterangan,created_by) VALUES(?,'dibuat',0,0,0,?,?,?)",
      [result.insertId,item.name,'Barang ditambahkan ke daftar',req.user.id]
    );
    return result
  });
  await audit(req.user.id,'BARANG_DITAMBAH',item.name,req.ip);
  res.status(201).json({id:created.insertId})
}));
app.put('/api/admin/inventory/:id',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  if(!validInventoryId(req.params.id))return res.status(400).json({error:'ID barang tidak valid'});
  const item=parseInventoryItem(req.body||{});
  await transaction(async connection=>{
    const[existing]=await connection.execute('SELECT id FROM inventory WHERE id=? AND deleted_at IS NULL FOR UPDATE',[req.params.id]);
    if(!existing.length)throw Object.assign(new Error('Barang tidak ditemukan'),{status:404});
    if(item.type==='alat'){
      const[optionalReferences]=await connection.execute(
        'SELECT service_id FROM service_optional_materials WHERE inventory_id=? FOR UPDATE',[req.params.id]
      );
      if(optionalReferences.length)
        throw Object.assign(new Error('Bahan opsional harus tetap berupa barang habis pakai.'),{status:409})
    }
    await connection.execute(
      'UPDATE inventory SET nama_barang=?,kategori=?,jenis=?,satuan=?,stok_minimum=? WHERE id=?',
      [item.name,item.category,item.type,item.unit,item.minimum,req.params.id]
    )
  });
  await audit(req.user.id,'BARANG_DIUBAH','#'+req.params.id+' '+item.name,req.ip);
  res.json({ok:true})
}));
app.delete('/api/admin/inventory/:id',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  if(!validInventoryId(req.params.id))return res.status(400).json({error:'ID barang tidak valid'});
  const item=await transaction(async connection=>{
    const[items]=await connection.execute('SELECT id,nama_barang FROM inventory WHERE id=? AND deleted_at IS NULL FOR UPDATE',[req.params.id]);
    if(!items.length)throw Object.assign(new Error('Barang tidak ditemukan'),{status:404});
    const[references]=await connection.execute('SELECT service_id FROM service_materials WHERE inventory_id=? FOR UPDATE',[req.params.id]);
    const[optionalReferences]=await connection.execute('SELECT service_id FROM service_optional_materials WHERE inventory_id=? FOR UPDATE',[req.params.id]);
    if(references.length||optionalReferences.length)
      throw Object.assign(new Error('Barang tidak dapat dihapus karena masih digunakan pada satu atau beberapa layanan.'),{status:409});
    await connection.execute('UPDATE inventory SET deleted_at=CURRENT_TIMESTAMP WHERE id=?',[req.params.id]);
    return items[0]
  });
  await audit(req.user.id,'BARANG_DIHAPUS','#'+req.params.id+' '+item.nama_barang,req.ip);
  res.json({ok:true})
}));
app.patch('/api/admin/inventory/:id/stock',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  if(!validInventoryId(req.params.id))return res.status(400).json({error:'ID barang tidak valid'});
  const type=req.body?.type;
  if(!['masuk','keluar','koreksi'].includes(type))return res.status(400).json({error:'Jenis mutasi tidak valid'});
  const note=String(req.body?.note||'').trim();
  if(note.length>160)return res.status(400).json({error:'Catatan maksimal 160 karakter'});
  const amount=inventoryNumber(type==='koreksi'?req.body?.stok_aktual:req.body?.jumlah,type==='koreksi'?'Stok aktual':'Jumlah mutasi');
  const result=await transaction(async connection=>{
    const[items]=await connection.execute('SELECT id,nama_barang,stok FROM inventory WHERE id=? AND deleted_at IS NULL FOR UPDATE',[req.params.id]);
    if(!items.length)throw Object.assign(new Error('Barang tidak ditemukan'),{status:404});
    const beforeCents=Math.round(Number(items[0].stok)*100),amountCents=Math.round(amount*100);
    const afterCents=type==='masuk'?beforeCents+amountCents:type==='keluar'?beforeCents-amountCents:amountCents;
    if((type!=='koreksi'&&amountCents<=0)||afterCents<0)throw Object.assign(new Error(afterCents<0?'Stok tidak cukup untuk barang keluar':'Jumlah harus lebih besar dari nol'),{status:400});
    if(afterCents>9999999999)throw Object.assign(new Error('Stok melewati batas penyimpanan'),{status:400});
    const before=beforeCents/100,after=afterCents/100,change=(afterCents-beforeCents)/100;
    await connection.execute('UPDATE inventory SET stok=? WHERE id=?',[after,req.params.id]);
    await connection.execute(
      'INSERT INTO inventory_logs(inventory_id,tipe,jumlah,stok_sebelum,stok_sesudah,nama_barang,keterangan,created_by) VALUES(?,?,?,?,?,?,?,?)',
      [req.params.id,type,type==='koreksi'?change:amount,before,after,items[0].nama_barang,note||'Perubahan stok',req.user.id]
    );
    return{changed:change!==0,stock:after,name:items[0].nama_barang}
  });
  await audit(req.user.id,'STOK_DIUBAH',result.name+' '+type+' '+result.stock,req.ip);
  res.json({ok:true,...result})
}));
app.post('/api/admin/inventory/initial-stock',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  const items=req.body?.items;
  if(!Array.isArray(items)||items.length<1||items.length>200)
    throw Object.assign(new Error('Pilih 1 sampai 200 barang untuk mengisi stok awal'),{status:400});
  const checked=items.map(item=>{
    if(!validInventoryId(item?.inventory_id))throw Object.assign(new Error('ID barang tidak valid'),{status:400});
    return{inventoryId:String(item.inventory_id),quantity:inventoryNumber(item.stok,'Stok awal')}
  });
  if(new Set(checked.map(item=>item.inventoryId)).size!==checked.length)
    throw Object.assign(new Error('Barang yang sama tidak boleh dikirim lebih dari satu kali'),{status:400});
  await transaction(async connection=>{
    checked.sort((a,b)=>BigInt(a.inventoryId)<BigInt(b.inventoryId)?-1:1);
    const locked=[];
    for(const entry of checked){
      const[found]=await connection.execute(
        'SELECT id,nama_barang,stok FROM inventory WHERE id=? AND deleted_at IS NULL FOR UPDATE',[entry.inventoryId]
      );
      if(!found.length)throw Object.assign(new Error('Salah satu barang tidak ditemukan'),{status:404});
      locked.push({...entry,...found[0]})
    }
    for(const item of locked){
      if(item.quantity===0)continue;
      const before=Number(item.stok),afterCents=Math.round(before*100)+Math.round(item.quantity*100);
      if(afterCents>9999999999)throw Object.assign(new Error('Stok '+item.nama_barang+' melewati batas penyimpanan'),{status:400});
      const after=afterCents/100;
      await connection.execute('UPDATE inventory SET stok=? WHERE id=?',[after,item.id]);
      await connection.execute(
        "INSERT INTO inventory_logs(inventory_id,tipe,jumlah,stok_sebelum,stok_sesudah,nama_barang,keterangan,created_by) VALUES(?,'masuk',?,?,?,?,?,?)",
        [item.id,item.quantity,before,after,item.nama_barang,'Stok awal',req.user.id]
      )
    }
  });
  await audit(req.user.id,'STOK_AWAL_DIISI',checked.length+' barang',req.ip);
  res.json({ok:true})
}));
app.get('/api/admin/inventory/logs',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  const inventoryId=req.query.inventory_id;
  if(inventoryId&&!validInventoryId(inventoryId))return res.status(400).json({error:'ID barang tidak valid'});
  const filter=inventoryId?'WHERE l.inventory_id=?':'';
  res.json(await rows(`SELECT l.id,l.inventory_id,l.booking_id,l.tipe,l.jumlah,l.stok_sebelum,l.stok_sesudah,l.nama_barang,l.keterangan,l.created_at,u.name AS pembuat
    FROM inventory_logs l LEFT JOIN users u ON u.id=l.created_by ${filter} ORDER BY l.id DESC LIMIT 200`,inventoryId?[inventoryId]:[]))
}));
app.post('/api/admin/lock-sessions',auth,securityAdmin,asyncRoute(async(req,res)=>{
  const removed=await transaction(async connection=>{
    const[result]=await connection.execute(
      "DELETE s FROM sessions s JOIN users u ON u.id=s.user_id WHERE u.role IN ('admin_operasional','kasir')"
    );
    return result.affectedRows
  });
  await audit(req.user.id,'SESI_ADMIN_OPERASIONAL_DAN_KASIR_DIKUNCI',String(removed)+' sesi',req.ip);
  res.json({ok:true,revoked:removed})
}));
app.get('/api/admin/services',auth,operationsAdmin,asyncRoute(async(_req,res)=>{
  const serviceRows=await rows('SELECT id,name,description,price,discount_price,minutes,image_path FROM services WHERE active=1 ORDER BY sort_order,id');
  const [materialRows,optionalRows]=await Promise.all([rows(`SELECT sm.service_id,sm.inventory_id,sm.jumlah_pakai,i.nama_barang,i.satuan,i.jenis
    FROM service_materials sm JOIN inventory i ON i.id=sm.inventory_id
    WHERE i.deleted_at IS NULL ORDER BY sm.service_id,i.nama_barang`),rows(`SELECT som.service_id,som.inventory_id,som.jumlah_pakai,som.additional_price,i.nama_barang,i.satuan,i.jenis
    FROM service_optional_materials som JOIN inventory i ON i.id=som.inventory_id
    WHERE i.deleted_at IS NULL ORDER BY som.service_id,i.nama_barang`)]);
  const materialsByService=new Map();
  for(const material of materialRows.map(item=>({...item,optional:false,additional_price:null})).concat(
    optionalRows.map(item=>({...item,optional:true}))
  )){
    if(!materialsByService.has(Number(material.service_id)))materialsByService.set(Number(material.service_id),[]);
    materialsByService.get(Number(material.service_id)).push({
      inventory_id:Number(material.inventory_id),nama_barang:material.nama_barang,satuan:material.satuan,
      jenis:material.jenis,jumlah_pakai:Number(material.jumlah_pakai),optional:material.optional,
      additional_price:material.additional_price==null?null:Number(material.additional_price)
    })
  }
  res.json(serviceRows.map(service=>({...service,materials:materialsByService.get(Number(service.id))||[]})))
}));
app.put('/api/admin/services/:id/materials',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  if(!validInventoryId(req.params.id))return res.status(400).json({error:'ID layanan tidak valid'});
  const materials=req.body?.materials;
  if(!Array.isArray(materials)||materials.length>200)
    return res.status(400).json({error:'Daftar barang layanan tidak valid'});
  const checked=materials.map(material=>{
    if(!validInventoryId(material?.inventory_id))throw Object.assign(new Error('ID barang tidak valid'),{status:400});
    const optional=material.optional===true;
    const additionalPrice=optional?Number(material.additional_price):null;
    if(optional&&(!Number.isSafeInteger(additionalPrice)||additionalPrice<1||additionalPrice>4294967295))
      throw Object.assign(new Error('Biaya bahan opsional harus berupa harga bulat lebih besar dari nol'),{status:400});
    return{inventoryId:String(material.inventory_id),quantity:inventoryNumber(material.jumlah_pakai,'Jumlah pakai'),optional,additionalPrice}
  });
  if(checked.some(material=>material.quantity<=0)||new Set(checked.map(material=>material.inventoryId)).size!==checked.length)
    return res.status(400).json({error:'Barang harus unik dan jumlah pakai harus lebih besar dari nol'});
  await transaction(async connection=>{
    const[services]=await connection.execute('SELECT id FROM services WHERE id=? AND active=1 FOR UPDATE',[req.params.id]);
    if(!services.length)throw Object.assign(new Error('Layanan tidak ditemukan'),{status:404});
    for(const material of checked){
      const[items]=await connection.execute(
        'SELECT id,jenis FROM inventory WHERE id=? AND deleted_at IS NULL FOR UPDATE',[material.inventoryId]
      );
      if(!items.length)throw Object.assign(new Error('Salah satu barang tidak ditemukan'),{status:404});
      if(material.optional&&items[0].jenis!=='habis_pakai')
        throw Object.assign(new Error('Bahan opsional harus berupa barang habis pakai'),{status:400})
    }
    await connection.execute('DELETE FROM service_materials WHERE service_id=?',[req.params.id]);
    await connection.execute('DELETE FROM service_optional_materials WHERE service_id=?',[req.params.id]);
    for(const material of checked){
      if(material.optional){
        await connection.execute(
          'INSERT INTO service_optional_materials(service_id,inventory_id,jumlah_pakai,additional_price) VALUES(?,?,?,?)',
          [req.params.id,material.inventoryId,material.quantity,material.additionalPrice]
        )
      }else{
        await connection.execute(
          'INSERT INTO service_materials(service_id,inventory_id,jumlah_pakai) VALUES(?,?,?)',
          [req.params.id,material.inventoryId,material.quantity]
        )
      }
    }
  });
  await audit(req.user.id,'BAHAN_LAYANAN_DIUBAH','#'+req.params.id,req.ip);
  res.json({ok:true})
}));
app.post('/api/admin/services',auth,operationsAdmin,upload.single('image'),asyncRoute(async(req,res)=>{
  const service=parseService(req.body||{});
  const imagePath=await saveServiceImage(req.file);
  let result;
  try{
    const position=await row('SELECT COALESCE(MAX(sort_order),0)+1 AS next FROM services');
    result=await execute(
      'INSERT INTO services(name,description,price,discount_price,minutes,image_path,active,sort_order) VALUES(?,?,?,?,?,?,1,?)',
      [service.name,service.description,service.price,service.discount,service.minutes,imagePath,position.next]
    );
  }catch(error){
    if(imagePath)await removeServiceImage(imagePath);
    throw error
  }
  await audit(req.user.id,'LAYANAN_DITAMBAH','#'+result.insertId+' '+service.name,req.ip);
  res.status(201).json({id:result.insertId})
}));
app.put('/api/admin/services/:id',auth,operationsAdmin,upload.single('image'),asyncRoute(async(req,res)=>{
  const service=parseService(req.body||{});
  const current=await row('SELECT image_path FROM services WHERE id=? AND active=1',[req.params.id]);
  if(!current)return res.status(404).json({error:'Layanan tidak ditemukan'});
  const uploaded=await saveServiceImage(req.file);
  const clearImage=req.body.remove_image==='1';
  const imagePath=uploaded||(clearImage?null:current.image_path);
  try{
    await execute('UPDATE services SET name=?,description=?,price=?,discount_price=?,minutes=?,image_path=? WHERE id=? AND active=1',
      [service.name,service.description,service.price,service.discount,service.minutes,imagePath,req.params.id]);
  }catch(error){
    if(uploaded)await removeServiceImage(uploaded);
    throw error
  }
  if((uploaded||clearImage)&&current.image_path)await removeServiceImage(current.image_path);
  await audit(req.user.id,'LAYANAN_DIUBAH','#'+req.params.id+' '+service.name,req.ip);
  res.json({ok:true})
}));
app.put('/api/admin/services/:id/image',auth,operationsAdmin,upload.single('image'),asyncRoute(async(req,res)=>{
  if(!req.file)return res.status(400).json({error:'Pilih foto layanan terlebih dahulu'});
  const current=await row('SELECT name,image_path FROM services WHERE id=? AND active=1',[req.params.id]);
  if(!current)return res.status(404).json({error:'Layanan tidak ditemukan'});
  const imagePath=await saveServiceImage(req.file);
  try{
    await execute('UPDATE services SET image_path=? WHERE id=? AND active=1',[imagePath,req.params.id])
  }catch(error){
    await removeServiceImage(imagePath);
    throw error
  }
  if(current.image_path)await removeServiceImage(current.image_path);
  await audit(req.user.id,'FOTO_LAYANAN_DIUNGGAH','#'+req.params.id+' '+current.name,req.ip);
  res.json({ok:true,image_path:imagePath})
}));
app.delete('/api/admin/services/:id',auth,operationsAdmin,asyncRoute(async(req,res)=>{
  if(!bcrypt.compareSync(String(req.body?.password||''),req.user.pass_hash))return res.status(401).json({error:'Password admin salah'});
  const result=await execute('UPDATE services SET active=0 WHERE id=? AND active=1',[req.params.id]);
  if(!result.affectedRows)return res.status(404).json({error:'Layanan tidak ditemukan atau sudah dihapus'});
  await audit(req.user.id,'LAYANAN_DIHAPUS','#'+req.params.id,req.ip);
  res.json({ok:true})
}));
app.get('/api/admin/stats',auth,securityAdmin,asyncRoute(async(_req,res)=>{
  const counts=await rows("SELECT action,COUNT(*) AS count FROM audit_log WHERE ts>UTC_TIMESTAMP()-INTERVAL 1 DAY GROUP BY action");
  const byAction=Object.fromEntries(counts.map(item=>[item.action,Number(item.count)]));
  const users=await row('SELECT COUNT(*) AS count FROM users');
  res.json({
    'Total pengguna':Number(users.count),
    'Login gagal (24 jam)':byAction.LOGIN_GAGAL||0,
    'Akun terkunci (24 jam)':byAction.LOGIN_TERKUNCI||0,
    'Akses ditolak (24 jam)':byAction.AKSES_DITOLAK||0,
    'Indikasi penipuan (24 jam)':byAction.INDIKASI_PENIPUAN||0
  })
}));
app.get('/api/admin/users',auth,securityAdmin,asyncRoute(async(_req,res)=>{
  const users=await rows('SELECT id,name,email,role,phone_enc FROM users ORDER BY id');
  res.json(users.map(user=>({id:user.id,name:user.name,email:user.email,role:user.role,phone:decrypt(user.phone_enc),phone_cipher:user.phone_enc?user.phone_enc.slice(0,24)+'…':'Tidak tersedia'})))
}));
app.get('/api/admin/audit',auth,securityAdmin,asyncRoute(async(_req,res)=>{
  res.json(await rows('SELECT ts,user_id,action,detail,ip FROM audit_log ORDER BY id DESC LIMIT 50'))
}));
app.get('/api/admin/verify',auth,securityAdmin,asyncRoute(async(_req,res)=>{
  const log=await rows('SELECT id,ts,user_id,action,detail,prev_hash,hash FROM audit_log ORDER BY id');
  let previous='GENESIS';
  for(const entry of log){
    const timestamp=entry.ts instanceof Date?entry.ts.toISOString().slice(0,23).replace('T',' '):entry.ts;
    const expected=sha(previous+timestamp+String(entry.user_id||'')+entry.action+entry.detail);
    if(entry.prev_hash!==previous||entry.hash!==expected)return res.json({ok:false,badId:entry.id});
    previous=entry.hash
  }
  res.json({ok:true})
}));
const backupsDirectory=path.join(__dirname,'backups');
const backupTables=[
  'users','pw_history','sessions','services','bookings','inventory','service_materials',
  'service_optional_materials','booking_optional_materials','booking_inventory_usage',
  'inventory_logs','inventory_items','inventory_movements','audit_log'
];
const createDatabaseBackup=async()=>{
  fs.mkdirSync(backupsDirectory,{recursive:true});
  const filename=`salon-${Date.now()}.sql`;
  const filepath=path.join(backupsDirectory,filename);
  const dump=[];
  const connection=await pool.getConnection();
  try{
    dump.push('SET FOREIGN_KEY_CHECKS=0;');
    for(const table of backupTables){
      const[definition]=await connection.query('SHOW CREATE TABLE `'+table+'`');
      dump.push('-- '+table,definition[0]['Create Table'].replace(/^CREATE TABLE /,'CREATE TABLE IF NOT EXISTS ')+';');
      const[data]=await connection.query('SELECT * FROM `'+table+'`');
      dump.push(...data.map(record=>'INSERT INTO `'+table+'` ('+Object.keys(record).map(key=>'`'+key+'`').join(',')+') VALUES ('+
        Object.values(record).map(value=>value==null?'NULL':connection.escape(value)).join(',')+');'))
    }
    dump.push('SET FOREIGN_KEY_CHECKS=1;')
  }finally{connection.release()}
  await fs.promises.writeFile(filepath,dump.join('\n')+'\n',{flag:'wx'});
  const checksum=sha(await fs.promises.readFile(filepath));
  await fs.promises.writeFile(filepath+'.sha256',checksum);
  return{filename,checksum}
};
const splitSqlValues=source=>{
  const values=[];
  let start=0,quoted=false;
  for(let index=0;index<source.length;index++){
    const character=source[index];
    if(quoted&&character==='\\'){index++;continue}
    if(character==="'"){quoted=!quoted;continue}
    if(character===','&&!quoted){values.push(source.slice(start,index).trim());start=index+1}
  }
  if(quoted)throw new Error('Data backup berisi teks yang tidak lengkap');
  values.push(source.slice(start).trim());
  return values.map(token=>{
    if(token==='NULL')return null;
    if(/^-?\d+(?:\.\d+)?$/.test(token))return Number(token);
    if(/^X'[a-f0-9]*'$/i.test(token))return Buffer.from(token.slice(2,-1),'hex');
    if(token.length>=2&&token[0]==="'"&&token[token.length-1]==="'"){
      let value='';
      for(let index=1;index<token.length-1;index++){
        const character=token[index];
        if(character==='\\'&&index+1<token.length-1){
          const escaped=token[++index];
          value+=({0:'\0',b:'\b',n:'\n',r:'\r',t:'\t',Z:'\x1a','\\':'\\',"'":"'",'"':'"'})[escaped]??escaped
        }else if(character==="'"&&token[index+1]==="'"){value+="'";index++}
        else value+=character
      }
      return value
    }
    throw new Error('Format data backup tidak didukung')
  })
};
const parseBackupData=contents=>{
  const records=new Map(backupTables.map(table=>[table,[]]));
  for(const line of contents.split(/\r?\n/)){
    if(!line.startsWith('INSERT INTO '))continue;
    const match=/^INSERT INTO `([a-z0-9_]+)` \((.+)\) VALUES \((.*)\);$/i.exec(line);
    if(!match||!records.has(match[1]))throw new Error('Pernyataan data backup tidak valid');
    const columns=match[2].split(',').map(column=>{
      const parsed=/^`([a-z0-9_]+)`$/i.exec(column.trim());
      if(!parsed)throw new Error('Kolom backup tidak valid');
      return parsed[1]
    });
    const values=splitSqlValues(match[3]);
    if(columns.length!==values.length||new Set(columns).size!==columns.length)
      throw new Error('Kolom dan nilai pada backup tidak cocok');
    const record=Object.fromEntries(columns.map((column,index)=>[column,values[index]]));
    if(match[1]==='users'&&record.role==='admin')record.role='admin_operasional';
    if(match[1]!=='sessions')records.get(match[1]).push(record)
  }
  if(!records.get('users').length)throw new Error('Backup tidak berisi data pengguna');
  if([...records.values()].some(tableRows=>tableRows.length>100000))
    throw new Error('Backup melewati batas jumlah data yang dapat dipulihkan');
  return records
};
const loadDatabaseBackup=async file=>{
  if(typeof file!=='string'||!/^salon-\d+\.sql$/.test(file))
    throw Object.assign(new Error('Nama file backup tidak valid'),{status:400});
  const filepath=path.join(backupsDirectory,file);
  if(path.dirname(filepath)!==backupsDirectory||!fs.existsSync(filepath))
    throw Object.assign(new Error('File backup tidak ditemukan'),{status:404});
  const stat=await fs.promises.stat(filepath);
  if(stat.size>100*1024*1024)throw Object.assign(new Error('Ukuran backup melewati batas 100 MB'),{status:400});
  if(!fs.existsSync(filepath+'.sha256'))
    throw Object.assign(new Error('Checksum backup tidak tersedia'),{status:400});
  const contents=await fs.promises.readFile(filepath,'utf8');
  const expected=(await fs.promises.readFile(filepath+'.sha256','utf8')).trim().toLowerCase();
  if(!/^[a-f0-9]{64}$/.test(expected)||sha(Buffer.from(contents,'utf8'))!==expected)
    throw Object.assign(new Error('Checksum backup tidak cocok; data tidak dipulihkan'),{status:400});
  let records;
  try{records=parseBackupData(contents)}catch(error){
    throw Object.assign(error,{status:400})
  }
  return{file,records}
};
const restoreDatabaseBackup=async records=>{
  const connection=await pool.getConnection();
  try{
    await connection.query('SET FOREIGN_KEY_CHECKS=0');
    await connection.beginTransaction();
    for(const table of [...backupTables].reverse())await connection.query('DELETE FROM `'+table+'`');
    for(const table of backupTables){
      for(const record of records.get(table)){
        const columns=Object.keys(record);
        const placeholders=columns.map(()=>'?').join(',');
        await connection.execute(
          `INSERT INTO \`${table}\` (${columns.map(column=>'`'+column+'`').join(',')}) VALUES (${placeholders})`,
          columns.map(column=>record[column])
        )
      }
    }
    if(!records.get('users').some(user=>user.role==='admin_keamanan')){
      const[result]=await connection.execute(
        "INSERT INTO users(name,email,phone_enc,pass_hash,role,pw_changed) VALUES('Admin Keamanan','keamanan@teletabis.id',NULL,'$2a$10$qSN8Zxrlb7gnjQRaQdtDhe5RNV.Gl7uhET4g04fWbAW7n8uuiaDAy','admin_keamanan',?)",
        [Date.now()]
      );
      await connection.execute('INSERT INTO pw_history(user_id,hash) SELECT id,pass_hash FROM users WHERE id=?',[result.insertId])
    }
    if(!records.get('users').some(user=>user.role==='admin_operasional')){
      const[result]=await connection.execute(
        "INSERT INTO users(name,email,phone_enc,pass_hash,role,pw_changed) VALUES('Admin Operasional','admin@teletabis.id',NULL,'$2b$10$WAdm0groCKorCmVywsWbNuZywru1UDxjH2K7vls7FxpDxAYAIibuG','admin_operasional',?)",
        [Date.now()]
      );
      await connection.execute('INSERT INTO pw_history(user_id,hash) SELECT id,pass_hash FROM users WHERE id=?',[result.insertId])
    }
    await connection.commit()
  }catch(error){
    await connection.rollback();
    throw error
  }finally{
    try{await connection.query('SET FOREIGN_KEY_CHECKS=1')}
    finally{connection.release()}
  }
};
app.post('/api/admin/backup',auth,securityAdmin,asyncRoute(async(req,res)=>{
  const{filename}=await createDatabaseBackup();
  await audit(req.user.id,'BACKUP_DIBUAT',filename,req.ip);
  res.json({ok:true,filename})
}));
app.get('/api/admin/backups',auth,securityAdmin,asyncRoute(async(_req,res)=>{
  const files=fs.existsSync(backupsDirectory)?fs.readdirSync(backupsDirectory).filter(file=>file.endsWith('.sql')).sort().reverse():[];
  res.json(files.map(file=>({file,sha256:fs.existsSync(path.join(backupsDirectory,file+'.sha256'))?fs.readFileSync(path.join(backupsDirectory,file+'.sha256'),'utf8'):'Checksum tidak tersedia'})))
}));
app.post('/api/admin/restore',auth,securityAdmin,asyncRoute(async(req,res)=>{
  const file=String(req.body?.file||'');
  const backup=await loadDatabaseBackup(file);
  const safetyBackup=await createDatabaseBackup();
  await restoreDatabaseBackup(backup.records);
  const actor=await row('SELECT id FROM users WHERE id=? AND email=?',[req.user.id,req.user.email]);
  await audit(actor?.id||null,'BACKUP_DIPULIHKAN',file+'; cadangan sebelum restore: '+safetyBackup.filename,req.ip);
  res.json({ok:true,restored:file,safety_backup:safetyBackup.filename})
}));

app.use((error,_req,res,_next)=>{
  if(error instanceof multer.MulterError)return res.status(400).json({error:error.code==='LIMIT_FILE_SIZE'?'Ukuran foto maksimal 5 MB':'File foto tidak valid'});
  if(error.code==='ER_DUP_ENTRY')return res.status(409).json({error:'Data dengan nama atau kode yang sama sudah ada'});
  const status=Number(error.status)||500;
  if(status>=500)console.error(error);
  res.status(status).json({error:status>=500?'Terjadi kesalahan pada server':error.message})
});

const port=Number(process.env.PORT||3000);
pool.query('SELECT 1').then(()=>{
  return ensureServiceDescriptions()
}).then(()=>{
  return reconcileServiceImages()
}).then(()=>{
  app.listen(port,()=>console.log(`Teletabis Salon berjalan di http://localhost:${port}`))
}).catch(error=>{
  console.error('Gagal terhubung ke MySQL. Periksa service MySQL, impor database.sql, dan konfigurasi .env.',error.message);
  process.exitCode=1
});
