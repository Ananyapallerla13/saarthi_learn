part of '../../screens/saarthi_screens.dart';

class _ChecklistLine extends StatelessWidget {
  const _ChecklistLine({required this.text, this.complete = false});

  final String text;
  final bool complete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          AppIcon(
            complete ? 'check_circle' : 'radio_button_unchecked',
            color: complete ? AppColors.primary : AppColors.textSubtle,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: AppTextStyles.bodyLarge)),
        ],
      ),
    );
  }
}
