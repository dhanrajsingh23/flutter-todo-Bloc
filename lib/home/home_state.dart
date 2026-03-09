part of 'home_cubit.dart';

enum HomeTab {task, doneTask}

final class HomeState extends Equatable {
  const HomeState({
    this.tab = HomeTab.task, 
  });

  final HomeTab tab;

  @override
  List<Object?> get props => [tab];
}