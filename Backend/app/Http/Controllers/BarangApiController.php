<?php

namespace App\Http\Controllers;

use App\Models\Barang;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;

class BarangApiController extends Controller
{
    public function index(){
        $data = Barang::all();
        return response()->json(['message' => "Menampilkan data barang", 'success' => true, 'data' => $data], 200);
    }

    public function store(Request $request){
        $validator = Validator::make($request->all(),[
            'gambar' => 'required|image|mimes:jpeg,jpg,png',
            'nama_barang' => 'required',
            'merk' => 'required',
            'stok' => 'required|numeric',
            'harga' => 'required|numeric'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false], 422);
        }

        $gambar = $request->file('gambar');
        $nmgambar = "image_" . time() . '.' . $gambar->getClientOriginalExtension();
        $gambarPath = $gambar->storeAs('images',$nmgambar,'public');

        $barang = Barang::create([
            'gambar' => $gambarPath,
            'nama_barang' => $request->nama_barang,
            'merk' => $request->merk,
            'stok' => $request->stok,
            'harga' => $request->harga
        ]);

        return response()->json(['message' => "Berhasil menambahkan barang", 'success' => true, 'data' => $barang], 201);
    }

    public function show($id){
        $data = Barang::findOrFail($id);
        return response()->json(['message' => "Menampilkan barang", 'success' => true, 'data' => $data], 200);
    }

    public function update(Request $request, $id){
        $validator = Validator::make($request->all(),[
            'gambar' => 'nullable|image|mimes:jpg,jpeg,png',
            'nama_barang' => 'required',
            'merk' => 'required',
            'stok' => 'required|numeric',
            'harga' => 'required|numeric'
        ]);

        if($validator->fails()){
            return response()->json(['message' => $validator->errors()->all(), 'success' => false], 422);
        }

        $data = Barang::findOrFail($id);
        if($request->hasFile('gambar')){
            if(Storage::disk('public')->exists($data->gambar)){
                Storage::disk('public')->delete($data->gambar);
            }

            $gambar = $request->file('gambar');
            $nmgambar = "image_" . time() . '.' . $gambar->getClientOriginalExtension();
            $gambarPath = $gambar->storeAs('images',$nmgambar,'public');
        }else{
            $gambarPath = $data->gambar;
        }

        $data->update([
            'gambar' => $gambarPath,
            'nama_barang' => $request->nama_barang,
            'merk' => $request->merk,
            'stok' => $request->stok,
            'harga' => $request->harga
        ]);

        return response()->json(['message' => "Barang berhasil diupdate", 'success' => true, 'data' => $data], 200);
    }

    public function destroy($id){
        $data = Barang::findOrFail($id);
        if(Storage::disk('public')->exists($data->gambar)){
            Storage::disk('public')->delete($data->gambar);
        }

        $data->delete();
        return response()->json(['message' => "Barang telah anda hapus", 'success' => true], 200);
    }
}
