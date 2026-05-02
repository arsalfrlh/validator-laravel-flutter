import 'package:flutter/material.dart';
import 'package:toko/models/barang.dart';
import 'package:toko/services/api_service.dart';

class BarangViewmodel extends ChangeNotifier {
  final _apiService = ApiService();
  bool isLoading = false;
  String? errorMessage;
  List<Barang> barangList = [];
  Barang? barang;

  Future<void> fetchBarang() async {
    isLoading = true;
    notifyListeners();
    barangList = await _apiService.getAllBarang();
    isLoading = false;
    notifyListeners();
  }

  Future<void> showBarang(int barangId)async{
    isLoading = true;
    notifyListeners();
    barang = await _apiService.showBarang(barangId);
    isLoading = false;
    notifyListeners();
  }

  Future<bool> addBarang(String gambar, String nmBarang, String merk, int stok, int harga)async{
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    final newBarang = Barang(
      id: 0,
      gambar: gambar,
      namaBarang: nmBarang,
      merk: merk,
      stok: stok,
      harga: harga,
    );
    final response = await _apiService.addBarang(newBarang);
    if(response['success'] == true){
      barangList.add(Barang.fromJson(response['data']));
    }else{
      errorMessage = response['message'];
    }
    isLoading = false;
    notifyListeners();
    return(response['success'] as bool);
  }

  Future<bool> updateBarang(int barangId, String? gambar, String nmBarang, String merk, int stok, int harga)async{
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    final updateBarang = Barang(
      id: barangId,
      gambar: gambar,
      namaBarang: nmBarang,
      merk: merk,
      stok: stok,
      harga: harga
    );
    final response = await _apiService.updateBarang(updateBarang);
    if(response['success'] == true){
      final barang = Barang.fromJson(response['data']);
      final index = barangList.indexWhere((b) => b.id == barang.id);
      barangList[index] = barang;
    }else{
      errorMessage = response['message'];
    }
    isLoading = false;
    notifyListeners();
    return(response['success'] as bool);
  }

  Future<void> deleteBarang(int barangId)async{
    await _apiService.deleteBarang(barangId);
    barangList.removeWhere((b) => b.id == barangId);
    notifyListeners();
  }
}
