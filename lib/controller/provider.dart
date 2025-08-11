import 'package:api_integration_app/model/jsonmodel.dart';
import 'package:api_integration_app/service/services.dart';
import 'package:flutter/material.dart';

class Productprovider extends ChangeNotifier{
  final api=Apiservice();
  List<Product>_productlist=[];
  List<Product>_searchedlist=[];
  bool _loading=false;
  bool get loading=>_loading;
  List get productlist=>_searchedlist;
  Future<void>fetchproduct()async{
    _loading=true;
    notifyListeners();
    try{_productlist=await api.fetchproducts();_searchedlist=_productlist;}
    catch(e){print('$e');}_loading=false;notifyListeners();
  }
  void searchedproduct(String query){
    if(query.isEmpty){
      _searchedlist=_productlist;
    }else{
      _searchedlist=_productlist.where((p)=>p.title.toLowerCase().contains(query.toLowerCase())).toList();
    }
    notifyListeners();
  }
  
}