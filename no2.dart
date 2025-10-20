class RekeningBank {
  double _saldo = 0;
  void setor(double jumlah) {
    _saldo += jumlah;
  }

  void tarik(double jumlah) {
    if (_saldo >= jumlah) {
      _saldo -= jumlah;
    } else {
      print("Saldo tidak cukup!");
    }
  }

  double get saldo => _saldo;
}

void main() {
  var r = RekeningBank();
  double setoran;
  setoran = -1000;
  if (setoran <= 0) {
    print("Setoran berupa nilai negatif");
  }
  r.setor(setoran);
  print("Saldo: ${r.saldo}");
  r.tarik(500);
  print("Saldo: ${r.saldo}");
}
