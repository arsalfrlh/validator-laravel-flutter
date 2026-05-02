import 'package:dio/dio.dart';
import 'package:toko/models/barang.dart';

class ApiService {
  final dio = Dio(BaseOptions(
    baseUrl: "http://192.168.0.111:8000/api",
    sendTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20)
  ));

  Future<List<Barang>> getAllBarang()async{
    try{
      final response = await dio.get("/barang");
      return (response.data['data'] as List).map((item) => Barang.fromJson(item)).toList();
    }on DioException catch(e){
      throw Exception(e.response);
    }
  }

  Future<Barang> showBarang(int barangId)async{
    try{
      final response = await dio.get("/barang/$barangId");
      return Barang.fromJson(response.data['data']);
    }on DioException catch(e){
      throw Exception(e.response);
    }
  }

  Future<Map<String, dynamic>> addBarang(Barang barang)async{
    try{
      final imageFile = await MultipartFile.fromFile(barang.gambar!);
      final request = FormData.fromMap({
        "gambar": imageFile,
        "nama_barang": barang.namaBarang,
        "merk": barang.merk,
        "stok": barang.stok,
        "harga": barang.harga
      });

      final response = await dio.post("/barang", data: request);
      return response.data;
    }on DioException catch(e){
      return{
        "success": false,
        "message": e.response?.data['message'] ?? e.error.toString()
      };
    }
  }

  Future<Map<String, dynamic>> updateBarang(Barang barang)async{
    try{
      MultipartFile? imagePath;
      if(barang.gambar != null){
        imagePath = await MultipartFile.fromFile(barang.gambar!);
      }

      final request = FormData.fromMap({
        if(imagePath != null)
        "gambar": imagePath,
        "nama_barang": barang.namaBarang,
        "merk": barang.merk,
        "stok": barang.stok,
        "harga": barang.harga,
        "_method": "PUT"
      });

      final response = await dio.post("/barang/${barang.id}", data: request);
      return response.data;
    }on DioException catch(e){
      return{
        "success": false,
        "message": e.response?.data['message'] ?? e.error.toString()
      };
    }
  }

  Future<void> deleteBarang(int barangId)async{
    try{
      await dio.delete("/barang/$barangId");
    }on DioException catch(e){
      throw Exception(e.response);
    }
  }
}
