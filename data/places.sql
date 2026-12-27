CREATE TABLE places (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  hanja TEXT,
  category TEXT,
  lat REAL NOT NULL,
  lng REAL NOT NULL,
  description TEXT
);

INSERT INTO places (name, hanja, category, lat, lng, description) VALUES
  ('경복궁', '景福宮', '궁궐', 37.5799, 126.9768, ''),
  ('창덕궁', '昌德宮', '궁궐', 37.5794, 126.9911, ''),
  ('광화문', '光化門', '성문', 37.5759, 126.9768, ''),
  ('숭례문', '崇禮門', '성문', 37.5600, 126.9754, ''),
  ('흥인지문', '興仁之門', '성문', 37.5713, 127.0090, ''),
  ('북악산', '北岳山', '산', 37.5930, 126.9738, ''),
  ('인왕산', '仁王山', '산', 37.5850, 126.9579, ''),
  ('남산', '木覓山', '산', 37.5522, 126.9880, '');