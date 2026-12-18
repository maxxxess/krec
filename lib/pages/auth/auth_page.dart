import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/checkout_controller.dart';
import '../../controllers/courses_controller.dart';
import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../core/app_text.dart';
import '../../core/responsive.dart';
import '../../data/app_data.dart';
import '../../widgets/app_button.dart';
import '../../widgets/canvas_background.dart';
import '../../widgets/glass_box.dart';
import '../../widgets/glass_field.dart';
import '../../widgets/option_pill.dart';
import '../../widgets/responsive_grid.dart';
import '../../widgets/site_shell.dart';
import '../../widgets/small_widgets.dart';

void _comingSoon() => Get.snackbar('Coming soon', 'This feature is not available yet.');

/// Login, phone registration and mobile banking checkout (Phase 1 demo only).
class AuthPage extends GetView<AuthController> {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SelectionArea(
        child: BackdropGroup(
          child: SingleChildScrollView(
            child: CanvasBackground(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height),
                // Lets the cards take the free height under the header and centre in it.
                child: IntrinsicHeight(
                  child: PageWidth(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 24.h),
                        const _Header(),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 32.h),
                            child: Center(
                              child: ResponsiveGrid(
                                columns: Responsive.isDesktop(context) ? 2 : 1,
                                flex: const [699, 493],
                                children: const [_AccountCard(), _CheckoutCard()],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 16.w,
      children: [
        Flexible(
          child: GlassBox(
            frost: true,
            radius: 999,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            child: const BrandMark(subtitle: 'Student Access', size: 36),
          ),
        ),
        Flexible(child: BackPill('Back to Courses', onTap: () => Get.toNamed(Routes.courses))),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.card,
      frost: true,
      padding: EdgeInsets.all(32.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 24.h,
        children: children,
      ),
    );
  }
}

class _AccountCard extends GetView<AuthController> {
  const _AccountCard();

  @override
  Widget build(BuildContext context) {
    return _Card(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16.h,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16.w,
              runSpacing: 16.h,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8.h,
                  children: [
                    const AppBadge('PHONE VERIFIED ACCESS', icon: Symbols.phone_iphone, wide: true),
                    Text('Student Account & Enrollment', style: AppText.headlineLg),
                  ],
                ),
                const _ModeTabs(),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Obx(
                () => controller.isLogin.value ? const _LoginForm() : const _RegisterForm(),
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const GlassDivider(),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 16.w,
              children: [
                Flexible(child: Text('Need registration support?', style: AppText.bodyMd)),
                Flexible(child: Text('WhatsApp: ${AppData.phone}', style: AppText.mono)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _ModeTabs extends GetView<AuthController> {
  const _ModeTabs();

  @override
  Widget build(BuildContext context) {
    return GlassBox(
      style: GlassStyle.pill,
      radius: 999,
      padding: EdgeInsets.all(4.r),
      child: Obx(
        () => Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4.w,
          children: [
            Flexible(
              child: OptionPill(
                label: 'Student Login',
                selected: controller.isLogin.value,
                onTap: controller.showLogin,
                plain: true,
                glow: true,
              ),
            ),
            Flexible(
              child: OptionPill(
                label: 'Register with Phone',
                selected: !controller.isLogin.value,
                onTap: controller.showRegister,
                plain: true,
                glow: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginForm extends GetView<AuthController> {
  const _LoginForm();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16.h,
      children: [
        GlassField(
          label: 'Phone Number',
          hint: '1330-009565',
          keyboardType: TextInputType.phone,
          prefix: Text('+880', style: AppText.mono),
        ),
        GlassField(
          label: 'Password or 6-Digit OTP',
          hint: 'Enter your password or SMS OTP',
          obscure: true,
          prefix: Icon(Symbols.lock, size: 16.sp, color: AppColors.textBody),
        ),
        Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(text: 'Not registered yet? Switch to '),
                    TextSpan(
                      text: 'Register with Phone',
                      recognizer: controller.registerLink,
                      mouseCursor: SystemMouseCursors.click,
                      style: AppText.bodyMd.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const TextSpan(text: '.'),
                  ],
                ),
                style: AppText.bodyMd,
              ),
              AppButton(
                label: 'Login to Student Portal',
                trailing: Symbols.arrow_forward,
                glow: true,
                onTap: () => Get.toNamed(Routes.portal),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RegisterForm extends GetView<AuthController> {
  const _RegisterForm();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16.h,
      children: [
        ResponsiveGrid(
          columns: Responsive.isAtLeast(context, Responsive.md) ? 2 : 1,
          gap: 16,
          children: const [
            GlassField(label: 'Full Name', hint: 'Tasnim Ahmed'),
            _ProgramDropdown(),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: 8.w,
          children: [
            Expanded(
              child: GlassField(
                label: 'Mobile Number (OTP Verification)',
                hint: '17XX-XXXXXX',
                keyboardType: TextInputType.phone,
                prefix: Text('+880', style: AppText.mono),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 3.h), // centred beside the field
              child: AppButton(
                label: 'Send OTP',
                primary: false,
                paddingX: 16,
                textColor: AppColors.primary,
                onTap: _comingSoon,
              ),
            ),
          ],
        ),
        const GlassField(
          label: '6-Digit SMS Verification Code',
          hint: 'Enter 6-digit OTP',
          mono: true,
        ),
        Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: Align(
            alignment: Alignment.centerRight,
            child: AppButton(
              label: 'Verify Phone & Continue',
              trailing: Symbols.arrow_forward,
              glow: true,
              onTap: () => Get.toNamed(Routes.portal),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgramDropdown extends GetView<AuthController> {
  const _ProgramDropdown();

  @override
  Widget build(BuildContext context) {
    final titles = Get.find<CoursesController>().courses.map((c) => c.title).toList();
    final style = AppText.bodyLg.copyWith(color: AppColors.text);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.h,
      children: [
        Text('Target Program', style: AppText.labelLg),
        GlassBox(
          style: GlassStyle.pill,
          radius: 24,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Obx(
            () => DropdownButton<String>(
              value: controller.program.value,
              onChanged: controller.selectProgram,
              isExpanded: true,
              isDense: true,
              underline: const SizedBox.shrink(),
              style: style,
              borderRadius: BorderRadius.circular(16.r),
              dropdownColor: AppColors.surface,
              icon: Icon(Symbols.expand_more, size: 18.sp, color: AppColors.textBody),
              items: [
                for (final title in titles)
                  DropdownMenuItem(
                    value: title,
                    child: Text(title, style: style, overflow: TextOverflow.ellipsis),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CheckoutCard extends StatelessWidget {
  const _CheckoutCard();

  @override
  Widget build(BuildContext context) {
    final course = Get.find<CoursesController>().courses.first;
    final checkout = Get.find<CheckoutController>();
    return _Card(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8.w,
              children: [
                Flexible(child: Text('Mobile Banking Checkout', style: AppText.headlineMd)),
                Icon(Symbols.payments, size: 22.sp, color: AppColors.primary),
              ],
            ),
            GlassBox(
              style: GlassStyle.pill,
              radius: 24,
              padding: EdgeInsets.all(16.r),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 16.w,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SELECTED COURSE',
                          style: AppText.labelSm.copyWith(color: AppColors.primary),
                        ),
                        Text(course.title, style: AppText.titleMd),
                      ],
                    ),
                  ),
                  Text(
                    course.details?.price ?? '',
                    style: AppText.titleLg.copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 4.h,
              children: [
                Text('Choose Wallet', style: AppText.labelLg),
                const WalletPicker(),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8.h,
              children: [
                Obx(
                  () => GlassField(
                    label: 'Sender ${checkout.wallet.value} Number',
                    hint: '017XX-XXXXXX',
                    mono: true,
                    keyboardType: TextInputType.phone,
                  ),
                ),
                const GlassField(
                  label: 'Transaction ID (TrxID)',
                  hint: 'e.g. BKA94X21K8',
                  mono: true,
                ),
              ],
            ),
          ],
        ),
        AppButton(
          label: 'Confirm Purchase & Enter Portal',
          leading: Symbols.verified,
          glow: true,
          expand: true,
          onTap: () => Get.toNamed(Routes.portal),
        ),
      ],
    );
  }
}
