import 'package:flutter/material.dart';
import 'package:yazar/model/bolum.dart';
import 'package:yazar/model/kitap.dart';
import 'package:yazar/view/bolum_detay_sayfasi.dart';
import 'package:yazar/yerel_veri_tabani.dart';

class BolumlerVievModel {
  YerelVeriTabani _yerelVeriTabani = YerelVeriTabani();
  List<Bolum> _bolumler = [];
  final Kitap _kitap;
  BolumlerVievModel(this._kitap);

  void _BolumEkle(BuildContext context) async {
    String? BolumBasligi = await _pencereAc(context);
    int? kitapId = _kitap.id;
    if (BolumBasligi != null && kitapId != null) {
      Bolum yeniBolum = Bolum(kitapId, BolumBasligi);
      int? BolumIdsi = await _yerelVeriTabani.createBolum(yeniBolum);
      print("Bolum id si : $BolumIdsi");
      if (BolumIdsi != null) {
        // setState(() {});
      }
    }
  }

  Future<void> _tumBolumleriGetir() async {
    int? kitapId = _kitap.id;
    if (kitapId != null) {
      _bolumler = await _yerelVeriTabani.readTumBolumler(kitapId);
    }

    for (var element in _bolumler) {
      print(element.baslik);
    }
  }

  void _BolumGuncelle(BuildContext context, int index) async {
    String? yeniBolumBasligi = await _pencereAc(context);
    if (yeniBolumBasligi != null) {
      Bolum bolum = _bolumler[index];
      bolum.baslik = yeniBolumBasligi;
      int guncellenenSatirSayisi = await _yerelVeriTabani.updateBolum(bolum);
      if (guncellenenSatirSayisi > 0) {
        //  setState(() {});
      }
    }
  }

  void _BolumSil(int index) async {
    Bolum bolum = _bolumler[index];

    int silinenSatirSayisi = await _yerelVeriTabani.deleteBolum(bolum);
    if (silinenSatirSayisi > 0) {
      //setState(() {});
    }
  }

  Future<String?> _pencereAc(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (context) {
        String? sonuc;
        return AlertDialog(
          title: Text('Bölüm Adını Giriniz'),
          content: TextField(
            onChanged: (value) {
              sonuc = value;
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('İptal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, sonuc);
              },
              child: Text('Onayla'),
            ),
          ],
        );
      },
    );
  }

  void _bolumDetaySayfasiniAc(BuildContext context, int index) {
    MaterialPageRoute sayfaYolu = MaterialPageRoute(
      builder: (context) {
        return BolumDetaySayfasi();
      },
    );
    Navigator.push(context, sayfaYolu);
  }
}
