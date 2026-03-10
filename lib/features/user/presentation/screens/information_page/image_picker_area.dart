import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_action_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/states/user_state.dart';

class ImagePickerArea extends ConsumerStatefulWidget {
  const ImagePickerArea({super.key});

  @override
  ConsumerState<ImagePickerArea> createState() => _ImagePickerAreaState();
}

class _ImagePickerAreaState extends ConsumerState<ImagePickerArea> {
  File? file;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        file = File(pickedFile.path);
      });

      await ref
          .read(userActionControllerProvider.notifier)
          .uploadImageAndGetURL(file: file!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Center(
        child: GestureDetector(
          onTap: () async {
            await pickImage();
          },
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[300],
            ),
            child: ClipOval(
              child: _buildImageChild(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageChild() {
    final userState = ref.watch(userActionControllerProvider);
    String? fileURL;
    userState.whenData(
      (commonState) {
        if (commonState is UserGetSuccessState) {
          fileURL = commonState.user.profilePhoto;
        }
      },
    );
    if (fileURL != null && fileURL!.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: fileURL!,
        fit: BoxFit.cover,
        placeholder: (context, url) => const CircularProgressIndicator(),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      );
    } else if (file != null) {
      return Image.file(file!, fit: BoxFit.cover);
    } else {
      return Icon(Icons.add);
    }
  }
}
