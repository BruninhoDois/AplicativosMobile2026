import 'package:flutter/material.dart';

//Pagina de perfil
class Perfil extends StatelessWidget {
  const Perfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("perfil"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        //cntralizar
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "https://platform.theverge.com/wp-content/uploads/sites/2/chorus/uploads/chorus_asset/file/22329751/Cloud_bmp_jpgcopy.jpg?quality=90&strip=all&crop=0,4.6604938271605,76.510416666667,90.679012345679",
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Desenvolvedor Full Flutter",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text("Luiz", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  "Apaixonado por tecnologia, onde muitos veem problemas, a tecnologia enxerga posibilidades",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.4),
                ),
              ),
            ),

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(15),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.email, color: Colors.blue),
                    title: Text("E-mail"),
                    subtitle: Text("Neymar@gmail.com"),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.phone, color: Colors.blue),
                    title: Text("Telefone"),
                    subtitle: Text("(44)99890-1315"),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.school, color: Colors.blue),
                    title: Text("Cidade"),
                    subtitle: Text("Nova Londrina - PR"),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.book, color: Colors.blue),
                    title: Text("formação"),
                    subtitle: Text("Técnico de Informática para Internet"),
                  ),
                  SizedBox(height: 25),
                  //deixar no itens na linha
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            print("clicado");
                          },
                          label: Text("Editar"),
                          icon: Icon(Icons.edit),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 20),
                          ),
                        ),
                      ),

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            print("clicou");
                          },
                          label: Text("Mensagem"),
                          icon: Icon(Icons.message),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 20),
                          ),
                        ),
                      ),
                    Expanded(
                      child: SizedBox(
                        
                        child: OutlinedButton.icon(
                          onPressed: () {
                            print("Clicado");
                          },
                          icon: Icon(Icons.logout),
                          label: Text("Sair da conta"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: BorderSide(color: Colors.red),
                            padding: EdgeInsets.symmetric(vertical: 20),
                          ),
                        ),
                      ),
                    ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
