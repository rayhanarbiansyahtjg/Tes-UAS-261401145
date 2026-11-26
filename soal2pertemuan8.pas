program Soal2;
uses crt;

var
  nilai: array[1..50] of integer;
  N, i, tertinggi, terendah, indeksTinggi, indeksRendah, total: integer;
  rataRata: real;

begin
  clrscr;
  write('Masukkan jumlah peserta: ');
  readln(N);

  total := 0;

  for i := 1 to N do
  begin
    write('Masukkan nilai peserta ke-', i, ': ');
    readln(nilai[i]);
    total := total + nilai[i];
  end;

  tertinggi := nilai[1];
  terendah := nilai[1];
  indeksTinggi := 1;
  indeksRendah := 1;

  for i := 1 to N do
  begin
    if nilai[i] > tertinggi then
    begin
      tertinggi := nilai[i];
      indeksTinggi := i;
    end;

    if nilai[i] < terendah then
    begin
      terendah := nilai[i];
      indeksRendah := i;
    end;
  end;

  rataRata := total / N;

  writeln;
  writeln('Nilai tertinggi: ', tertinggi, ' pada indeks ', indeksTinggi);
  writeln('Nilai terendah: ', terendah, ' pada indeks ', indeksRendah);
  writeln('Rata-rata nilai: ', rataRata:0:2);
  writeln('Indeks peserta di atas rata-rata:');

  for i := 1 to N do
  begin
    if nilai[i] > rataRata then
      writeln('Indeks ', i, ' (nilai ', nilai[i], ')');
  end;

  readln;
end.