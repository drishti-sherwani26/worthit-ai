// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../theme/worthit_theme.dart';
import '../widgets/worthit_button.dart';
import '../widgets/worthit_logo.dart';
import '../widgets/worthit_status_badge.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({
    super.key,
    required this.onGetStarted,
    required this.onSignIn,
  });

  final VoidCallback onGetStarted;
  final VoidCallback onSignIn;

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  final _scrollController = ScrollController();
  final _productKey = GlobalKey();
  final _howItWorksKey = GlobalKey();
  final _agenciesKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 900;
    final isCompact = width < 640;

    return Scaffold(
      backgroundColor: WorthItColors.background,
      body: Column(
        children: [
          _TopNavBar(
            isDesktop: isDesktop,
            isCompact: isCompact,
            onProduct: () => _scrollTo(_productKey),
            onHowItWorks: () => _scrollTo(_howItWorksKey),
            onForAgencies: () => _scrollTo(_agenciesKey),
            onSignIn: widget.onSignIn,
            onGetStarted: widget.onGetStarted,
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  _HeroSection(
                    isDesktop: isDesktop,
                    onGetStarted: widget.onGetStarted,
                    onSeeHowItWorks: () => _scrollTo(_howItWorksKey),
                  ),
                  _ProductPreviewSection(
                    key: _productKey,
                    isDesktop: isDesktop,
                  ),
                  _HowItWorksSection(
                    key: _howItWorksKey,
                    isDesktop: isDesktop,
                  ),
                  _AudienceBenefitsSection(
                    key: _agenciesKey,
                    isDesktop: isDesktop,
                  ),
                  _BottomCtaSection(
                    isDesktop: isDesktop,
                    onGetStarted: widget.onGetStarted,
                  ),
                  _MinimalFooter(
                    isCompact: isCompact,
                    onProduct: () => _scrollTo(_productKey),
                    onHowItWorks: () => _scrollTo(_howItWorksKey),
                    onForAgencies: () => _scrollTo(_agenciesKey),
                    onGetStarted: widget.onGetStarted,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  const _TopNavBar({
    required this.isDesktop,
    required this.isCompact,
    required this.onProduct,
    required this.onHowItWorks,
    required this.onForAgencies,
    required this.onSignIn,
    required this.onGetStarted,
  });

  final bool isDesktop;
  final bool isCompact;
  final VoidCallback onProduct;
  final VoidCallback onHowItWorks;
  final VoidCallback onForAgencies;
  final VoidCallback onSignIn;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: WorthItColors.background,
        border: Border(bottom: BorderSide(color: WorthItColors.border)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 16 : 28,
              vertical: 14,
            ),
            child: Row(
              children: [
                WorthItWordmark(fontSize: isCompact ? 18 : 21),
                if (isDesktop) ...[
                  const SizedBox(width: 36),
                  _NavTextLink(label: 'Product', onTap: onProduct),
                  const SizedBox(width: 24),
                  _NavTextLink(label: 'How it works', onTap: onHowItWorks),
                  const SizedBox(width: 24),
                  _NavTextLink(label: 'For agencies', onTap: onForAgencies),
                ],
                const Spacer(),
                if (!isCompact) ...[
                  WorthItButton(
                    label: 'Sign in',
                    variant: WorthItButtonVariant.ghost,
                    compact: true,
                    onPressed: onSignIn,
                  ),
                  const SizedBox(width: 8),
                ],
                WorthItButton(
                  label: 'Get started',
                  compact: true,
                  onPressed: onGetStarted,
                ),
                if (!isDesktop) ...[
                  const SizedBox(width: 2),
                  PopupMenuButton<String>(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(
                      Icons.menu,
                      size: 20,
                      color: WorthItColors.textPrimary,
                    ),
                    color: WorthItColors.surface,
                    onSelected: (value) {
                      switch (value) {
                        case 'product':
                          onProduct();
                        case 'how':
                          onHowItWorks();
                        case 'agencies':
                          onForAgencies();
                        case 'signin':
                          onSignIn();
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'product',
                        child: Text('Product'),
                      ),
                      const PopupMenuItem(
                        value: 'how',
                        child: Text('How it works'),
                      ),
                      const PopupMenuItem(
                        value: 'agencies',
                        child: Text('For agencies'),
                      ),
                      if (isCompact)
                        const PopupMenuItem(
                          value: 'signin',
                          child: Text('Sign in'),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTextLink extends StatefulWidget {
  const _NavTextLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavTextLink> createState() => _NavTextLinkState();
}

class _NavTextLinkState extends State<_NavTextLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: _hovered
                ? WorthItColors.textPrimary
                : WorthItColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.isDesktop,
    required this.onGetStarted,
    required this.onSeeHowItWorks,
  });

  final bool isDesktop;
  final VoidCallback onGetStarted;
  final VoidCallback onSeeHowItWorks;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            isDesktop ? 28 : 20,
            isDesktop ? 68 : 44,
            isDesktop ? 28 : 20,
            isDesktop ? 48 : 32,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good work deserves fair pay.',
                  style: WorthItTheme.serifHeadline(
                    fontSize: isDesktop ? 50 : 36,
                    fontWeight: FontWeight.w500,
                    height: 1.12,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Manage client expectations, identify additional work and protect your project\'s profitability — all in one thoughtful workspace.',
                  style: textTheme.bodyLarge?.copyWith(
                    fontSize: isDesktop ? 18 : 16,
                    color: WorthItColors.textSecondary,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    WorthItButton(
                      label: 'Get started',
                      onPressed: onGetStarted,
                    ),
                    WorthItButton(
                      label: 'See how it works',
                      variant: WorthItButtonVariant.secondary,
                      onPressed: onSeeHowItWorks,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductPreviewSection extends StatelessWidget {
  const _ProductPreviewSection({super.key, required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 28 : 20,
            vertical: 16,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: WorthItColors.surface,
              borderRadius: BorderRadius.circular(WorthItSpacing.radiusLg),
              border: Border.all(color: WorthItColors.border),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A272822),
                  blurRadius: 20,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Subtle browser-like workspace bar
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    color: WorthItColors.background,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(WorthItSpacing.radiusLg),
                    ),
                    border: Border(
                      bottom: BorderSide(color: WorthItColors.border),
                    ),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const WorthItWordmark(fontSize: 16),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              'Alder Digital Studio',
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: WorthItColors.textPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const WorthItStatusBadge(
                        label: 'Sample workspace preview',
                        tone: WorthItStatusTone.neutral,
                      ),
                    ],
                  ),
                ),
                // Inside preview
                if (isDesktop)
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 196,
                          padding: const EdgeInsets.all(16),
                          decoration: const BoxDecoration(
                            border: Border(
                              right: BorderSide(color: WorthItColors.border),
                            ),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _PreviewNavItem(label: 'Overview', active: true),
                              _PreviewNavItem(label: 'Clients'),
                              _PreviewNavItem(label: 'Projects'),
                              _PreviewNavItem(label: 'Scope Analysis'),
                              _PreviewNavItem(label: 'Quotations'),
                              _PreviewNavItem(label: 'Profitability'),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: _PreviewDashboardContent(),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: _PreviewDashboardContent(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PreviewNavItem extends StatelessWidget {
  const _PreviewNavItem({required this.label, this.active = false});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: active ? WorthItColors.sageAccent : Colors.transparent,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusSm),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: active ? WorthItColors.primary : WorthItColors.textSecondary,
          fontWeight: active ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }
}

class _PreviewDashboardContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 28,
          runSpacing: 14,
          children: const [
            _PreviewMetric(label: 'Contracted revenue', value: '\$82,700'),
            _PreviewMetric(label: 'Awaiting approval', value: '\$4,250'),
            _PreviewMetric(label: 'Approved additional', value: '\$6,800'),
            _PreviewMetric(label: 'Active projects', value: '4'),
          ],
        ),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 16),
        Text('Needs your attention', style: textTheme.titleSmall),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: WorthItColors.background,
            borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
            border: Border.all(color: WorthItColors.border),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Multi-warehouse inventory export requested',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Northstar Logistics · Customer Portal Redesign',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const WorthItStatusBadge(
                label: 'Scope review · +\$2,800',
                tone: WorthItStatusTone.warning,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text('Active projects', style: textTheme.titleSmall),
        const SizedBox(height: 8),
        const _PreviewTableRow(
          client: 'Northstar Logistics',
          project: 'Customer Portal Redesign',
          value: '\$28,000',
          status: 'Needs review',
          tone: WorthItStatusTone.warning,
        ),
        const _PreviewTableRow(
          client: 'Alder & Co. Architecture',
          project: 'Portfolio & CMS Platform',
          value: '\$18,500',
          status: 'Active',
          tone: WorthItStatusTone.positive,
        ),
      ],
    );
  }
}

class _PreviewMetric extends StatelessWidget {
  const _PreviewMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.labelMedium),
        const SizedBox(height: 4),
        Text(
          value,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _PreviewTableRow extends StatelessWidget {
  const _PreviewTableRow({
    required this.client,
    required this.project,
    required this.value,
    required this.status,
    required this.tone,
  });

  final String client;
  final String project;
  final String value;
  final String status;
  final WorthItStatusTone tone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: WorthItColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project, style: textTheme.bodyMedium),
                Text(client, style: textTheme.bodySmall),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              value,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          WorthItStatusBadge(label: status, tone: tone),
        ],
      ),
    );
  }
}

class _HowItWorksSection extends StatelessWidget {
  const _HowItWorksSection({super.key, required this.isDesktop});

  final bool isDesktop;

  static const _steps = [
    (
      '01',
      'A client requests an additional feature',
      'New requests arrive by email, call notes, or chat during an active engagement.',
    ),
    (
      '02',
      'WorthIt identifies a potential scope change',
      'The request is compared against the signed agreement so extra work never slips through unnoticed.',
    ),
    (
      '03',
      'A revised quotation is prepared',
      'Clear line items, effort estimates, and pricing are drafted in plain language.',
    ),
    (
      '04',
      'The business reviews it',
      'You adjust scope, rates, or notes to match your client relationship before anything is sent.',
    ),
    (
      '05',
      'The client approves it',
      'Both sides share a clear record of the agreed change and updated project value.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 28 : 20,
            vertical: isDesktop ? 64 : 44,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How it works',
                style: textTheme.labelMedium?.copyWith(
                  color: WorthItColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Text(
                  'From an informal client message to approved additional revenue.',
                  style: WorthItTheme.serifHeadline(
                    fontSize: isDesktop ? 32 : 26,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Container(
                decoration: BoxDecoration(
                  color: WorthItColors.surface,
                  borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
                  border: Border.all(color: WorthItColors.border),
                ),
                child: Column(
                  children: [
                    for (int i = 0; i < _steps.length; i++)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          border: i < _steps.length - 1
                              ? const Border(
                                  bottom: BorderSide(
                                    color: WorthItColors.border,
                                  ),
                                )
                              : null,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 34,
                              child: Text(
                                _steps[i].$1,
                                style: textTheme.labelMedium?.copyWith(
                                  color: WorthItColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _steps[i].$2,
                                    style: textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _steps[i].$3,
                                    style: textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AudienceBenefitsSection extends StatelessWidget {
  const _AudienceBenefitsSection({super.key, required this.isDesktop});

  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    const agencyCard = _AudienceBlock(
      eyebrow: 'For agencies & teams',
      title: 'Protect margins across every client account.',
      points: [
        'Track contracted budgets and pending scope changes across multiple clients in one view.',
        'Standardize how project managers flag out-of-scope requests and prepare revised quotes.',
        'Keep a clear audit trail of approved additions and project profitability.',
      ],
    );

    const freelancerCard = _AudienceBlock(
      eyebrow: 'For independent professionals',
      title: 'Say yes to extra work without absorbing the cost.',
      points: [
        'Turn casual "quick favor" requests into clear, polite scope revisions.',
        'Spend less time writing quotations and more time delivering billable work.',
        'Understand which clients and engagements are genuinely profitable.',
      ],
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 28 : 20,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Built for service businesses',
                style: textTheme.labelMedium?.copyWith(
                  color: WorthItColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Calm financial clarity, whether you lead a team or work solo.',
                style: WorthItTheme.serifHeadline(
                  fontSize: isDesktop ? 30 : 24,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 24),
              if (isDesktop)
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: agencyCard),
                    SizedBox(width: 20),
                    Expanded(child: freelancerCard),
                  ],
                )
              else
                const Column(
                  children: [
                    agencyCard,
                    SizedBox(height: 16),
                    freelancerCard,
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AudienceBlock extends StatelessWidget {
  const _AudienceBlock({
    required this.eyebrow,
    required this.title,
    required this.points,
  });

  final String eyebrow;
  final String title;
  final List<String> points;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: WorthItColors.surface,
        borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
        border: Border.all(color: WorthItColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow,
            style: textTheme.labelMedium?.copyWith(
              color: WorthItColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(title, style: textTheme.titleMedium),
          const SizedBox(height: 16),
          for (final point in points)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 7),
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: WorthItColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      point,
                      style: textTheme.bodySmall?.copyWith(
                        color: WorthItColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _BottomCtaSection extends StatelessWidget {
  const _BottomCtaSection({
    required this.isDesktop,
    required this.onGetStarted,
  });

  final bool isDesktop;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 28 : 20,
            vertical: isDesktop ? 56 : 40,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(isDesktop ? 36 : 24),
            decoration: BoxDecoration(
              color: WorthItColors.surface,
              borderRadius: BorderRadius.circular(WorthItSpacing.radiusMd),
              border: Border.all(color: WorthItColors.border),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 24,
              runSpacing: 18,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 540),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Know your worth on every project.',
                        style: WorthItTheme.serifHeadline(
                          fontSize: isDesktop ? 28 : 24,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Set up your workspace in under a minute and start tracking contracted work and scope changes.',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                WorthItButton(
                  label: 'Get started',
                  onPressed: onGetStarted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MinimalFooter extends StatelessWidget {
  const _MinimalFooter({
    required this.isCompact,
    required this.onProduct,
    required this.onHowItWorks,
    required this.onForAgencies,
    required this.onGetStarted,
  });

  final bool isCompact;
  final VoidCallback onProduct;
  final VoidCallback onHowItWorks;
  final VoidCallback onForAgencies;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: WorthItColors.border)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 20 : 28,
              vertical: 24,
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 24,
              runSpacing: 12,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const WorthItWordmark(fontSize: 17),
                    const SizedBox(width: 12),
                    Text(
                      'Know your worth.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
                Wrap(
                  spacing: 20,
                  runSpacing: 8,
                  children: [
                    _NavTextLink(label: 'Product', onTap: onProduct),
                    _NavTextLink(label: 'How it works', onTap: onHowItWorks),
                    _NavTextLink(label: 'For agencies', onTap: onForAgencies),
                    _NavTextLink(label: 'Get started', onTap: onGetStarted),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
