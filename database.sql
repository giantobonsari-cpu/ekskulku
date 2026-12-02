-- Ekskulku database.sql
create table if not exists kategori (id bigint generated always as identity primary key, nama text unique not null);
create table if not exists ekskul (id bigint generated always as identity primary key, nama text not null, kategori text not null, pembina text not null, jadwal text not null, lokasi text not null, kuota int not null, terdaftar int default 0, deskripsi text, emoji text);
create table if not exists pendaftaran (id bigint generated always as identity primary key, kode text unique not null, nama_siswa text not null, kelas text not null, ekskul_id bigint references ekskul(id), status text default 'menunggu', dibuat timestamptz default now());
alter table kategori enable row level security; alter table ekskul enable row level security; alter table pendaftaran enable row level security;
create policy "baca publik" on kategori for select using(true);
create policy "ekskul baca publik" on ekskul for select using(true);
insert into kategori(nama) values ('Olahraga'),('Seni'),('Akademik'),('Teknologi') on conflict do nothing;
insert into ekskul(nama,kategori,pembina,jadwal,lokasi,kuota,terdaftar,deskripsi,emoji) values
('Futsal','Olahraga','Pak Budi','Senin & Kamis 15:30','Lapangan Utama',30,22,'Latihan futsal teknik dasar sampai taktik tim.','⚽'),
('Basket','Olahraga','Bu Sari','Selasa & Jumat 15:30','Lapangan Basket',25,18,'Belajar dribble, shooting, dan kerja tim.','🏀'),
('Pramuka','Akademik','Pak Andi','Sabtu 07:30','Aula Sekolah',40,35,'Kemandirian, tali temali, dan kepemimpinan.','🏕️'),
('Paskibra','Akademik','Bu Dewi','Rabu & Jumat 15:00','Lapangan Upacara',20,15,'Latihan baris berbaris & pengibaran bendera.','🇮🇩'),
('Tari Tradisional','Seni','Bu Rina','Senin & Rabu 15:30','Ruang Seni',20,12,'Tari daerah dan tari kreasi baru.','💃'),
('Band Sekolah','Seni','Pak Joko','Kamis 15:30','Ruang Musik',15,10,'Belajar gitar, drum, bass, vokal.','🎸'),
('Paduan Suara','Seni','Bu Lina','Selasa 15:30','Ruang Musik',30,20,'Latihan vokal dan harmoni.','🎤'),
('Robotik','Teknologi','Pak Eko','Jumat 14:00','Lab Komputer','18',14,'Rakit robot Arduino & lomba robotik.','🤖'),
('Coding Club','Teknologi','Bu Maya','Senin 15:30','Lab Komputer 2',25,19,'Belajar web, game, dan AI dasar.','💻'),
('Fotografi','Seni','Pak Fajar','Sabtu 09:00','Ruang OSIS',15,8,'Teknik foto, editing, dan pameran.','📷');
