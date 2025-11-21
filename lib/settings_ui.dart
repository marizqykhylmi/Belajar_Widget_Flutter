import 'package:flutter/material.dart';

class SettingsUi extends StatefulWidget {
  const SettingsUi({super.key});

  @override
  State<SettingsUi> createState() => _SettingsUiState();
}

class _SettingsUiState extends State<SettingsUi> {
  //kondisi switch
  bool switchOn1 = true;
  bool switchOn2 = true;

  //kondisi radio
  String radioPilih = 'terpilih';

  //kondisi checkbox
  bool pilihan1 = true;
  bool pilihan2 = true;
  bool pilihan3 = false;

  //nilai dropdown
  String? nilaiterpilih;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 225, 57, 255),
        title: Text("Settings"),
        titleTextStyle: TextStyle(
          color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Toggle", style: TextStyle(fontWeight: FontWeight.bold),),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Cellure Data", style: TextStyle(fontWeight: FontWeight.bold),),
                Switch(
                  value: switchOn1, 
                  onChanged: (bool statusnyala) {
                    setState(() {
                      switchOn1 = statusnyala;
                    });
                  }
                ),
              ],
            ),
        
            SizedBox(height: 10,),
            Divider(color: Colors.grey,height: 10,),
            SizedBox(height: 10,),
            //wifi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Wi-Fi", style: TextStyle(fontWeight: FontWeight.bold),),
                Switch(
                  value: switchOn2, 
                  onChanged: (bool statusnyala) {
                    setState(() {
                      switchOn2 = statusnyala;
                    });
                  }
                ),
              ],
            ),
            SizedBox(height: 10,),
            Divider(color: Colors.grey,height: 10,),

            SizedBox(height: 20,),
            Text("Single Check", style: TextStyle(fontWeight: FontWeight.bold),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Allow Notifications", style: TextStyle(fontWeight: FontWeight.bold),),
            Radio<String>(
              value: 'terpilih', 
              groupValue: radioPilih, 
              onChanged: (String? valueBaru) {
                setState(() {
                  radioPilih = valueBaru!;
                });
              },
            ),
              ],
            ),

            SizedBox(height: 10,),
            Divider(color: Colors.grey,height: 10,),
            SizedBox(height: 10,),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Turn Off Notifications", style: TextStyle(fontWeight: FontWeight.bold),),
            Radio<String>(
              value: 'tidakTerpilih', 
              groupValue: radioPilih, 
              onChanged: (String? valueBaru) {
                setState(() {
                  radioPilih = valueBaru!;
                });
              },
            ),
              ],
            ),

            Divider(color: Colors.grey,height: 10,),
            SizedBox(height: 10,),
        
            Text("Multiple Check", style: TextStyle(fontWeight: FontWeight.bold),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Turn Off Notifications", style: TextStyle(fontWeight: FontWeight.bold),),
            Checkbox(
                  value: pilihan1, 
                onChanged: (bool? valueBaru) {
                  setState(() {
                    pilihan1 = valueBaru!;
                    debugPrint("ada aksi checkbox 1");
                  });
                }),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Turn Off Notifications", style: TextStyle(fontWeight: FontWeight.bold),),
            Checkbox(
                  value: pilihan2, 
                onChanged: (bool? valueBaru) {
                  setState(() {
                    pilihan2 = valueBaru!;
                    debugPrint("ada aksi checkbox 1");
                  });
                }),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Turn Off Notifications", style: TextStyle(fontWeight: FontWeight.bold),),
            Checkbox(
                  value: pilihan3, 
                onChanged: (bool? valueBaru) {
                  setState(() {
                    pilihan3 = valueBaru!;
                    debugPrint("ada aksi checkbox 1");
                  });
                }),
              ],
            ),

          DropdownButton<String>(
              value: nilaiterpilih,
              hint: Text('pilih salah satu'),
              items: [
                DropdownMenuItem<String>(
                  value: 'menu1',
                  child: Text("menu 1"),
                ),
                DropdownMenuItem<String>(
                  value: 'menu2',
                  child: Text("menu 2"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  nilaiterpilih = value;
                  if (value == "menu1") {
                    debugPrint("menu 1 dipilih");
                  } else if (value == "menu2") {
                    debugPrint("menu 2 dipilih");
                  }
                });
              },
            ),

            Card(
              margin: EdgeInsets.all(12),
              elevation: 3,
              child: ExpansionTile(
                title: Text("Billy"),
                subtitle: Text("HRD"),
                childrenPadding: EdgeInsets.all(16),
                children: [
                  // // Row(
                  // //   children: [
                  //     // Text("Gaji"),
                  //     // Text(":"),
                  //     // Text("15.000.000"),
                  //   ],
                  // )
                  tampilData("Gaji", "250.000.000"),
                  tampilData("Masa Kerja", "10 Tahun"),
                ],),
            )
          ],
        ),
      ),
    );
  }
}

Widget tampilData(String labelData, String value) {
  return Padding(
    padding: EdgeInsets.all(10),
    child: Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(labelData),
        ),
        Expanded(
          child: Text(value),
        )
      ],
    ),
  );
}


