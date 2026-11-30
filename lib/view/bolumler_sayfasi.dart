import 'package:flutter/material.dart';

class BolumlerSayfasi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: buildBody(),

      floatingActionButton: _buildBolumEkleFab(context),
    );
  }

  //---------------------------------------------------------------------------
  AppBar appBar() {
    return AppBar(title: Text(_kitap.isim));
  }

  Widget buildBody() {
    // init Stata kullanmıyoruz FutureBuilder Kullanıyoruz.
    // FuturBuilder ile  //future içindeki fonsiyon çalışır daha sora // buildere yazılan fonlsiyon çalışır. yani
    // _tumBolumlariGetir fonksiyonu ile Bolumları sqflite den çeker sonra bulder: deki  _buildListView ile ekranı çizer.
    return FutureBuilder(future: _tumBolumleriGetir(), builder: _buildListView);
  }

  Widget _buildListView(BuildContext context, AsyncSnapshot<void> snapShot) {
    // Veri yükleniyor mu kontrolü
    if (snapShot.connectionState == ConnectionState.waiting) {
      return Center(child: CircularProgressIndicator());
    }

    if (_bolumler.isEmpty) {
      return Center(child: Text("Henüz Bolum eklenmemiş."));
    }

    return ListView.builder(
      itemCount: _bolumler.length,
      itemBuilder: _buildListItem,
    );
  }

  Widget _buildListItem(BuildContext context, int index) {
    return ListTile(
      leading: CircleAvatar(child: Text(_bolumler[index].id.toString())),
      title: Text(_bolumler[index].baslik.toString()),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.edit_outlined),
            onPressed: () {
              _BolumGuncelle(context, index);
            },
          ),
          IconButton(
            onPressed: () {
              _BolumSil(index);
            },
            icon: Icon(Icons.delete, color: Colors.black),
          ),
        ],
      ),
      onTap: () {
        _bolumDetaySayfasiniAc(context, index);
      },
    );
  }

  Widget _buildBolumEkleFab(BuildContext context) {
    return FloatingActionButton(
      child: Icon(Icons.add),
      onPressed: () {
        _BolumEkle(context);
      },
    );
  }
}
