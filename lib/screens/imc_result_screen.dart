import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class ImcResultsScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultsScreen({super.key, required this.height, required this.weight});


  @override
  Widget build(BuildContext context) {
    double fixedHeight = height/100;
    double imcResult = weight/(fixedHeight*fixedHeight);
    return  Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: Text("Resultado"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Tu resultado es: ", style: TextStyle(
              fontSize: 38,
              color: Colors.white,
              fontWeight: FontWeight.bold
            ),),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 32, bottom: 32),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundComponent,
                    borderRadius: BorderRadius.circular(16)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(getImcRange(imcResult), 
                       style: TextStyle(fontSize: 30,
                       fontWeight: FontWeight.w600,
                       color: getColorByImc(imcResult))),

                      Text(imcResult.toStringAsFixed(2),
                       style: TextStyle(fontSize: 70,
                       color: Colors.white,
                       fontWeight: FontWeight.bold),),
                      Text(getDescription(imcResult),
                       style: TextStyle(fontSize: 26,
                       fontWeight: FontWeight.w400,
                       color: Colors.white),
                       textAlign: TextAlign.center)
                    ], 
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 60,
              width: double.infinity,
              child: ElevatedButton(onPressed: (){
                Navigator.pop(context);
              },style:  ButtonStyle(
                shape: WidgetStateProperty.all(RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)
                )),
                backgroundColor: WidgetStateProperty.all(AppColors.primary)
              ), child: Text("Finalizar", style: TextStyles.bodyText,)),
            )
          ],
        ),
      ),
    ) ;
  }
  
  getColorByImc(double imcResult) {
    return switch(imcResult){
      <18.5 => Colors.blue,
      <24.9 => Colors.green,
      <29.99 => Colors.orange,
      _ => Colors.red
    };
  }

  String getImcRange(double imcResult)
  {
    return switch(imcResult){
      <18.5 => "Bajo",
      <24.9 => "Normal",
      <29.99 => "Sobrepeso",
      _ => "Obesidad"
    };
  }

   String getDescription(double imcResult)
  {
    return switch(imcResult){
      <18.5 => "Tu peso esta por debajo de lo recomendado",
      <24.9 => "Tu peso es saludable",
      <29.99 => "Tiene Sobrepeso, cuida tu alimentacion",
      _ => "Tiene Obesidad, consulta con un profesional y considera comenzar a realizar actividad fisica"
    };
  }
}