void main() {
  List<Map<String, dynamic>> riwayat = [];
  
  // Simulasi beberapa input
  hitungBMI(170, 65, riwayat);
  hitungBMI(165, 75, riwayat);
  hitungBMI(180, 85, riwayat);
  
  tampilkanRiwayat(riwayat);
}

void hitungBMI(double tinggiCm, double beratKg, List<Map<String, dynamic>> riwayat) {

  if (tinggiCm <= 0 || beratKg <= 0) {
    print('Error: Tinggi dan berat badan tidak valid (harus lebih dari 0).');
    return; 
  }

  // Konversi tinggi dari cm ke m
  double tinggiM = tinggiCm / 100;
  
  // Hitung BMI
  double bmi = beratKg / (tinggiM * tinggiM);
  
  // Tentukan kategori menggunakan percabangan
  String kategori;
  if (bmi < 18.5) {
    kategori = "Kurus";
  } else if (bmi < 25) {
    kategori = "Normal";
  } else if (bmi < 30) {
    kategori = "Gemuk";
  } else {
    kategori = "Obesitas";
  }
  
  // Simpan hasil ke riwayat
  riwayat.add({
    'tinggi': tinggiCm,
    'berat': beratKg,
    'bmi': bmi,
    'kategori': kategori
  });
}

void tampilkanRiwayat(List<Map<String, dynamic>> riwayat) {
  print('\n--- Riwayat Perhitungan BMI ---');
  
  for (var data in riwayat) {
    print('Tinggi: ${data['tinggi']} cm, Berat: ${data['berat']} kg');
    print('Hasil BMI: ${data['bmi'].toStringAsFixed(1)}');
    print('Kategori: ${data['kategori']}');
    print('-------------------------------');
  }
}
