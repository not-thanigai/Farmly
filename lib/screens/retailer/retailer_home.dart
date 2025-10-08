// ignore_for_file: prefer_const_constructors

import 'package:farmly/components/offers_carousel.dart';
import 'package:farmly/components/crop_card.dart';
import 'package:farmly/models/crop.dart';
import 'package:farmly/screens/retailer/components/categories.dart';
import 'package:farmly/screens/retailer/components/filterdialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RetailerHome extends StatelessWidget {
  RetailerHome({super.key});
  final List<Crop> crops = [
    Crop(name: 'Tomato', imageUrl: "https://media.istockphoto.com/id/466175630/photo/tomato-isolated-on-white-background.jpg?s=612x612&w=0&k=20&c=ELzCVzaiRMgiO7A5zQLkuws0N_lvPxrgJWPn7C7BXz0=", pricePerUnit: 50, stock: 10, farmerName: 'John Doe', rating: 4.5),
    Crop(name: 'Potato', imageUrl: "https://t3.ftcdn.net/jpg/00/41/30/10/360_F_41301053_AbLi3hlosbLajBo7lQdNyfGz9eusxY1x.jpg", pricePerUnit: 20, stock: 0, farmerName: 'Jane Smith', rating: 4.0),
    Crop(name: 'Ginger', imageUrl: "https://fruitboxco.com/cdn/shop/products/Ginger_800x.jpg?v=1588920651", pricePerUnit: 20, stock: 0, farmerName: 'Jane Smith', rating: 4.0),
    Crop(name: 'Cucumber', imageUrl: "https://lh3.googleusercontent.com/proxy/uAP0COl6pYdMYCK7qQ8ByEIj5vJxItD15VJPNG2e-h9sN31B3oHsfGDMCMXEKMgJqD4PWXmRIE5fbKOCQL_iVyFAEFWARtIlh5Tm3yzZSmjyplOJYj_4wYSQuZIABHcKdQu1NsZrCmjoZJfwxL4S", pricePerUnit: 20, stock: 0, farmerName: 'Jane Smith', rating: 4.0),
    Crop(name: 'Eggplant', imageUrl: "https://media.istockphoto.com/id/510515443/photo/eggplant-isolated-on-white.jpg?s=612x612&w=0&k=20&c=AfRLY-0SanZ7Xo1Vdgpdv--PmAbKOdPUiLtvw4X8YJY=", pricePerUnit: 20, stock: 0, farmerName: 'Jane Smith', rating: 4.0),
    // Add more crops...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // pinned: true,
        // floating: true,
        // snap: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        leading: Image.asset("assets/images/farmhouse.png"),
        // leadingWidth: 0,
        centerTitle: false,
        title: const Text(
          "Farmly",
          style: TextStyle(fontSize: 20),
        ),
        //  SvgPicture.asset(
        //   "assets/logo/Shoplon.svg",
        //   colorFilter: ColorFilter.mode(
        //       Theme.of(context).iconTheme.color!, BlendMode.srcIn),
        //   height: 20,
        //   width: 100,
        // ),
        actions: [
          IconButton(
            onPressed: () {
              // SearchBar();
            },
            icon: Icon(Icons.search),
            // SvgPicture.asset(
            //   "assets/icons/Search.svg",
            //   height: 24,
            //   colorFilter: ColorFilter.mode(
            //       Theme.of(context).textTheme.bodyLarge!.color!,
            //       BlendMode.srcIn),
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return FilterDialog();
                },
              );
              // Navigator.pushNamed(context, notificationsScreenRoute);
            },
            icon: Icon(Icons.tune),
            // SvgPicture.asset(
            //   "assets/icons/Notification.svg",
            //   height: 24,
            //   colorFilter: ColorFilter.mode(
            //       Theme.of(context).textTheme.bodyLarge!.color!,
            //       BlendMode.srcIn),
            // ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OffersCarousel(),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left : 8.0),
            child: Text("Featured",
                      style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),

            ),
          ),
          // Categories(),
          SizedBox(

            height: 350,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: crops.length,
              itemBuilder: (context, index) {
                return CropCard(crop: crops[index]);
              },
            ),
              
            ),
          
        ],
      ),
            bottomNavigationBar: Container(
        // padding: const EdgeInsets.only(top: 8 / 2),
        color: Theme.of(context).brightness == Brightness.light
            ? Colors.white
            : const Color(0xFF101015),
        child: BottomNavigationBar(
          // currentIndex: _currentIndex,
          // onTap: (index) {
          //   if (index != _currentIndex) {
          //     setState(() {
          //       _currentIndex = index;
          //     });
          //   }
          // },
          backgroundColor: Theme.of(context).brightness == Brightness.light
              ? Colors.white
              : const Color(0xFF101015),
          type: BottomNavigationBarType.shifting,
          // selectedLabelStyle: TextStyle(color: primaryColor),
          selectedFontSize: 12,
          selectedItemColor: Colors.yellow,
          unselectedItemColor: Colors.transparent,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/Shop.svg"),
              activeIcon: SvgPicture.asset("assets/icons/Shop.svg", color: Colors.yellow),
              label: "Shop",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/Category.svg"),
              activeIcon:
                  SvgPicture.asset("assets/icons/Category.svg", color: Colors.yellow),
              label: "Discover",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/Bookmark.svg"),
              activeIcon:
                  SvgPicture.asset("assets/icons/Bookmark.svg", color: Colors.yellow),
              label: "Bookmark",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/Bag.svg"),
              activeIcon: SvgPicture.asset("assets/icons/Bag.svg", color: Colors.yellow),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/icons/Profile.svg",color: Colors.black,),
              activeIcon:
                  SvgPicture.asset("assets/icons/Profile.svg", color: Colors.yellow),
              label: "Profile",
            ),
          ],
        ),
      ),

    );
  }
}
