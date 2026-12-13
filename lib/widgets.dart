import 'data/widget_definitions/layout_structure_widgets.dart';
import 'data/widget_definitions/input_button_widgets.dart';
import 'data/widget_definitions/display_media_widgets.dart';
import 'data/widget_definitions/navigation_dialog_utility_widgets.dart';
import 'data/widget_definitions/list_scroll_animation_widgets.dart';
import 'data/widget_definitions/state_async_styling_widgets.dart';
import 'data/widget_definitions/cupertino_widgets.dart';

/// Aggregated map of all widgets categorized by their primary role.
/// Modularized across dedicated category files to maintain strict file length limits.
final Map<String, Map<String, Map<String, String>>> groupedWidgets = {
  ...layoutStructureWidgets,
  ...inputButtonWidgets,
  ...displayMediaWidgets,
  ...navigationDialogUtilityWidgets,
  ...listScrollAnimationWidgets,
  ...stateAsyncStylingWidgets,
  ...cupertinoWidgets,
};
