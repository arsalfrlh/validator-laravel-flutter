import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:toko/viewmodels/barang_viewmodel.dart';

class UpdateView extends StatefulWidget {
  const UpdateView({required this.barangId, super.key});
  final int barangId;

  @override
  State<UpdateView> createState() => _UpdateViewState();
}

class _UpdateViewState extends State<UpdateView> {
  final nmBarangController = TextEditingController();
  final merkController = TextEditingController();
  final stokController = TextEditingController();
  final hargaController = TextEditingController();
  String? imagePath;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    Future.microtask(()async{
      final barangVM = Provider.of<BarangViewmodel>(context, listen: false);
      await barangVM.showBarang(widget.barangId);
      nmBarangController.text = barangVM.barang?.namaBarang ?? "";
      merkController.text = barangVM.barang?.merk ?? "";
      stokController.text = barangVM.barang?.stok.toString() ?? "";
      hargaController.text = barangVM.barang?.harga.toString() ?? "";
    });
  }

  void pick()async{
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(pickedFile != null){
      setState(() {
        imagePath = pickedFile.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final barangVM = Provider.of<BarangViewmodel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        backgroundColor: const Color(0xFF00BF6D),
        foregroundColor: Colors.white,
        title: const Text("Update Barang"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              if (barangVM.errorMessage != null && barangVM.errorMessage!.isEmpty)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 16, bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        barangVM.errorMessage!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              imagePick(
                image: imagePath,
                gambar: barangVM.barang?.gambar ?? "",
                imageUploadBtnPress: pick,
              ),
              const Divider(),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    InputBarang(
                      text: "Nama Barang",
                      child: TextFormField(
                        controller: nmBarangController,
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Nama Barang tidak boleh kosong";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFF00BF6D).withOpacity(0.05),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16.0 * 1.5, vertical: 16.0),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.all(Radius.circular(50)),
                          ),
                        ),
                      ),
                    ),
                    InputBarang(
                      text: "Merk",
                      child: TextFormField(
                        controller: merkController,
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Merk tidak boleh kosong";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFF00BF6D).withOpacity(0.05),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16.0 * 1.5, vertical: 16.0),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.all(Radius.circular(50)),
                          ),
                        ),
                      ),
                    ),
                    InputBarang(
                      text: "Stok",
                      child: TextFormField(
                        controller: stokController,
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Stok tidak boleh kosong";
                          }

                          final number = int.tryParse(value);
                          if(number == null){
                            return "Stok harus berupa angka";
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFF00BF6D).withOpacity(0.05),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16.0 * 1.5, vertical: 16.0),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.all(Radius.circular(50)),
                          ),
                        ),
                      ),
                    ),
                    InputBarang(
                      text: "Harga",
                      child: TextFormField(
                        controller: hargaController,
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Harga tidak boleh kosong";
                          }

                          final number = int.tryParse(value);
                          if(number == null){
                            return "Harga harus berupa angka";
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFF00BF6D).withOpacity(0.05),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16.0 * 1.5, vertical: 16.0),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.all(Radius.circular(50)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 120,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .color!
                            .withOpacity(0.08),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                        shape: const StadiumBorder(),
                      ),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  SizedBox(
                    width: 160,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00BF6D),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                        shape: const StadiumBorder(),
                      ),
                      onPressed: barangVM.isLoading
                      ? null
                      : ()async{
                        if(_formKey.currentState!.validate()){
                          final response = await barangVM.updateBarang(widget.barangId, imagePath, nmBarangController.text, merkController.text, int.parse(stokController.text), int.parse(hargaController.text));
                          if(response) Navigator.pop(context);
                        }
                      },
                      child: barangVM.isLoading
                      ? const Center(child: CircularProgressIndicator(),)
                      : const Text("Save Update"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    );
  }
}

class imagePick extends StatelessWidget {
  const imagePick({
    super.key,
    required this.image,
    required this.imageUploadBtnPress,
    required this.gambar
  });

  final String? image;
  final String gambar;
  final VoidCallback imageUploadBtnPress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(vertical: 16.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color:
              Theme.of(context).textTheme.bodyLarge!.color!.withOpacity(0.08),
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            radius: 50,
            child: image != null
            ? Image.file(File(image!), fit: BoxFit.cover, width: 80, height: 80, errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image, size: 80,),)
            : Image.network("http://192.168.0.111:8000/storage/$gambar", fit: BoxFit.cover, width: 80, height: 80, errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image, size: 80,),),
          ),
          InkWell(
            onTap: imageUploadBtnPress,
            child: CircleAvatar(
              radius: 13,
              backgroundColor: Theme.of(context).primaryColor,
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 20,
              ),
            ),
          )
        ],
      ),
    );
  }
}

class InputBarang extends StatelessWidget {
  const InputBarang({
    super.key,
    required this.text,
    required this.child,
  });

  final String text;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0 / 2),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(text),
          ),
          Expanded(
            flex: 3,
            child: child,
          ),
        ],
      ),
    );
  }
}
