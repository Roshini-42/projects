import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:video_player/video_player.dart';

class VideoPlay extends StatefulWidget {
  const VideoPlay({super.key});

  @override
  State<VideoPlay> createState() => _VideoPlayState();
}

class _VideoPlayState extends State<VideoPlay> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  late FlickManager flickManager;




  void initState() {
    super.initState();
     flickManager = FlickManager(
        videoPlayerController:
        VideoPlayerController.networkUrl(Uri.parse('https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),)
        );
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        actions: [
          Icon(Icons.download),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              child: FlickVideoPlayer(
                  flickManager: flickManager
              ),
            ),
            SizedBox(height: 20,),
            Text("The Tom and Jerry Show",style: TextStyle(fontSize: 35),),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("2019"),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: Container(
                      height: 20,
                      width: 60,
                      color: Colors.grey[800],
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4.0),
                        child: Text("U/A 7+"),
                      ),
                    ),
                  ),
                ),
                Text("2 seasons"),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.hd_outlined),
                ),
                Icon(Icons.textsms_outlined),
              ],
            ),
            Container(
              height: 50,
              width: 365,
              decoration: BoxDecoration(
               color: Colors.white,
                border: Border.all(),
                borderRadius: BorderRadius.circular(5),
              ),child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow,color: Colors.black,),
                  Text("Play",style: TextStyle(color: Colors.black,),),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 50,
                width: 365,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(5),
                ),child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.download,color: Colors.white,),
                  Text("Download S3:E1",style: TextStyle(color: Colors.white,),),
                ],
              ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ReadMoreText(
                'Tom and Jerry is an American animated media franchise and series of comedy short films'
                    ' created in 1940 by William Hanna and Joseph Barbera.'
                    ' Best known for its 161 theatrical short films by Metro-Goldwyn-Mayer,'
                    ' the series centers on the enmity between the titular characters'
                    ' of a cat named Tom and a mouse named Jerry.',
                trimMode: TrimMode.Line,
                trimLines: 2,
                colorClickableText: Colors.blue,
                trimCollapsedText: 'Show more',
                trimExpandedText: 'Show less',
                moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,color: Colors.blue),
              ),
            ),

            Row(
              children: [
              Padding(
                padding: const EdgeInsets.only(left: 40.0),
                child: Column(
                  children: [
                    Icon(Icons.add),
                    Text("My List"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 60.0),
                child: Column(
                  children: [
                    Icon(Icons.thumb_up),
                    Text("Rate"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 70.0),
                child: Column(
                  children: [
                    Icon(Icons.download),
                    Text("Download"),
                    Text("Season 3"),
                  ],
                ),
              )
            ],),
            Divider(),
          ],
        ),
      )
    );
  }
}
