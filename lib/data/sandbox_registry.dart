import '../models/widget_sandbox_config.dart';

import 'sandbox_configs/layout_configs.dart';
import 'sandbox_configs/button_configs.dart';
import 'sandbox_configs/display_configs.dart';
import 'sandbox_configs/input_configs.dart';
import 'sandbox_configs/icon_configs.dart';
import 'sandbox_configs/media_configs.dart';
import 'sandbox_configs/structure_configs.dart';
import 'sandbox_configs/interaction_configs.dart';
import 'sandbox_configs/dialog_configs.dart';
import 'sandbox_configs/painting_configs.dart';
import 'sandbox_configs/animation_configs.dart';
import 'sandbox_configs/cupertino_configs.dart';
import 'sandbox_configs/list_grid_configs.dart';
import 'sandbox_configs/utility_configs.dart';

final Map<String, WidgetSandboxConfig> sandboxRegistry = {
  ...layoutConfigs,
  ...buttonConfigs,
  ...displayConfigs,
  ...inputConfigs,
  ...iconConfigs,
  ...mediaConfigs,
  ...structureConfigs,
  ...interactionConfigs,
  ...dialogConfigs,
  ...paintingConfigs,
  ...animationConfigs,
  ...cupertinoConfigs,
  ...listGridConfigs,
  ...utilityConfigs,
};
