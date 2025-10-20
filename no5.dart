import 'dart:io';
import 'dart:math';

// Fungsi untuk menghitung total kayu yang didapat pada ketinggian X
//
int hitungTotalKayu(int batasTinggi, List<int> tinggiPohon) {
  int totalKayu = 0;
  for (int tinggi in tinggiPohon) {
    if (tinggi > batasTinggi) {
      totalKayu += (tinggi - batasTinggi);
    }
  }
  return totalKayu;
}

void main() {
  // Membaca baris pertama: N dan M
  // [cite: 579, 580]
  List<String> inputNM = stdin.readLineSync()!.split(' ');
  int n = int.parse(inputNM[0]);
  int m = int.parse(inputNM[1]);

  // Membaca baris kedua: A1, A2, ..., AN
  // [cite: 581, 582]
  List<int> tinggiPohon = [];
  List<String> inputPohon = stdin.readLineSync()!.split(' ');
  int maxTinggi = 0;
  for (int i = 0; i < n; i++) {
    int tinggi = int.parse(inputPohon[i]);
    tinggiPohon.add(tinggi);
    maxTinggi = max(maxTinggi, tinggi); // Mencari tinggi pohon maksimum
  }

  // Implementasi Binary Search
  // Kita mencari X (batasTinggi) terbesar yang memenuhi
  // hitungTotalKayu(X) >= M

  int low = 0; // Batas bawah X
  int high = maxTinggi; // Batas atas X (paling tinggi sebatas pohon tertinggi)
  int jawaban = -1; // Jawaban default jika tidak ada solusi

  while (low <= high) {
    int mid = low + ((high - low) ~/ 2); // Ini adalah kandidat X
    int kayuDidapat = hitungTotalKayu(mid, tinggiPohon);

    if (kayuDidapat >= m) {
      // Jika kayu cukup, ini adalah kandidat jawaban.
      // Kita simpan, dan coba cari X yang LEBIH TINGGI.
      jawaban = mid;
      low = mid + 1;
    } else {
      // Jika kayu tidak cukup, kita harus menurunkan X (menebang lebih rendah).
      high = mid - 1;
    }
  }

  // Tampilkan jawaban
  // [cite: 584]
  print(jawaban);
}
