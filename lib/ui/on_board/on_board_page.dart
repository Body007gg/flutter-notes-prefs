import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutterhomework3notes/core/ui/colors.dart';
import 'package:flutterhomework3notes/data/data.local/pref.dart';
import 'package:flutterhomework3notes/router/auto_router.dart';
import 'package:flutterhomework3notes/ui/on_board/widget/on_board_model.dart';
import 'package:flutterhomework3notes/ui/on_board/widget/on_board_widget.dart';

@RoutePage()
class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

List<OnBoardModel> listOnBoard = [
  OnBoardModel(
    titie: 'Все задачи в одном месте',
    desc: 'Записывайте дела, покупки и планы — больше ничего не забудете',
    icon: 'assets/icons/Ic_list.svg',
  ),
  OnBoardModel(
    titie: 'Отмечайте выполненное',
    desc: 'Нажмите на задачу, чтобы открыть подробности, или удалите её, когда она больше не нужна',
    icon: 'assets/icons/ic_circle.svg',
  ),
  OnBoardModel(
    titie: 'Начните планировать',
    desc: 'Добавьте первую задачу кнопкой + и следите, как растёт ваш прогресс',
    icon: 'assets/icons/ic_calendary_chek_list.svg',
  ),
];

class _OnBoardPageState extends State<OnBoardPage> {
  final PageController _pageController = PageController();
  final Pref _pref = Pref();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    await _pref.init();
    await _pref.setOnboardingSeen(true);
    if (mounted) {
      context.router.replace(const NoteRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutralBackground,
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          itemCount: listOnBoard.length,
          itemBuilder: (context, index) {
            return OnBoardWidget(
              isFinish: listOnBoard.length == index + 1,
              isVisibleSkip: listOnBoard.length != index + 1,
              onStart: () {
                if (listOnBoard.length == index + 1) {
                  _finishOnboarding();
                } else {
                  _pageController.animateToPage(
                    index + 1,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                }
              },

              onSkip: () {
                _pageController.animateToPage(
                  listOnBoard.length - 1,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeIn,
                );
              },
              onBoard: listOnBoard[index],
            );
          },
        ),
      ),
    );
  }
}
