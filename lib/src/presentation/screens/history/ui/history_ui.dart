import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/get_ride_history_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/history/widgets/history_item_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';

class HistoryUI extends StatelessWidget {
  const HistoryUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    BackBtnComponent(),
                    Container(margin: EdgeInsets.only(right: 16)),
                    Text('Historique des course',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 24,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w700,
                            height: 0.04,
                            letterSpacing: -0.36))
                  ]),
                  const IconNotificationComponent()
                ])),
        body: FutureBuilder(
            future: sl<GetRideHistoryUsecase>().call(),
            builder: (context, snapshot) {
              
              if (snapshot.hasData) {
                var data = snapshot.data!;
                return ListView.separated(
                    padding: EdgeInsets.only(
                        top: 152, left: 16, right: 16, bottom: 32),
                    itemCount: data.length,
                    separatorBuilder: (context, index) =>
                        Container(margin: EdgeInsets.only(bottom: 10)),
                    itemBuilder: (context, index) =>
                        HistoryItemWidget(ride: data[index]));
              }
              return Center(child: CircularProgressIndicator());
            }));
  }
}
