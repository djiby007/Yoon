// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/predication.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_suggestions_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/input_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/skeleton_component.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchWidget extends StatefulWidget {
  SearchWidget({super.key, required this.callback});
  VoidCallback callback;

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Future<List<Predicaiton>> getSuggestions(input) async {
    await Future.delayed(Duration(seconds: 2));
    var result = await sl<GetSuggestionsUsecase>().call(input);
    return result.fold((l) => [], (r) => r);
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        minChildSize: 0.3,
        initialChildSize: 0.4,
        maxChildSize: 0.7,
        builder: (context, scrollController) => Container(
            //padding: EdgeInsets.only(),
            //         padding: EdgeInsets.only(top: 24, bottom: 16, left: 7, right: 7),
            margin: EdgeInsets.only(left: 16, right: 16, bottom: 24),
            decoration: BoxDecoration(
                //  color: Colors.red,
                borderRadius: BorderRadius.circular(20),
                border: Border(
                    bottom: BorderSide(
                        width: 1, color: Theme.of(context).primaryColor)),
                boxShadow: [
                  BoxShadow(
                      color: Color(0x0A000000),
                      blurRadius: 32,
                      offset: Offset(0, 0),
                      spreadRadius: 4)
                ]),
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SingleChildScrollView(
                  controller: scrollController,
                  physics: ClampingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  //padding: EdgeInsets.only(left: 16, right: 16),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        BackBtnComponent(callback: widget.callback),
                        SizedBox(height: 12),
                        Container(
                            clipBehavior: Clip.antiAlias,
                            padding: EdgeInsets.only(
                                top: 30, bottom: 18, right: 16, left: 16),
                            /* margin: EdgeInsets.only(
                            bottom: MediaQuery.paddingOf(context).bottom + 5), */
                            decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                        width: 1,
                                        color: Theme.of(context).primaryColor),
                                    borderRadius: BorderRadius.circular(20)),
                                shadows: [
                                  BoxShadow(
                                      color: Color(0x0A000000),
                                      blurRadius: 32,
                                      offset: Offset(0, 0),
                                      spreadRadius: 4)
                                ]),
                            child: Column(children: [
                              InputComponent(
                                  autofocus: true,
                                  textEditingController: _searchCtrl,
                                  hinText: 'Adresse de Destination',
                                  sufixIcon: SvgPicture.asset(
                                      'assets/icons/search.svg',
                                      width: 24)),
                              SizedBox(height: 23),
                              ValueListenableBuilder(
                                  valueListenable: _searchCtrl,
                                  builder: (context, value, child) {
                                    if (value.text.isEmpty) {
                                      return ListView.separated(
                                          controller: scrollController,
                                          padding: EdgeInsets.zero,
                                          primary: false,
                                          shrinkWrap: true,
                                          separatorBuilder: (context, index) =>
                                              Divider(height: 0),
                                          itemBuilder: (context, index) =>
                                              skeleton,
                                          itemCount: 5);
                                    }
                                    return FutureBuilder(
                                        future: getSuggestions(value.text),
                                        builder: (context, snapshot) {
                                          if (snapshot.hasData) {
                                            var data = snapshot.data!;
                                            return ListView.separated(
                                                controller: scrollController,
                                                padding: EdgeInsets.zero,
                                                primary: false,
                                                shrinkWrap: true,
                                                separatorBuilder:
                                                    (context, index) =>
                                                        Divider(height: 0),
                                                itemBuilder: (context, index) =>
                                                    item(data[index]),
                                                itemCount: data.length);
                                          }
                                          return Center(
                                              child:
                                                  CircularProgressIndicator());
                                        });
                                  })
                            ]))
                      ])),
            )));
  }

  Widget item(Predicaiton predicaiton) => ListTile(
      onTap: () {
        context.read<RideBloc>().add(LoadDirectionEvent(predicaiton.placeId!));
      },
      contentPadding: EdgeInsets.zero,
      leading: SvgPicture.asset('assets/icons/location-1.svg'),
      title: Text(predicaiton.description ?? '-',
          style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w600,
              height: 0)),
      subtitle: Text(predicaiton.structuredFormatting?.secondaryText ?? '-',
          style: TextStyle(
              color: Color(0xFF6F7071),
              fontSize: 12,
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w500,
              height: 0)));

  Widget get skeleton => ListTile(
      contentPadding: EdgeInsets.zero,
      leading: SkeletonComponent(height: 40, width: 40),
      title: SkeletonComponent(height: 14, width: 30),
      subtitle: SkeletonComponent(height: 12, width: 25));
}
