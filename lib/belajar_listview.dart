import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BelajarListview extends StatefulWidget {
  const BelajarListview({super.key});

  @override
  State<BelajarListview> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<BelajarListview> {

  List<Map<String, dynamic>> products = [
    {
      "name" : "Stussy Knitwear",
      "image" : "assets/images/stussy.webp",
      "stock" : 10,
      "price" : 1899000,
      "quantity" : 0,
    }, 
    {
      "name" : "Samba OG White",
      "image" : "assets/images/samba.jpg",
      "stock" : 15,
      "price" : 2000000,
      "quantity" : 0,
    },
    {
      "name" : "Men's Detroit Jacket",
      "image" : "assets/images/detroit.jpg",
      "stock" : 12,
      "price" : 4000000,
      "quantity" : 0,
    },
    {
      "name" : "Superstar II Black",
      "image" : "assets/images/superstar.jpg",
      "stock" : 16,
      "price" : 1700000,
      "quantity" : 0,
    },
    // Tambahkan produk lainnya sesuai kebutuhan
  ];

  int totalItems = 0;
  int totalHarga = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Cashier App",
                  style: GoogleFonts.poppins(
                    fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Semoga harimu menyenangkan! :)",
                  style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 20,),

                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Cari produk...",
                    hintStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[400],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(width: 1.5, color: Colors.black,)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(width: 2, color: Colors.black,)
                    ),
                  ),
                ),
                SizedBox(height: 20,),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 80),
                    child: ListView.separated(
                      //sebagai pengatur jarak antar item
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 15,);
                      },
                      //mengatur berapa kalo widget item di tampilkan
                      itemCount: products.length,
                    
                      //item yang akan di tampilkan
                      itemBuilder: (context, index) {
                        return Container(
                          height: 110, 
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey[300],
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 110,
                                width: 110,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                  ),
                                  image: DecorationImage(
                                    image: AssetImage("${products[index]["image"]}"),
                                    fit: BoxFit.cover,
                                  ),
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 10,),
                    
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("${products[index]["name"]}", style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold, 
                                    fontSize: 16
                                    ),),
                                  Text("Stock: ${products[index]["stock"]}", style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500, 
                                    fontSize: 16,
                                    color: Colors.grey[700]
                                    ),),
                                  Text("Rp. ${products[index]["price"]}", style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold, 
                                    fontSize: 16
                                    ),),
                                ],
                              ),
                              Spacer(),
                    
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.remove_circle_outline,
                                      color: Colors.red,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                    child: Center(
                                      child: Text(
                                      "4", 
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600, 
                                        fontSize: 18),
                                      )
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.add_circle_outline,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20,),
                ),
                onPressed: () {}, 
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total (8 item) : Rp. 12.000.000", 
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, 
                      fontSize: 16,
                      color: Colors.white
                      ),
                    ),
                    Icon(Icons.shopify_outlined, 
                    color: Colors.white, size: 30,),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
