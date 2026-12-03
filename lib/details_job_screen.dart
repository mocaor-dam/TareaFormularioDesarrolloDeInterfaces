import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:formulario/data/details.dart';
import 'package:formulario/detail_screen.dart';

class DetailsJobScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => DetailsInfoScreen();
}

class DetailsInfoScreen extends State<DetailsJobScreen> {

  final _formkey = GlobalKey<FormState>();
  bool _isRemote = false;
  bool _flutter = false;
  bool _android = false;
  bool _ios = false;

  var _contText;

  RangeValues _currentRangeValues = RangeValues(40, 80);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sharing Oportunities",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.cyan,
      ),
      body: Form(
        key: _formkey,
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                labelText: "Job Title",
                hintText: "Job Title",
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Este campo es obligatorio";
                } else {
                  setState(() {
                    _contText = value;
                  });
                  return null;
                }
              },
            ),
            SwitchListTile(
              title: Text("Remote"),
              value: _isRemote,
              activeThumbColor: Colors.lightBlue,
              onChanged: (value) {
                setState(() {
                  _isRemote = value;
                });
              },
            ),
            const Divider(),

            Center(child: Text("Coding experience in")),
            CheckboxListTile(
              title: Text("Flutter"),
              value: _flutter,
              onChanged: (value) {
                setState(() {
                  _flutter = value!;
                });
              },
            ),
            CheckboxListTile(
              title: Text("Android"),
              value: _android,
              onChanged: (value) {
                setState(() {
                  _android = value!;
                });
              },
            ),
            CheckboxListTile(
              title: Text("iOS"),
              value: _ios,
              onChanged: (value) {
                setState(() {
                  _ios = value!;
                });
              },
            ),

            RangeSlider(
              values: _currentRangeValues,
              min: 0,
              max: 100,
              divisions: 10,
              labels: RangeLabels(
                _currentRangeValues.start.round().toString(),
                _currentRangeValues.end.round().toString(),
              ),
              onChanged: (RangeValues values) {
                setState(() {
                  _currentRangeValues = values;
                });
              },
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                if (_formkey.currentState!.validate()){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(
                        details: Details(
                          _contText,
                          _ios,
                          _android,
                          _flutter,
                          _isRemote,
                          _currentRangeValues,
                        ),
                      ),
                    ),
                  );
                }
              }, style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan, shape:  BeveledRectangleBorder(borderRadius: BorderRadiusGeometry.circular(2.0))),
              child: Text("Ver Detalles", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
