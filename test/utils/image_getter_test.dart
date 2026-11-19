import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:led_panel/utils/image_getter.dart';

class TestImagePicker extends ImagePickerPlatform {
  late ImageSource source;
  late ImagePickerOptions options;
  XFile? result;
  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async {
    this.source = source;
    this.options = options;
    return result;
  }
}

void main() {
  test(
    'returns the chosen camera path and null for a canceled gallery request',
    () async {
      final original = ImagePickerPlatform.instance;
      final picker = TestImagePicker();
      ImagePickerPlatform.instance = picker;
      addTearDown(() => ImagePickerPlatform.instance = original);
      picker.result = XFile('/camera/panel.jpg');
      expect(
        await ImagePickerService.fromCamera(
          imageQuality: 70,
          preferredCameraDevice: CameraDevice.front,
        ),
        '/camera/panel.jpg',
      );
      expect(picker.source, ImageSource.camera);
      expect(picker.options.preferredCameraDevice, CameraDevice.front);
      expect(picker.options.imageQuality, 70);
      picker.result = null;
      expect(await ImagePickerService.fromGallery(maxWidth: 640), isNull);
      expect(picker.source, ImageSource.gallery);
      expect(picker.options.maxWidth, 640);
    },
  );
}
