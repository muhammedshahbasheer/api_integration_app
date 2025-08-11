import 'package:api_integration_app/controller/provider.dart';
import 'package:api_integration_app/widget/productwidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Userscreen extends StatefulWidget {
  const Userscreen({super.key});

  @override
  State<Userscreen> createState() => _UserscreenState();
}

class _UserscreenState extends State<Userscreen> {
  @override
  void initState() {
    super.initState();
    final provider = Provider.of<Productprovider>(context, listen: false);
    Future.microtask(() async {
      await provider.fetchproduct();
    });
  }

  @override
  TextEditingController searchdata = TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueGrey,
        title: Text("api product app"),
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),

      body: Provider.of<Productprovider>(context).loading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: searchdata,
                      onChanged: (searchdat) {
                        Provider.of<Productprovider>(
                          context,
                          listen: false,
                        ).searchedproduct(searchdat);
                      },
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 3 / 4,
                      mainAxisSpacing: 2,
                      crossAxisSpacing: 2,
                    ),
                    itemCount: Provider.of<Productprovider>(
                      context,
                    ).productlist.length,
                    itemBuilder: (context, index) => Gridwidget(
                      product: Provider.of<Productprovider>(
                        context,
                      ).productlist[index],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
