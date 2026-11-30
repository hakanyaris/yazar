import 'package:flutter/material.dart';
import 'package:yazar/sabitler.dart';

class KitaplarSayfasi extends StatelessWidget {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tumKategoriler.addAll(Sabitler.kategoriler.keys);
    _scrollController.addListener(
      _kaydirmaKontrol,
    ); //Yani, kullanıcı ekranı her kaydırdığında _scrollController bunu algılayacak ve _kaydirmaKontrol isimli fonksiyonu tetikleyecektir.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: buildBody(),

      floatingActionButton: _buildKitapEkleFab(context),
    );
  }

  //---------------------------------------------------------------------------
  AppBar appBar() {
    return AppBar(
      title: Text('KİTAPLAR SAYFASI'),
      actions: [
        IconButton(
          onPressed: () {
            _seciliKitapSil();
          },
          icon: Icon(Icons.delete, color: Colors.black),
        ),
      ],
    );
  }

  Widget buildBody() {
    // init Stata kullanmıyoruz FutureBuilder Kullanıyoruz.
    // FuturBuilder ile  //future içindeki fonsiyon çalışır daha sora // buildere yazılan fonlsiyon çalışır. yani
    // _tumKitaplariGetir fonksiyonu ile kitapları sqflite den çeker sonra bulder: deki  _buildListView ile ekranı çizer.
    return FutureBuilder(future: _ilkKitaplariGetir(), builder: _buildListView);
  }

  Widget _buildListView(BuildContext context, AsyncSnapshot<void> snapShot) {
    // Veri yükleniyor mu kontrolü

    return Column(
      children: [
        _buildKategoriFiltresi(),
        Expanded(
          child: ListView.builder(
            itemCount: _kitaplar.length,
            itemBuilder: _buildListItem,
            controller: _scrollController,
          ),
        ),
      ],
    );
  }

  Widget _buildKategoriFiltresi() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text("Kategori"),
        DropdownButton<int>(
          value: _secilenKategori,
          items: _tumKategoriler.map((kategoriId) {
            return DropdownMenuItem<int>(
              child: Text(
                kategoriId == -1
                    ? "Hepsi"
                    : Sabitler.kategoriler[kategoriId] ?? "",
              ),
              value: kategoriId,
            );
          }).toList(),
          onChanged: (int? yeniDeger) {
            setState(() {
              if (yeniDeger != null)
                // ÖNEMLİ setState yapsak bile sayfa yenilenmediğini görüyüroz çünkü AlertDialog builderi(contexi) ana sayfanın
                //contexinden farklı ve Alert dielogun bulderini güncellemek için AletDialog içinde Content parametresinde
                // StatefullBuilder() Kullanıyoruz
                setState(() {
                  _secilenKategori = yeniDeger;
                });
            });
          },
        ),
      ],
    );
  }

  Widget _buildListItem(BuildContext context, int index) {
    return ListTile(
      leading: CircleAvatar(child: Text(_kitaplar[index].id.toString())),
      title: Text(_kitaplar[index].isim.toString()),
      subtitle: Text(Sabitler.kategoriler[_kitaplar[index].kategori] ?? " "),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.edit_outlined),
            onPressed: () {
              _kitapGuncelle(context, index);
            },
          ),
          IconButton(
            onPressed: () {
              _kitapSil(index);
            },
            icon: Icon(Icons.delete, color: Colors.black),
          ),
          Checkbox(
            value: _seciliKitapIdleri.contains(_kitaplar[index].id),
            onChanged: (bool? yeniDeger) {
              if (yeniDeger != null) {
                int? kitapId = _kitaplar[index].id;
                if (kitapId != null) {
                  //yeniDeger true ise seçili kitaplar listesine ekle false ise seçili kitaplar listesinden sil
                  setState(() {
                    if (yeniDeger) {
                      _seciliKitapIdleri.add(kitapId);
                    } else {
                      _seciliKitapIdleri.remove(kitapId);
                    }
                  });
                }
              }
            },
          ),
        ],
      ),
      onTap: () {
        _bolumlerSayfasiniAc(context, index);
      },
    );
  }

  Widget _buildKitapEkleFab(BuildContext context) {
    return FloatingActionButton(
      child: Icon(Icons.add),
      onPressed: () {
        _kitapEkle(context);
      },
    );
  }
}
