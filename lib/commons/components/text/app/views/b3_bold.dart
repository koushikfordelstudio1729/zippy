part of 'custom_text_library.dart';

class B3Bold extends BaseTextWidget {
  B3Bold({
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
          style: TextStyles.b3Bold(color: color),
        );
}