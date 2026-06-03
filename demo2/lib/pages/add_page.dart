import 'package:flutter/material.dart';

import '../main.dart';

class view_order_details extends StatefulWidget {
  const view_order_details({super.key});

  @override
  State<view_order_details> createState() => _view_order_detailsState();
}

class _view_order_detailsState extends State<view_order_details> {
  Widget order_details(
    String text,
    String text2,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
              width: 150,
              child: Text(
                text2,
                style: TextStyle(color: Colors.grey, fontSize: 17),
              )),
          Container(color: Colors.red, child: Text(text))
        ],
      ),
    );
  }

  Widget head(String title){
    return Container(
      child: Text(
        title,
        style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 25),
      ),
    );
  }

  Widget price(String txt1,String txt2){
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(txt1,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
        Text(txt2,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.only(left: 15.0, right: 10, bottom: 10),
        child: ListView(
          children: [
            head("View order details"),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey, width: 1)),
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      order_details("25-Mar-2025", "Order date"),
                      order_details("25-Mar-2025", "Order Total"),
                      Divider(
                        color: Colors.grey,
                        thickness: 1,
                        indent: 1,
                        endIndent: 1,
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            color: Colors.transparent,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Cancel items",
                                  style: TextStyle(
                                      color: Colors.black,
                                      // fontWeight: FontWeight.bold,
                                      fontSize: 17),
                                ),
                                Icon(Icons.arrow_forward_ios,size: 25,)
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                clipBehavior: Clip.hardEdge,
                // height: 150,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey, width: 1)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        "Arriving order day",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding:  EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Align(
                                    alignment: Alignment.centerLeft,
                                    child: Image.network(
                                        scale: 8,
                                        "https://media.gettyimages.com/id/1280723508/photo/cough-syrup-isolated-on-white-background.jpg?s=612x612&w=gi&k=20&c=cQhZdhzsduFa-e-F4glwWCOHRmOaA2-ZWY_F_Frv3ks=")),
                                SizedBox(
                                  width: 30,
                                ),
                                Align(
                                    alignment: Alignment.centerRight,
                                    child: Container(
                                        child: Flexible(
                                            child: Text(
                                                "ettuoharghaeo"))))
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Divider(
                    //   color: Colors.grey,
                    //   thickness: 1,
                    //   indent: 5,
                    //   endIndent: 5,
                    // ),
                    // Padding(
                    //   padding:  EdgeInsets.only(left: 20.0,bottom: 10,top: 10,right: 20),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       Text("Track package",style: TextStyle(color: Colors.black,),),
                    //       Icon(Icons.arrow_forward_ios)
                    //     ],
                    //   ),
                    // ),
                    // Divider(
                    //   color: Colors.grey,
                    //   thickness: 1,
                    //   indent: 5,
                    //   endIndent: 5,
                    // ),
              Column(
                children: [
                  Divider(
                    color: Colors.grey,
                    thickness: 1,
                    indent: 3,
                    endIndent: 3,
                  ),
                  Padding(
                      padding:  EdgeInsets.only(left: 20.0,bottom: 15,top: 10,right: 20),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        child: Container(
                          // height: 50,
                          // width: 300,
                          decoration: BoxDecoration(
                            color: Colors.transparent
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Track package",style: TextStyle(color: Colors.black,),),
                              Icon(Icons.arrow_forward_ios,size: 20,)
                            ],
                          ),
                        ),
                      ),
                    ),
                  // Padding(
                  //   padding:  EdgeInsets.only(left: 20.0,bottom: 20,right: 20),
                  //   child: Container(
                  //     height: 20,
                  //     width: 300,
                  //     decoration: BoxDecoration(
                  //     ),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Text("Track package",style: TextStyle(color: Colors.black,),),
                  //         Icon(Icons.arrow_forward_ios)
                  //       ],
                  //     ),
                  //   ),
                  // ),
                ],
              ),
                  ],
                ),
              ),
            ),
            head("Payment Information"),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                // height: 100,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey, width: 1)),
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      Text("Payment Methods",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 17),),
                      Text("Cash on Delivery",style: TextStyle(color: Colors.black,),),
                      SizedBox(
                        height: 30,
                      ),
                      Divider(
                        color: Colors.grey,
                        thickness: 1,
                        indent: 3,
                        endIndent: 3,
                      ),
                      Padding(
                        padding:  EdgeInsets.only(left: 20.0,bottom: 10,top: 10,right: 20),
                        child: GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Container(

                                color: Colors.transparent,

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Change Payment Method",style: TextStyle(color: Colors.black,),),
                                Icon(Icons.arrow_forward_ios,size: 20,)
                              ],
                            ),
                          ),
                        ),)
                    ]
                  ),
                ),
              ),
            ),
            head("Ship to"),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(

                height: 50,
                decoration: BoxDecoration(
                  color: Colors.red,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey, width: 1)),

              ),
            ),
            head("Order Summary"),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(

                // height: 50,
                decoration: BoxDecoration(

                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey, width: 1)),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      price("Item:", "Rs. 254"),
                      price("Item:", "Rs. 25544"),
                      price("Item:", "Rs. 24554"),
                      price("Item:", "Rs. 254745"),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 10.0),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Items from your Wish List",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.more_vert))
                ],
              ),
            ),
            Container(
              height: 100,
            )
          ],
        ),
      ),
    );
  }
}