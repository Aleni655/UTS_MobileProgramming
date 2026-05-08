import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MainPage());
  }
}

// ================= MAIN PAGE =================
class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [HomePage(), ProfilePage()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.pink,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          iconSize: 26,
          elevation: 0,
          backgroundColor: Colors.white,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
              activeIcon: Icon(Icons.home),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "Profile",
              activeIcon: Icon(Icons.person),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= HOME =================
class HomePage extends StatelessWidget {
  final List<String> pertemuan = [
    "Pertemuan 1",
    "Pertemuan 2",
    "Pertemuan 3",
    "Pertemuan 4",
    "Pertemuan 5",
    "Pertemuan 6",
    "Pertemuan 7",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.pink.shade50, Colors.white],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text(
            "Menu Pertemuan",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: Colors.pink,
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pink.shade400, Colors.pink.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: Column(
          children: [
            // Header Decoration
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.menu_book, size: 60, color: Colors.pink.shade300),
                  SizedBox(height: 10),
                  Text(
                    "Pilih Pertemuan",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink.shade700,
                    ),
                  ),
                  Text(
                    "Silahkan pilih materi yang ingin dipelajari",
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 10),
                itemCount: pertemuan.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.withOpacity(0.1),
                          blurRadius: 15,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(20),
                      leading: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.pink.shade100,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.pink.shade300,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          "${index + 1}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink.shade700,
                          ),
                        ),
                      ),
                      title: Text(
                        pertemuan[index],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      subtitle: Text(
                        "Tap untuk membuka materi",
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                      trailing: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.pink.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.pink.shade600,
                          size: 18,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailPage(title: pertemuan[index]),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= DETAIL =================
class DetailPage extends StatefulWidget {
  final String title;

  const DetailPage({required this.title});

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final c1 = TextEditingController();
  final c2 = TextEditingController();
  final c3 = TextEditingController();
  final c4 = TextEditingController();

  String gender = "Laki-laki";
  bool isCloseFriend = false;
  String status = "Dikemas";

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Widget getContent() {
    // ===== PERTEMUAN 1 (FORM NASABAH) - FIXED =====
    if (widget.title.contains("1")) {
      return Column(
        children: [
          TextField(
            controller: c1,
            decoration: const InputDecoration(
              labelText: "Nama Nasabah",
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: c2,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: "Nomor Telepon",
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: c3,
            decoration: const InputDecoration(
              labelText: "Tujuan",
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (c1.text.isNotEmpty &&
                    c2.text.isNotEmpty &&
                    c3.text.isNotEmpty) {
                  showMsg("Data berhasil disimpan");
                } else {
                  showMsg("Mohon lengkapi semua field");
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                "Simpan",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      );
    }
    // ===== PERTEMUAN 2 =====
    else if (widget.title.contains("2")) {
      return Column(
        children: [
          TextField(
            controller: c1,
            decoration: InputDecoration(labelText: "Nama Produk"),
          ),
          TextField(
            controller: c2,
            decoration: InputDecoration(labelText: "Harga"),
          ),
          TextField(
            controller: c3,
            decoration: InputDecoration(labelText: "Kode Barang"),
          ),
          ElevatedButton(
            onPressed: () => showMsg("Produk disimpan"),
            child: Text("Simpan"),
          ),
        ],
      );
    }
    // ===== PERTEMUAN 3 =====
    else if (widget.title.contains("3")) {
      return Column(
        children: [
          TextField(
            controller: c1,
            decoration: InputDecoration(labelText: "Nama"),
          ),
          TextField(
            controller: c2,
            decoration: InputDecoration(labelText: "NIM"),
          ),
          TextField(
            controller: c3,
            decoration: InputDecoration(labelText: "Alamat"),
          ),
          RadioListTile(
            title: Text("Laki-laki"),
            value: "Laki-laki",
            groupValue: gender,
            onChanged: (v) => setState(() => gender = v.toString()),
          ),
          RadioListTile(
            title: Text("Perempuan"),
            value: "Perempuan",
            groupValue: gender,
            onChanged: (v) => setState(() => gender = v.toString()),
          ),
          ElevatedButton(
            onPressed: () => showMsg("Data tersimpan"),
            child: Text("Simpan"),
          ),
        ],
      );
    }
    // ===== PERTEMUAN 4 =====
    else if (widget.title.contains("4")) {
      return Column(
        children: [
          TextField(
            controller: c1,
            decoration: InputDecoration(labelText: "Pengirim"),
          ),
          TextField(
            controller: c2,
            decoration: InputDecoration(labelText: "Penerima"),
          ),
          TextField(
            controller: c3,
            decoration: InputDecoration(labelText: "Alamat"),
          ),
          TextField(
            controller: c4,
            decoration: InputDecoration(labelText: "Rekening"),
          ),
          ElevatedButton(
            onPressed: () => showMsg("Transaksi berhasil"),
            child: Text("Simpan"),
          ),
        ],
      );
    }
    // ===== PERTEMUAN 5 =====
    else if (widget.title.contains("5")) {
      return Column(
        children: [
          TextField(
            controller: c1,
            decoration: InputDecoration(labelText: "Username IG"),
          ),
          TextField(
            controller: c2,
            decoration: InputDecoration(labelText: "Nama"),
          ),
          CheckboxListTile(
            title: Text("Close Friend"),
            value: isCloseFriend,
            onChanged: (v) => setState(() => isCloseFriend = v!),
          ),
          ElevatedButton(
            onPressed: () => showMsg("Berhasil ditambah"),
            child: Text("Simpan"),
          ),
        ],
      );
    }
    // ===== PERTEMUAN 6 =====
    else if (widget.title.contains("6")) {
      return Column(
        children: [
          TextField(
            controller: c1,
            decoration: InputDecoration(labelText: "Produk"),
          ),
          TextField(
            controller: c2,
            decoration: InputDecoration(labelText: "Tanggal"),
          ),
          TextField(
            controller: c3,
            decoration: InputDecoration(labelText: "Alamat"),
          ),
          DropdownButton(
            value: status,
            items: [
              "Dikemas",
              "Dikirim",
              "Selesai",
            ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) => setState(() => status = v.toString()),
          ),
          ElevatedButton(
            onPressed: () => showMsg("Order disimpan"),
            child: Text("Simpan"),
          ),
        ],
      );
    }
    // ===== PERTEMUAN 7 =====
    else if (widget.title.contains("7")) {
      return Column(
        children: [
          TextField(
            controller: c1,
            decoration: InputDecoration(labelText: "Nama"),
          ),
          TextField(
            controller: c2,
            decoration: InputDecoration(labelText: "NIM"),
          ),
          TextField(
            controller: c3,
            decoration: InputDecoration(labelText: "Nilai"),
          ),
          ElevatedButton(
            onPressed: () => showMsg("Data berhasil"),
            child: Text("Simpan"),
          ),
        ],
      );
    }

    return Center(child: Text("Kosong"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.pink),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(child: getContent()),
      ),
    );
  }
}

// ================= SUB DETAIL =================
class SubDetailPage extends StatelessWidget {
  final String title;

  const SubDetailPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.pink),
      body: Center(child: Text("Detail dari $title")),
    );
  }
}

// ================= PROFILE =================
class ProfilePage extends StatelessWidget {
  final TextEditingController aboutController = TextEditingController(
    text: "Isi tentang diri lo di sini...",
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.pink.shade50, Colors.white],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.pink.shade400, Colors.pink.shade600],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 40,
                      right: 20,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 38,
                          backgroundImage: NetworkImage(
                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSd4Yz6m6BanSi4X20f7rP8N5hxqRjCNc6Y4g&s",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              // Profile Info
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "Aleni",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "241011700721",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.pink.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "04SIFE008",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              // About Section
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.pink.shade400,
                          size: 24,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Tentang Saya",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: aboutController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText:
                            "aku adalah mahasiswa jurusan sistem informasi...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
