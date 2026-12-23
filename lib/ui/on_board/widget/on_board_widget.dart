import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutterhomework3notes/core/ui/colors.dart';
import 'package:flutterhomework3notes/ui/on_board/widget/on_board_model.dart';
import 'package:flutterhomework3notes/ui/ui.note_detail/widgets/app_button.dart';

class OnBoardWidget extends StatelessWidget {
  const OnBoardWidget({
    super.key,
    required this.onBoard,
    required this.onSkip,
    required this.onStart,
    required this.isVisibleSkip,
    required this.isFinish,
  });

  final OnBoardModel onBoard;
  final VoidCallback onSkip;
  final VoidCallback onStart;
  final bool isVisibleSkip;
  final bool isFinish;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.topRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 24, top: 16),
            child: Visibility(
              visible: isVisibleSkip,
              child: InkWell(
                onTap: onSkip,
                child: Text(
                  'Пропустить',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: .w600,
                    color: AppColors.primaryAccent,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 86),
        Container(
          padding: EdgeInsets.all(44),
          decoration: BoxDecoration(
            color: AppColors.neutralBorder,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Container(
            padding: EdgeInsets.all(34),
            decoration: BoxDecoration(
              color: AppColors.neutralSurface,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(onBoard.icon),
          ),
        ),
        SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 78),
          child: Text(
            onBoard.titie,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: .w800,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            onBoard.desc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: .w500,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Spacer(),
        AppButton(text: isFinish ? 'Начать' : 'Далее', onPressed: onStart),
        SizedBox(height: 44),
      ],
    );
  }
}
