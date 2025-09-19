part of 'custom_text_library.dart';

/// A widget that displays medium B1 text style.
class B1Medium extends BaseTextWidget {
  B1Medium({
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
          style: TextStyles.b1Medium(color: color),
        );
}