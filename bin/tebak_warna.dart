import 'dart:io';
import 'dart:math';


void main(){
  List<String> warna = ["hijau", "hitam", "biru", "coklat", "ungu"];

  List<String> target = List.from(warna);
  target.shuffle(Random());

  bool selesai = false;

  print("====================== Game Tebak Warna ====================");
  print("pilihan warna : $warna");

  while (!selesai) {
    print("\nmasukkan ${warna.length} warna pisahkan dengan koma(,) :");
    String input = stdin.readLineSync()!;
    List<String> tebakan = input.split(",");
    
    for (int i=0 ; i < tebakan.length ; i++){
      tebakan[i] = tebakan[i].trim().toLowerCase();
    }
    if (tebakan.length != warna.length){
      print("Jumlah warna harus ${warna.length} warna");

    } else {
      bool valid = true;

      for (int i=0; i<tebakan.length; i++){
        if (!warna.contains(tebakan[i])){
          valid = false;
        }
      }

      if (!valid) {
        print("terdapat warna yang tidak valid");
      } else {
        int posisiBenar = 0;

        for (int i=0 ; i < warna.length; i++){
          if (tebakan[i] == target[i].toLowerCase()){
            posisiBenar++;
          }
        }

        print("$posisiBenar warna pada posisi benar");

        if (posisiBenar == warna.length){
          selesai = true;
          print("============================== Game selesai, Selamat mwehehe ====================");
        } else {
          print("silahkan coba lagi");
        }
      }
    }
  }
  print("Urutan Yang Benar : $target");
}



