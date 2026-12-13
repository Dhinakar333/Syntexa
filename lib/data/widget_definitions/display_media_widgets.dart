final Map<String, Map<String, Map<String, String>>> displayMediaWidgets = {
  "3. Icons": {
    "Icon": {
      "description":
          "A graphical symbol used to represent actions or content. Commonly used in buttons and UI elements.",
      "syntax": """Icon(
  Icons.favorite,
  color: Colors.pink,
  size: 30.0,
)""",
    },
    "IconButton": {
      "description":
          "A clickable button that contains an icon and triggers an action when pressed.",
      "syntax": """IconButton(
  icon: Icon(Icons.thumb_up),
  color: Colors.blue,
  onPressed: () {
    print('Liked!');
  },
)""",
    },
    "Icons": {
      "description":
          "A collection of predefined Material Design icons available in Flutter.",
      "syntax": """// Example usage
Row(
  children: [
    Icon(Icons.home),
    Icon(Icons.settings),
    Icon(Icons.phone),
  ],
)""",
    },
    "ImageIcon": {
      "description":
          "An icon based on an image rather than a glyph from the built-in icon set.",
      "syntax": """ImageIcon(
  AssetImage('assets/icon.png'),
  size: 30,
  color: Colors.green,
)""",
    },
  },
  "4. Media": {
    "Image": {
      "description":
          "A widget that displays an image from various sources such as assets, files, or the internet.",
      "syntax": """Image.asset(
  'assets/images/sample.png',
  width: 100,
  height: 100,
  fit: BoxFit.cover,
)""",
    },
    "FadeInImage": {
      "description":
          "A widget that displays a placeholder image while the target image loads and fades it in once loaded.",
      "syntax": """FadeInImage.assetNetwork(
  placeholder: 'assets/loading.gif',
  image: 'https://example.com/image.jpg',
  width: 200,
  height: 200,
)""",
    },
    "VideoPlayer": {
      "description":
          "A widget from the `video_player` package that plays video from assets or network.",
      "syntax":
          """VideoPlayerController _controller = VideoPlayerController.asset(
  'assets/videos/sample.mp4',
);

VideoPlayer(_controller)""",
    },
    "AudioPlayer": {
      "description":
          "Used with packages like `audioplayers`, it plays audio from assets or network sources.",
      "syntax": """AudioPlayer audioPlayer = AudioPlayer();
audioPlayer.play('https://example.com/audio.mp3');""",
    },
    "Camera": {
      "description":
          "Accesses and displays a live camera preview using the `camera` package.",
      "syntax": """CameraController _controller = CameraController(
  cameras[0],
  ResolutionPreset.high,
);

CameraPreview(_controller)""",
    },
  },
  "9. Display": {
    "Text": {
      "description":
          "A widget that displays a string of text with single style.",
      "syntax": """Text(
  'Hello, Flutter!',
  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
)""",
    },
    "RichText": {
      "description": "Displays text with multiple styles using TextSpan.",
      "syntax": """RichText(
  text: TextSpan(
    text: 'Hello ',
    style: TextStyle(color: Colors.black),
    children: [
      TextSpan(
        text: 'Flutter',
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
      ),
    ],
  ),
)""",
    },
    "ListTile": {
      "description":
          "A single fixed-height row that typically contains text and icons.",
      "syntax": """ListTile(
  leading: Icon(Icons.person),
  title: Text('John Doe'),
  subtitle: Text('Software Engineer'),
  trailing: Icon(Icons.arrow_forward),
  onTap: () {},
)""",
    },
    "Card": {
      "description":
          "A material design card: a panel with slightly rounded corners and elevation.",
      "syntax": """Card(
  elevation: 4,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('This is a card'),
  ),
)""",
    },
    "Tooltip": {
      "description":
          "Displays a message when the widget is long-pressed or hovered.",
      "syntax": """Tooltip(
  message: 'This is a tooltip',
  child: Icon(Icons.info),
)""",
    },
    "Divider": {
      "description": "A horizontal line used to separate content.",
      "syntax": """Divider(
  color: Colors.grey,
  thickness: 1,
)""",
    },
    "Chip": {
      "description":
          "A material design chip, often used for tags or contact elements.",
      "syntax": """Chip(
  avatar: CircleAvatar(
    backgroundColor: Colors.grey.shade800,
    child: Text('A'),
  ),
  label: Text('Alex'),
)""",
    },
    "CircleAvatar": {
      "description": "Typically used to show a circular profile image.",
      "syntax": """CircleAvatar(
  backgroundImage: NetworkImage('https://example.com/avatar.png'),
  radius: 30,
)""",
    },
    "Badge": {
      "description":
          "Displays a small badge (requires external packages like badges).",
      "syntax": """Badge(
  label: Text('3'),
  child: Icon(Icons.notifications),
)""",
    },
  },
  "22. Assets & Images": {
    "Image": {
      "description":
          "A widget that displays an image. It supports various sources such as assets, files, memory, or network.",
      "syntax": """Image.asset('assets/images/logo.png')""",
    },
    "Image.asset": {
      "description": "Displays an image from the project's bundled assets.",
      "syntax": """Image.asset(
  'assets/images/picture.jpg',
  width: 200,
  height: 200,
  fit: BoxFit.cover,
)""",
    },
    "Image.network": {
      "description": "Displays an image from the internet.",
      "syntax": """Image.network(
  'https://example.com/image.png',
  loadingBuilder: (context, child, progress) {
    return progress == null ? child : CircularProgressIndicator();
  },
)""",
    },
    "Image.file": {
      "description": "Displays an image from the local file system.",
      "syntax": """Image.file(
  File('path/to/image.png'),
  width: 100,
  height: 100,
)""",
    },
    "Image.memory": {
      "description": "Displays an image from memory as a Uint8List.",
      "syntax": """Image.memory(
  bytes,
  width: 100,
  height: 100,
)""",
    },
    "FadeInImage": {
      "description":
          "A widget that displays a placeholder image until the target image is loaded.",
      "syntax": """FadeInImage.assetNetwork(
  placeholder: 'assets/loading.gif',
  image: 'https://example.com/image.jpg',
  width: 200,
  height: 200,
)""",
    },
    "AssetImage": {
      "description": "A provider that loads images from the asset bundle.",
      "syntax": """AssetImage('assets/images/sample.png')""",
    },
    "NetworkImage": {
      "description": "A provider that loads images from the internet.",
      "syntax": """NetworkImage('https://example.com/image.png')""",
    },
    "FileImage": {
      "description": "A provider that loads images from a file.",
      "syntax": """FileImage(File('path/to/image.jpg'))""",
    },
    "MemoryImage": {
      "description": "A provider that loads images from memory.",
      "syntax": """MemoryImage(bytes)""",
    },
  },
  "24. Painting & Effects": {
    "Opacity": {
      "description": "Makes its child partially transparent.",
      "syntax": """Opacity(
  opacity: 0.5,
  child: Text('Semi-transparent'),
)""",
    },
    "Transform": {
      "description":
          "Applies a transformation (e.g., rotate, scale) to its child.",
      "syntax": """Transform.rotate(
  angle: math.pi / 4,
  child: Container(
    color: Colors.green,
    width: 100,
    height: 100,
  ),
)""",
    },
    "BackdropFilter": {
      "description":
          "Applies a filter to the existing painted content and then paints the child.",
      "syntax": """BackdropFilter(
  filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
  child: Container(
    color: Colors.black.withOpacity(0),
  ),
)""",
    },
    "ClipRRect": {
      "description": "Clips its child using a rounded rectangle.",
      "syntax": """ClipRRect(
  borderRadius: BorderRadius.circular(20),
  child: Image.asset('assets/image.png'),
)""",
    },
    "ClipOval": {
      "description": "Clips its child to a circular or oval shape.",
      "syntax": """ClipOval(
  child: Image.asset('assets/profile.jpg'),
)""",
    },
    "CustomPaint": {
      "description":
          "Provides a canvas on which to draw during the paint phase.",
      "syntax": """CustomPaint(
  painter: MyPainter(),
  child: Container(),
)""",
    },
    "ShaderMask": {
      "description": "Applies a shader to its child.",
      "syntax": """ShaderMask(
  shaderCallback: (Rect bounds) {
    return LinearGradient(
      colors: [Colors.red, Colors.yellow],
    ).createShader(bounds);
  },
  child: Text('Gradient Text', style: TextStyle(fontSize: 40)),
)""",
    },
  },
};
