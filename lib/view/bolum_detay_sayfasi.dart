import 'package:flutter/material.dart';
import 'package:yazar/model/bolum.dart';
import 'package:yazar/yerel_veri_tabani.dart';

class BolumDetaySayfasi extends StatelessWidget {
  TextEditingController _icerikController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Text(_bolum.baslik),
      actions: [IconButton(onPressed: _icerigiKaydet, icon: Icon(Icons.save))],
    );
  }

  Widget _buildBody() {
    _icerikController.text = _bolum.icerik;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _icerikController,
        maxLines: 1000,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
