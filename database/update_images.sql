-- Add photos to the existing example tours; do not change custom photos.
UPDATE tours SET image = 'img/dubai.jpg' WHERE name IN ('Дубай', 'Dubai') AND image IN ('', 'img/dubai-backup.png');
UPDATE tours SET image = 'img/miami.jpg' WHERE name IN ('Майами', 'Miami') AND image IN ('', 'img/miami-backup.png');
UPDATE tours SET image = 'img/kolsai.jpg' WHERE name IN ('Кольсайские озёра', 'Kolsai Lakes') AND image = '';
UPDATE tours SET image = 'img/charyn.jpg' WHERE name IN ('Чарынский каньон', 'Charyn Canyon') AND image = '';
UPDATE tours SET image = 'img/astana.jpg' WHERE name IN ('Астана', 'Astana') AND image = '';
UPDATE tours SET image = 'img/altyn-emel.jpg' WHERE name IN ('Алтын-Эмель', 'Altyn-Emel') AND image = '';
UPDATE tours SET image = 'img/burabay.jpg' WHERE name IN ('Бурабай', 'Burabay') AND image = '';
UPDATE tours SET image = 'img/aktau.jpg' WHERE name IN ('Актау', 'Aktau') AND image = '';
