import 'package:call_api_flutter/user_item.dart';
import 'package:flutter/material.dart';
import 'ApiService.dart';
import 'model_photo.dart';

class Projects extends StatefulWidget {
  const Projects({super.key});

  @override
  State<Projects> createState() => _ProjectsState();
}

class _ProjectsState extends State<Projects> {
  List<Photo> photos = [];

  int visibleItems = 10;
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    loadData();

    _controller.addListener(() {

      setState(() {
        visibleItems += 10;

        if (visibleItems > photos.length) {
          visibleItems = photos.length;
        }
      });
    });
  }

  Future<void> loadData() async {
    photos = await ApiService().getPhotos();

    setState(() {
      visibleItems =
      photos.length >= 10 ? 10 : photos.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách ảnh')),
      body: ListView.builder(
        controller: _controller,
        itemCount: visibleItems,
        itemBuilder: (context, index) {
          return UserItem(
            photos: photos[index],
          );
        },
      ),
    );
  }
}
