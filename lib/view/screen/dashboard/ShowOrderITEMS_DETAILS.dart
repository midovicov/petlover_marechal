import 'package:petlover_marechal/controller/dashobardctrls/orderitemsctrl.dart';
import 'package:petlover_marechal/core/constant/Texts.dart';
import 'package:petlover_marechal/core/constant/colors.dart';
import 'package:petlover_marechal/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SOID extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   Get.put(OrderitemImp());
     final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    // TODO: implement build
return  GetBuilder<OrderitemImp>(
  builder:(Controller)=> Controller.loading?Scaffold(body:Center(child: CircularProgressIndicator()) ,)
      :  Scaffold(

    backgroundColor: AppColor.appgray,
    appBar: AppBar(
      centerTitle: true,

      leading:

      Container(
        margin: EdgeInsets.all(3),
        decoration: BoxDecoration(
            color:Coloronboarding.onbordteal,
          shape: BoxShape.circle
        ),

        child:
        IconButton(
            onPressed: ()async{
              if(Controller.status=="${OrderStatusText.Pendente}") {
                Controller.status = '${OrderStatusText.preparando}';

              await  Controller.onUpdateStatus();
                Controller.update();


              } else if(Controller.status=="${OrderStatusText.preparando}"){

                Controller.status = '${OrderStatusText.delivery}';

                await Controller.onUpdateStatus();
                Controller.update();


              }else if(Controller.status=="${OrderStatusText.delivery}"){

                Controller.status = '${OrderStatusText.Entregou}';

                await Controller.onUpdateStatus();
                Controller.update();


              };
              Get.offNamed(Routs.dashboard);



        },
            icon:
            Controller.status==OrderStatusText.Pendente? Image.asset(
          'assets/dashboard/prepare.png',
          width: 36,
          height: 36,):
            Controller.status==OrderStatusText.preparando? Image.asset(
          'assets/dashboard/send.png',
          width: 36,
          height: 36,):
            Controller.status==OrderStatusText.delivery? Image.asset(
          'assets/dashboard/arrived.png',
          width: 36,
          height: 36,):
             Image.asset(
          'assets/dashboard/prepare.png',
          width: 36,
          height: 36,
        )
        ),

      ),

      title: Text('pedido N:.....${Controller.orderid.substring(Controller.orderid.length-5 )}'),

    ),
    body: Stack(
      children: [

        Positioned(
          left: 0,
            right: 0,
            top: 0,
            child:Container(
              height: height/6,
              color:  Coloronboarding.onbordteal,
              child:  Column(
                children: [
                  Expanded(

                    child: Container(
                      child: Text( 'O nome de Cliente: ${Controller.clientName}' ),
                    ),

                  ),
                  const    SizedBox(width: 5,),
                  Expanded(
                    child: Container(
                      child: Text('WhatsApp:${Controller.whatsapp}'),
                    ),

                  ),
                  const    SizedBox(height: 5,),
                  Container(
                    child: Text('Endresso: ${Controller.adress}'),
                  ),
                ],

              ),

            )),
    Column(
      children: [
        SizedBox(
          height:  height/5,
        ),
        SizedBox(
          height: height/2,
             
            child:
            GridView.builder(
              scrollDirection: Axis.vertical,
                padding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,childAspectRatio: 1.5),
                itemCount:Controller.orderDetails.length ,

                itemBuilder: (context,i){
                  return
                    Card(
                      child: SingleChildScrollView(
                        child: Container(
                          child: Column(
                            children: [
                              Text(Controller.orderDetails[i].name),
                              const   SizedBox(height: 5,),
                              Text('quantidade:${Controller.orderDetails[i].qauntidade.toString()}'),
                              SizedBox(height: 5,),
                              Text('valor: ${Controller.orderDetails[i].valor.toString()}'),







                            ],
                          ),
                        ),
                      ),                    );
                })
        ),
      ],
    ),
    Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child:Container(
          height:  height/8,
            color: Coloronboarding.onbordteal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Container(child: Text('PROMOCODE VALOR: ')),
                  Container(
                    color: Colors.orange,
                      child: Text('R\$ ${Controller.promocodeValor.toString()}',)
                  )


                ],
              ),
              Expanded(
                child: SingleChildScrollView(

                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 3),
                    child: Text('Details:${Controller.details}',softWrap: true,maxLines: 10,textAlign: TextAlign.left,style: TextStyle(

                    ),),
                  ),
                ),
              ),
            ],
            mainAxisAlignment: MainAxisAlignment.start,
          ),
        )),

//Details:${Controller.details}
        
      ],

    ),

  ),
);
  }

}