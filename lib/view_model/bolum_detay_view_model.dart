import 'package:yazar/model/bolum.dart';
import 'package:yazar/yerel_veri_tabani.dart';

class BolumDetayViewModel {
  final Bolum _bolum;
  BolumDetayViewModel(this._bolum);
  YerelVeriTabani _yerelVeriTabani = YerelVeriTabani();

  void _icerigiKaydet(String icerik) async {
    _bolum.icerik = icerik;
    await _yerelVeriTabani.updateBolum(_bolum);
  }
}
