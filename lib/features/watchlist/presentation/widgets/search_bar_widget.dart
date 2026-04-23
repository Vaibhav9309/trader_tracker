import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/watchlist_bloc.dart';

/// Animated, functional search bar.
/// Expands on focus, collapses with clear button when active.
final class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  late final AnimationController _animController;
  late final Animation<double> _expandAnim;
  bool _isActive = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _expandAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeInOut,
    );
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    final focused = _focusNode.hasFocus;
    if (focused != _isActive) {
      setState(() => _isActive = focused);
      if (focused) {
        _animController.forward();
      } else if (_controller.text.isEmpty) {
        _animController.reverse();
      }
    }
  }

  void _onChanged(String value) {
    context.read<WatchlistBloc>().add(SearchStocksEvent(query: value));
  }

  void _onClear() {
    _controller.clear();
    _focusNode.unfocus();
    context.read<WatchlistBloc>().add(const SearchStocksEvent(query: ''));
    setState(() => _isActive = false);
    _animController.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode
      ..removeListener(_onFocusChange)
      ..dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _expandAnim,
      builder: (context, child) {
        return Container(
          height: AppDimensions.searchBarHeight + AppDimensions.paddingM,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingM,
            vertical: AppDimensions.paddingS,
          ),
          decoration: BoxDecoration(
            color: AppColors.background,
            border: _isActive
                ? const Border(
                    bottom: BorderSide(color: AppColors.textPrimary, width: 1.5),
                  )
                : null,
          ),
          child: Row(
            children: [
              // Animated search icon — shifts color when active
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  Icons.search,
                  key: ValueKey(_isActive),
                  size: AppDimensions.iconL,
                  color: _isActive
                      ? AppColors.textPrimary
                      : AppColors.searchIcon,
                ),
              ),
              const SizedBox(width: AppDimensions.paddingS),
              // Text field
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  onChanged: _onChanged,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: const InputDecoration(
                    hintText: AppStrings.searchHint,
                    hintStyle: AppTextStyles.searchHint,
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  textInputAction: TextInputAction.search,
                  cursorColor: AppColors.textPrimary,
                ),
              ),
              // Clear / cancel button — fades in when active
              FadeTransition(
                opacity: _expandAnim,
                child: _isActive
                    ? GestureDetector(
                        onTap: _onClear,
                        child: const Padding(
                          padding: EdgeInsets.only(left: AppDimensions.paddingS),
                          child: Icon(
                            Icons.close,
                            size: AppDimensions.iconM,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        );
      },
    );
  }
}
