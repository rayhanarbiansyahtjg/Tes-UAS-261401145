program soal1;
uses crt;

var
  N, kategori, i, total: integer;

  begin
    clrscr;

    repeat
    write('masukkan batas N (1-100)');
    readln(N);

    if (N <= 0) or (N > 100) then
    writeln('input tidak valid! masukkan N antara 1 - 100.'); 
    until(N >= 1) and (N <= 100);

    writeln('Pilih kategori:');
    writeln('1. Ganjil');
    writeln('2. Genap');
    write('Pilihan: ');
    readln(kategori);

    total := 0;
    i := 1;

    while i <= N do
    begin
    if (kategori = 1) and (i mod 2 = 0)
    then 
        begin
        i := i + 1;
        continue;
    end;

    if (kategori = 2) and (i mod 2 <> 0) then 
    begin
    i := i + 1;
    continue;
    end;

    if i mod 5 = 0 then
    begin  
    i := i + 1;
    continue;
    end;

    write (i,' ');
    total := total + i;
    i := i + 1;
    end;

    writeln;
    writeln('Total penjumlahan: ', total);  
    readln;
end.
