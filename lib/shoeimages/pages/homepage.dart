import 'package:flutter/material.dart';
import 'package:new_ecommerce_app/components/bottom_nav_bar.dart';
import 'package:new_ecommerce_app/shoeimages/pages/cart_page.dart';
import 'package:new_ecommerce_app/shoeimages/pages/shop_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _Homepage();
}

class _Homepage extends State<Homepage> {

  int _selectedIndex= 0;

  void navigateBottomBar(int index){
    setState(() {
      _selectedIndex=index;
    });
  }

  final List<Widget> _pages=[

    const ShopPage(),

    const CartPage(),
  ];




  @override
  Widget build(BuildContext context) {
    return  Scaffold( 
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navigateBottomBar(index),
      ),
      body: _pages[_selectedIndex],
      appBar: AppBar(
        leading: Builder(
          builder:(context)=> IconButton(icon: Icon(Icons.menu),
          onPressed: (){
            Scaffold.of(context).openDrawer();
          },),
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [
            DrawerHeader(child: Image.asset('lib/shoeimages/pumalogo.png',
           )),

          const  Padding(padding: EdgeInsets.only(left: 24.0),
           child: ListTile(
            leading: Icon(Icons.home,color: Colors.black),
            title: Text('Home', style: TextStyle(color: Colors.black),),
           ),),

           const  Padding(padding: EdgeInsets.only(left: 24.0),
           child: ListTile(
            leading: Icon(Icons.info,color: Colors.black),
            title: Text('info', style: TextStyle(color: Colors.black),),
           ),),

           const  Padding(padding: EdgeInsets.only(left: 24.0),
           child: ListTile(
            leading: Icon(Icons.account_box,color: Colors.black),
            title: Text('account', style: TextStyle(color: Colors.black),),
           ),)
          ],
        ),
      ),
     );
        
  }
}