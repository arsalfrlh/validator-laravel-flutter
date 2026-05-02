import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toko/models/barang.dart';
import 'package:toko/viewmodels/barang_viewmodel.dart';
import 'package:toko/views/tambah_view.dart';
import 'package:toko/views/update_view.dart';

class BarangView extends StatefulWidget {
  const BarangView({super.key});

  @override
  State<BarangView> createState() => _BarangViewState();
}

class _BarangViewState extends State<BarangView> {
  @override
  void initState() {
    super.initState();
    Future.microtask((){
      final barangVM = Provider.of<BarangViewmodel>(context, listen: false);
      barangVM.fetchBarang();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final barangVM = Provider.of<BarangViewmodel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Daftar Barang"),
      ),
      body: barangVM.isLoading
      ? Center(child: CircularProgressIndicator(),)
      : SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<BarangViewmodel>( //bisa pakai consumer
            builder: (context, vm, child) {
              return GridView.builder(
                itemCount: vm.barangList.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  childAspectRatio: 0.7,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 16,
                ),
                itemBuilder: (context, index) => ProductCard(
                  barang: vm.barangList[index],
                  onPress: () {},
                  onUpdate: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateView(barangId: vm.barangList[index].id)));
                  },
                  onDelete: () {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.warning,
                      animType: AnimType.bottomSlide,
                      title: "Hapus Barang",
                      desc: "Apakah anda yakin?",
                      btnOkOnPress: (){
                        vm.deleteBarang(vm.barangList[index].id);
                      },
                      btnOkColor: Colors.orange,
                      btnCancelOnPress: (){},
                      btnCancelColor: Colors.grey
                    ).show();
                  },
                ),
              );
            },
          )
        ),
      ),
      floatingActionButton: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: 60,
          height: 60,
          color: Colors.green,
          child: Center(
            child: IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => TambahView()));
            }, icon: Icon(Icons.add, size: 40, color: Colors.white,)),
          ),
        ),
      )
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    Key? key,
    this.width = 140,
    this.aspectRetio = 1.02,
    required this.barang,
    required this.onPress,
    required this.onUpdate,
    required this.onDelete
  }) : super(key: key);

  final double width, aspectRetio;
  final Barang barang;
  final VoidCallback onPress, onUpdate, onDelete;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: GestureDetector(
        onTap: onPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.02,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF979797).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.network("http://192.168.0.111:8000/storage/${barang.gambar}", fit: BoxFit.cover, width: 80, height: 80, errorBuilder:(context, error, stackTrace) => Icon(Icons.broken_image, size: 80,),),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              barang.namaBarang,
              style: Theme.of(context).textTheme.bodyMedium,
              maxLines: 2,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Rp: ${barang.harga}",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFF7643),
                  ),
                ),
                Row(
                  children: [
                    IconButton(onPressed: onUpdate, icon: Icon(Icons.edit)),
                    IconButton(onPressed: onDelete, icon: Icon(Icons.delete)),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}