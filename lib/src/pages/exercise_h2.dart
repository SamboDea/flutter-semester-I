import "package:flutter/material.dart";

class ExerciseH2 extends StatefulWidget {
  const ExerciseH2({super.key});

  @override
  State<ExerciseH2> createState() => _ExerciseH2State();
}

class _ExerciseH2State extends State<ExerciseH2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Exercise H2")),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: Colors.white),
        child: Row(
          children: [
            Container(
              width: 160,
              height: 200,
              decoration: BoxDecoration(color: Colors.white),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Tra Tra ah chkae ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      child: Text(
                        textAlign: TextAlign.center,

                        "Tab mdf sdflgsd sdgdslg sdlgdsg sdg;dsg sd;gsd; dsfsdld sdlfsdlg dgsldgm erjalde daekdle sfdfs dsff",
                        style: TextStyle(fontSize: 12),
                        // maxLines: 3,
                        // overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, size: 15, color: Colors.orange),
                          Icon(Icons.star, size: 15, color: Colors.orange),
                          Icon(Icons.star, size: 15, color: Colors.orange),
                          Icon(Icons.star, size: 15, color: Colors.orange),
                          Icon(Icons.star, size: 15, color: Colors.orange),
                        ],
                      ),
                      Text("170 Reviews", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Icon(Icons.kitchen, size: 15, color: Colors.green),
                          Text("PREP:", style: TextStyle(fontSize: 12)),
                          Text(
                            "25 min",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.timer, size: 15, color: Colors.green),
                          Text("COOK:", style: TextStyle(fontSize: 12)),
                          Text(
                            "1 hr",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.restaurant, size: 15, color: Colors.green),
                          Text("FEEDS:", style: TextStyle(fontSize: 12)),
                          Text(
                            "4-6",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 200,
                child: Image.asset(
                  "assets/images/image.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
