import 'package:chess_flutter/services/manager/user_session_manager.dart';
import 'package:chess_flutter/services/widgets/custom_profile_image.dart';
import 'package:flutter/material.dart';

class BottomWidgetDetail extends StatefulWidget {
  const BottomWidgetDetail({super.key});

  @override
  State<BottomWidgetDetail> createState() => _BottomWidgetDetailState();
}

class _BottomWidgetDetailState extends State<BottomWidgetDetail> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 16, 2, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    Text(
                       "${UserSessionManager.user!.username} (${UserSessionManager.user!.elo})",
                      style:
                          const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const Row(
                children: [
                  Text("")
                  // LostPiecesWidget(),
                ],
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 73,
            width: 73,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(11.0)),
            child: CustomProfileImage(image: Image.network(
              UserSessionManager.user!.profileImagesUrl,
            ),),
          ),
        ),
      ],
    );
  }
}
