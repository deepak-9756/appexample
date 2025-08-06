import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photofilters/photofilters.dart';
import 'dart:async';
import 'dart:io';
import 'package:path/path.dart';
import 'package:image/image.dart' as img;

class ImagePickerExample extends StatefulWidget {
  @override
  _ImagePickerExampleState createState() => _ImagePickerExampleState();
}

class _ImagePickerExampleState extends State<ImagePickerExample> {
  File? _image;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery, // or ImageSource.camera
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Image Picker Example')),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ShowFilteredImagePage(imageFile: _image!),
                ),
              );
            },
            child: Text("Annimated Image"),
          ),
          Center(
            child:
                _image == null
                    ? Text('No image selected.')
                    : Image.file(_image!),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _pickImage,
        child: Icon(Icons.image),
      ),
    );
  }
}

class ShowFilteredImagePage extends StatelessWidget {
  final File imageFile;

  const ShowFilteredImagePage({Key? key, required this.imageFile})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Filtered Image")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: FilteredImageWidget(imageFile: imageFile),
      ),
    );
  }
}

class FilteredImageWidget extends StatefulWidget {
  final File imageFile;

  const FilteredImageWidget({Key? key, required this.imageFile})
    : super(key: key);

  @override
  State<FilteredImageWidget> createState() => _FilteredImageWidgetState();
}

class _FilteredImageWidgetState extends State<FilteredImageWidget> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container();
  }
}

class PhotoFilter extends StatefulWidget {
  const PhotoFilter({super.key});

  @override
  State<PhotoFilter> createState() => _PhotoFilterState();
}

class _PhotoFilterState extends State<PhotoFilter> {
  String? fileName;
  List<Filter> filters = presetFiltersList;
  final picker = ImagePicker();
  File? selectedImage;

  Future getImage(context) async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImage = File(pickedFile.path);
      fileName = basename(selectedImage!.path);
      var image = img.decodeImage(await selectedImage!.readAsBytes());
      image = img.copyResize(image!, width: 600);
      var imageFile = await Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (context) => PhotoFilterSelector(
                title: const Text("Photo Filter Example"),
                image: image!,
                filters: presetFiltersList,
                filename: fileName!,
                loader: const Center(child: CircularProgressIndicator()),
                fit: BoxFit.contain,
              ),
        ),
      );

      if (imageFile != null && imageFile.containsKey('image_filtered')) {
        setState(() {
          selectedImage = imageFile['image_filtered'];
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Photo Filter Example')),
      body: Center(
        child: Container(
          child:
              selectedImage == null
                  ? const Center(child: Text('No image selected.'))
                  : Image.file(File(selectedImage!.path)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => getImage(context),
        tooltip: 'Pick Image',
        child: const Icon(Icons.add_a_photo),
      ),
    );
  }
}
