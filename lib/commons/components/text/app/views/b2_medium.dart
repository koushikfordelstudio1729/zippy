part of 'custom_text_library.dart';

/// A widget that displays medium B2 text style.
class B2Medium extends BaseTextWidget {
  B2Medium({
    super.key,
    required super.text,
    super.textAlign,
    super.textDirection,
    super.locale,
    super.softWrap,
    super.overflow,
    super.maxLines,
    super.semanticsLabel,
    super.textWidthBasis,
    super.textHeightBehavior,
    super.textScaler,
    Color? color,
  }) : super(
          style: TextStyles.b2Medium(color: color),
        );
}