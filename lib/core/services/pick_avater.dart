import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:permission_handler/permission_handler.dart';

import '../constant/app_colors.dart';

class PickAvatarService {
  static final ImagePicker _picker = ImagePicker();
  static Future<File?> pickAvatar(ImageSource source) async {
    if (source == ImageSource.camera) {
      final cameraStatus = await Permission.camera.request();
      if (!cameraStatus.isGranted) {
        if (cameraStatus.isPermanentlyDenied) {
          // Show dialog to open settings
          return null;
        }
        return null;
      }
    } else {
      if (Platform.isAndroid) {
        try {
          if (await Permission.photos.isDenied) {
            final photosStatus = await Permission.photos.request();
            if (!photosStatus.isGranted) {
              return null;
            }
          }
        } catch (e) {
          try {
            if (await Permission.storage.isDenied) {
              final storageStatus = await Permission.storage.request();
              if (!storageStatus.isGranted) {
                return null;
              }
            }
          } catch (e2) {}
        }
      } else if (Platform.isIOS) {
        // For iOS
        final photosStatus = await Permission.photos.request();
        if (!photosStatus.isGranted) {
          return null;
        }
      }
    }

    final XFile? file = await _picker.pickImage(
      source: source,
      imageQuality: 90,
    );
    if (file == null) return null;

    final cropped = await ImageCropper().cropImage(
      sourcePath: file.path,
      compressQuality: 95,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: AppColors.primary,
          toolbarWidgetColor: Colors.white,
          statusBarColor: AppColors.primary,
          backgroundColor: Colors.black,
          hideBottomControls: false,
          lockAspectRatio: false,
        ),
        IOSUiSettings(title: 'Crop Image'),
      ],
    );

    if (cropped == null) return null;
    return File(cropped.path);
  }
}
