import 'package:led_panel/data/enums/crawl_direction_enum.dart';
import 'package:led_panel/data/models/led_panel/animation_configs/crawl_config_model.dart';
import 'package:led_panel/utils/angle_handler.dart';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'crawl_state.dart';

class CrawlCubit extends Cubit<CrawlState> {
  CrawlCubit({final CrawlConfigModel? config})
    : super(CrawlState(config: config));

  void onTravelTimeChanged(int travelTimeMs) {
    emit(
      state.copyWith(config: state.config.copyWith(travelTimeMs: travelTimeMs)),
    );
  }

  void onTiltChanged(int tilt) {
    emit(
      state.copyWith(
        config: state.config.copyWithPreservedDepth(
          tilt: AngleHandler.degreesToRadians(tilt),
        ),
      ),
    );
  }

  void onDirectionChanged(CrawlTextDirectionEnum direction) {
    emit(state.copyWith(config: state.config.copyWith(direction: direction)));
  }
}
