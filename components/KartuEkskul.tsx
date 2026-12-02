'use client';

import {Ekskul} from '@/lib/data';
import {useStore} from '@/lib/store';

export default function KartuEkskul({e}:{e:Ekskul}) {
  const {toggleFav,fav}=useStore();
  const isFav=fav.includes(e.id);
  const kuota=Math.max(0,e.kuota);
  const terdaftar=Math.max(0,e.terdaftar);
  const sisa=Math.max(0,kuota-terdaftar);
  const persen=kuota===0 ? 0 : Math.min(100,Math.round(terdaftar/kuota*100));

  return (
    <div className='card' style={{padding:16}}>
      <div style={{fontSize:48,textAlign:'center'}}>{e.emoji}</div>
      <a href={'/ekskul/'+e.id}><b style={{fontSize:18}}>{e.nama}</b></a>
      <div style={{opacity:.7,fontSize:13}}>{e.kategori} • {e.pembina} • {e.jadwal}</div>
      <p style={{opacity:.8,fontSize:14,marginTop:6}}>{e.deskripsi}</p>
      <div
        role='progressbar'
        aria-label={`Kapasitas ${e.nama}`}
        aria-valuemin={0}
        aria-valuemax={100}
        aria-valuenow={persen}
        style={{background:'#0F172A',height:8,borderRadius:999,marginTop:10,overflow:'hidden'}}
      >
        <div style={{width:`${persen}%`,height:'100%',background:'#A3E635'}} />
      </div>
      <div style={{display:'flex',justifyContent:'space-between',fontSize:12,opacity:.8,marginTop:4}}>
        <span>{terdaftar}/{kuota} terdaftar</span>
        <span>Sisa {sisa}</span>
      </div>
      <div style={{display:'flex',gap:6,marginTop:12}}>
        <button
          type='button'
          onClick={()=>toggleFav(e.id)}
          aria-label={isFav ? `Hapus ${e.nama} dari favorit` : `Tambah ${e.nama} ke favorit`}
          aria-pressed={isFav}
          title={isFav ? 'Hapus dari favorit' : 'Tambah ke favorit'}
          style={{background:isFav?'#F43F5E':'#1E293B',padding:'8px 12px',borderRadius:10}}
        >
          {isFav?'❤️':'🤍'}
        </button>
        <a href={'/ekskul/'+e.id} className='btn' style={{flex:1,textAlign:'center'}}>Lihat Detail</a>
      </div>
    </div>
  );
}