final Map<String, Map<String, Map<String, String>>>
listScrollAnimationWidgets = {
  "14. Animations": {
    "AnimatedContainer": {
      "description":
          "A container that automatically animates between old and new values when they change.",
      "syntax": """AnimatedContainer(
  duration: Duration(seconds: 1),
  width: isSelected ? 200.0 : 100.0,
  height: isSelected ? 100.0 : 200.0,
  color: isSelected ? Colors.blue : Colors.red,
  child: Center(child: Text('Animated')),
);""",
    },
    "AnimatedOpacity": {
      "description": "Fade a widget in and out by animating its opacity.",
      "syntax": """AnimatedOpacity(
  opacity: _visible ? 1.0 : 0.0,
  duration: Duration(seconds: 1),
  child: Text('Fade Me'),
);""",
    },
    "AnimatedCrossFade": {
      "description":
          "Cross-fades between two children and animates the size and fade.",
      "syntax": """AnimatedCrossFade(
  firstChild: Text('First'),
  secondChild: Text('Second'),
  crossFadeState: _showFirst ? CrossFadeState.showFirst : CrossFadeState.showSecond,
  duration: Duration(seconds: 1),
);""",
    },
    "AnimatedSwitcher": {
      "description":
          "Switches between widgets with a fade or custom transition.",
      "syntax": """AnimatedSwitcher(
  duration: Duration(seconds: 1),
  child: _showFirst
      ? Text('First', key: ValueKey(1))
      : Text('Second', key: ValueKey(2)),
);""",
    },
    "AnimatedBuilder": {
      "description":
          "Useful for building widgets with animation and avoiding rebuilds of static child widgets.",
      "syntax": """AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    return Transform.rotate(
      angle: _controller.value * 2 * 3.14,
      child: child,
    );
  },
  child: Icon(Icons.refresh),
);""",
    },
    "AnimatedIcon": {
      "description":
          "An icon that can animate between predefined pairs of icons.",
      "syntax": """AnimatedIcon(
  icon: AnimatedIcons.menu_close,
  progress: _controller,
);""",
    },
    "FadeTransition": {
      "description": "A transition that animates the opacity of a widget.",
      "syntax": """FadeTransition(
  opacity: _animation,
  child: Text('Fading Text'),
);""",
    },
    "ScaleTransition": {
      "description": "A transition that animates the scale of a widget.",
      "syntax": """ScaleTransition(
  scale: _animation,
  child: Icon(Icons.star),
);""",
    },
    "SlideTransition": {
      "description":
          "Animates a widget's position relative to its normal position.",
      "syntax": """SlideTransition(
  position: _offsetAnimation,
  child: Text('Slide Me'),
);""",
    },
    "RotationTransition": {
      "description": "Animates the rotation of a widget.",
      "syntax": """RotationTransition(
  turns: _animation,
  child: Icon(Icons.rotate_right),
);""",
    },
    "SizeTransition": {
      "description": "Animates the size of a widget along a given axis.",
      "syntax": """SizeTransition(
  sizeFactor: _animation,
  axis: Axis.vertical,
  child: Text('Resize Me'),
);""",
    },
    "PositionedTransition": {
      "description":
          "Animated version of Positioned that transitions its position over time.",
      "syntax": """PositionedTransition(
  rect: _relativeRectAnimation,
  child: Container(color: Colors.blue, width: 100, height: 100),
);""",
    },
    "AlignTransition": {
      "description": "Animates changes in alignment of a child within itself.",
      "syntax": """AlignTransition(
  alignment: _alignmentAnimation,
  child: Icon(Icons.star),
);""",
    },
    "TweenAnimationBuilder": {
      "description": "A builder that animates a value over time using a Tween.",
      "syntax": """TweenAnimationBuilder<double>(
  tween: Tween(begin: 0.0, end: 1.0),
  duration: Duration(seconds: 1),
  builder: (context, value, child) {
    return Opacity(
      opacity: value,
      child: child,
    );
  },
  child: Text('Tween Animation'),
);""",
    },
    "Hero": {
      "description": "Used to animate a widget from one screen to another.",
      "syntax": """Hero(
  tag: 'heroTag',
  child: Image.asset('assets/logo.png'),
);""",
    },
  },
  "15. Lists & Grids": {
    "ListView": {
      "description": "A scrollable list of widgets arranged linearly.",
      "syntax": """ListView(
  children: [
    Text('Item 1'),
    Text('Item 2'),
  ],
)""",
    },
    "ListView.builder": {
      "description":
          "A scrollable, lazily built list based on a builder function.",
      "syntax": """ListView.builder(
  itemCount: 10,
  itemBuilder: (context, index) {
    return ListTile(
      title: Text('Item \$index'),
    );
  },
)""",
    },
    "ListView.separated": {
      "description": "A ListView with separators between items.",
      "syntax": """ListView.separated(
  itemCount: 5,
  itemBuilder: (context, index) => ListTile(title: Text('Item \$index')),
  separatorBuilder: (context, index) => Divider(),
)""",
    },
    "GridView": {
      "description": "A scrollable 2D array of widgets.",
      "syntax": """GridView.count(
  crossAxisCount: 2,
  children: List.generate(4, (index) {
    return Center(
      child: Text('Item \$index'),
    );
  }),
)""",
    },
    "GridView.builder": {
      "description":
          "A scrollable, lazily built grid using a builder function.",
      "syntax": """GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  itemCount: 6,
  itemBuilder: (context, index) {
    return Card(
      child: Center(child: Text('Item \$index')),
    );
  },
)""",
    },
    "ListTile": {
      "description":
          "A single fixed-height row that typically contains some text and an optional icon.",
      "syntax": """ListTile(
  leading: Icon(Icons.account_circle),
  title: Text('Title'),
  subtitle: Text('Subtitle'),
  trailing: Icon(Icons.more_vert),
)""",
    },
  },
  "16. Scrolling Widgets": {
    "SingleChildScrollView": {
      "description":
          "A box in which a single widget can be scrolled. Useful for vertical or horizontal scrolling of a single child.",
      "syntax": """SingleChildScrollView(
  child: Column(
    children: [
      Text('Item 1'),
      Text('Item 2'),
    ],
  ),
)""",
    },
    "ListView": {
      "description":
          "A scrollable list of widgets arranged linearly. It can scroll vertically or horizontally.",
      "syntax": """ListView(
  children: [
    Text('Item 1'),
    Text('Item 2'),
  ],
)""",
    },
    "GridView": {
      "description":
          "A scrollable 2D array of widgets. Supports lazy loading and scrolling in two directions.",
      "syntax": """GridView.count(
  crossAxisCount: 2,
  children: List.generate(4, (index) {
    return Center(child: Text('Item \$index'));
  }),
)""",
    },
    "PageView": {
      "description":
          "A scrollable list that works page by page, like a carousel.",
      "syntax": """PageView(
  children: [
    Container(color: Colors.red),
    Container(color: Colors.blue),
  ],
)""",
    },
    "Scrollbar": {
      "description":
          "A Material Design scrollbar. Wrap around scrollable widgets to show a draggable scrollbar.",
      "syntax": """Scrollbar(
  child: ListView.builder(
    itemCount: 20,
    itemBuilder: (context, index) => ListTile(title: Text('Item \$index')),
  ),
)""",
    },
    "CustomScrollView": {
      "description":
          "A ScrollView that creates custom scroll effects using slivers.",
      "syntax": """CustomScrollView(
  slivers: [
    SliverAppBar(
      floating: true,
      expandedHeight: 200,
      flexibleSpace: FlexibleSpaceBar(title: Text('SliverAppBar')),
    ),
    SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => ListTile(title: Text('Item \$index')),
        childCount: 10,
      ),
    ),
  ],
)""",
    },
    "NestedScrollView": {
      "description":
          "A scrolling view that integrates with a nested scrollable area like a SliverAppBar and TabBarView.",
      "syntax": """NestedScrollView(
  headerSliverBuilder: (context, innerBoxIsScrolled) => [
    SliverAppBar(
      expandedHeight: 200,
      floating: false,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(title: Text('Nested Scroll')),
    ),
  ],
  body: ListView.builder(
    itemCount: 20,
    itemBuilder: (context, index) => ListTile(title: Text('Item \$index')),
  ),
)""",
    },
  },
};
