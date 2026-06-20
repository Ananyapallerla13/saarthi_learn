part of '../saarthi_screens.dart';

class HelpResponsiveScreen extends StatelessWidget {
  const HelpResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Help',
      showBack: true,
      showMic: true,
      fallbackRoute: RoutePaths.home,
      activeSection: AppSection.help,
      body: (context, metrics) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SearchCard(placeholder: 'Search or ask by voice'),
          const VerticalGap(24),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 240,
            maxColumns: 2,
            children: [
              _HelpActionCard(
                icon: 'support_agent',
                title: 'I am stuck — get help now',
                subtitle: 'Get immediate help',
                button: 'Contact Support',
                primary: true,
                onTap: () => pushRoute(context, RoutePaths.liveHelper),
              ),
              _HelpActionCard(
                icon: 'keyboard_voice',
                title: 'Voice FAQ',
                subtitle: 'Ask a question in your language',
                button: 'Start speaking →',
                onTap: () => pushRoute(context, RoutePaths.guidedWebHelp),
              ),
            ],
          ),
          const VerticalGap(24),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _CardHeading(icon: 'info', title: 'Common issues'),
                VerticalGap(16),
                _LinkRow(label: 'Reset password'),
                _LinkRow(label: 'Payment failed'),
                _LinkRow(label: 'App not loading'),
              ],
            ),
          ),
          const VerticalGap(24),
          ResponsiveGrid(
            metrics: metrics,
            minCardWidth: 300,
            maxColumns: 2,
            children: [
              _HelpActionCard(
                icon: 'shield_lock',
                title: 'Scam safety help',
                subtitle: 'Warning',
                button: 'Read Guide',
                warning: true,
                onTap: () => pushRoute(context, RoutePaths.guidedWebHelp),
              ),
              _HelpActionCard(
                icon: 'call',
                title: 'Call support helpline',
                subtitle: '1800-XXX-XXXX (free)',
                button: 'Call Now',
                onTap: () => pushRoute(context, RoutePaths.liveHelper),
              ),
              _HelpActionCard(
                icon: 'person',
                title: 'Ask your helper for guidance',
                subtitle: 'Sarah J. • Community Mentor',
                button: 'Ask helper',
                onTap: () => pushRoute(context, RoutePaths.liveHelper),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
