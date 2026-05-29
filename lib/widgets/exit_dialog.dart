import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/auth_screens/business_code_login_screen/business_code_login_screen.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
class ExitDialog extends StatefulWidget {
  const ExitDialog();

  @override
  State<ExitDialog> createState() => _ExitDialogState();
}

class _ExitDialogState extends State<ExitDialog> {

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.white,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              decoration: const BoxDecoration(
                color: ColorUtils.sidebarBg,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 20,),
                  const TextWidget(text: "ALERT", fontSize: 14, fontWeight: FontWeight.w900, textColor: ColorUtils.textLight),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ColorUtils.primaryAccent)
                      ),
                      child: Icon(Icons.close_rounded, size: 20, color: ColorUtils.primaryAccent),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  const TextWidget(text: "Are you sure to exit from this business?", fontSize: 18, fontWeight: FontWeight.w700, textColor: ColorUtils.textDark, textAlign: TextAlign.center),
                  const SizedBox(height: 8),
                  const TextWidget(text: "You will be logged out of this business account.", fontSize: 13, fontWeight: FontWeight.w400, textColor: ColorUtils.greyText, textAlign: TextAlign.center),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF3F4F6), elevation: 0, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: const TextWidget(text: "CANCEL", fontSize: 13, fontWeight: FontWeight.w700, textColor: ColorUtils.greyText),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => BusinessCodeLoginScreen(),));
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: ColorUtils.primaryAccent, elevation: 0, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: const TextWidget(text: "CONFIRM", fontSize: 13, fontWeight: FontWeight.w700, textColor: ColorUtils.textLight),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}