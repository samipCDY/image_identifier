import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

void main() => runApp(const CNPExploreeApp());

const Color cnpGreen = Color(0xFF3CB043);

final Map<String, Map<String, dynamic>> animalData = {
  'Tiger': {
    'emoji': '🐯',
    'scientificName': 'Panthera tigris tigris',
    'conservationStatus': 'Endangered',
    'statusColor': Colors.red,
    'habitat': 'Dense forests, grasslands, and wetlands of Chitwan.',
    'diet': 'Carnivore — mainly deer, wild boar, and buffalo.',
    'facts': [
      'Nepal has over 350 wild tigers, up from 121 in 2009.',
      'A tiger\'s roar can be heard up to 3 km away.',
      'No two tigers have the same stripe pattern.',
      'They are excellent swimmers and love water.',
      'Chitwan is one of the best places in Asia to spot wild tigers.',
    ],
  },
  'Elephant': {
    'emoji': '🐘',
    'scientificName': 'Elephas maximus',
    'conservationStatus': 'Endangered',
    'statusColor': Colors.red,
    'habitat': 'Tropical forests and grasslands along river valleys.',
    'diet': 'Herbivore — grasses, bark, fruits, and roots.',
    'facts': [
      'An elephant eats up to 150 kg of food per day.',
      'They can recognize themselves in a mirror.',
      'Elephants mourn their dead and show empathy.',
      'Their trunk has over 40,000 muscles.',
      'Chitwan uses trained elephants for anti-poaching patrols.',
    ],
  },
  'Rhino': {
    'emoji': '🦏',
    'scientificName': 'Rhinoceros unicornis',
    'conservationStatus': 'Vulnerable',
    'statusColor': Colors.orange,
    'habitat': 'Tall grasslands and riverine forests of the Terai.',
    'diet': 'Herbivore — grasses, leaves, fruits, and aquatic plants.',
    'facts': [
      'Nepal\'s one-horned rhino population has grown to over 750.',
      'Their horn is made of keratin, the same as human nails.',
      'Rhinos can run up to 55 km/h despite their size.',
      'They have poor eyesight but an excellent sense of smell.',
      'Chitwan is a global success story for rhino conservation.',
    ],
  },
  'Mugger Crocodile': {
    'emoji': '🐊',
    'scientificName': 'Crocodylus palustris',
    'conservationStatus': 'Vulnerable',
    'statusColor': Colors.orange,
    'habitat': 'Freshwater rivers, lakes, and marshes of Chitwan.',
    'diet': 'Carnivore — fish, frogs, birds, and small mammals.',
    'facts': [
      'Mugger crocodiles can live up to 100 years.',
      'They are one of the most social crocodile species.',
      'Females lay 25–30 eggs and guard the nest fiercely.',
      'They can go months without food.',
      'The Rapti River in Chitwan is a key mugger habitat.',
    ],
  },
  'Gharial': {
    'emoji': '🐊',
    'scientificName': 'Gavialis gangeticus',
    'conservationStatus': 'Critically Endangered',
    'statusColor': Colors.red,
    'habitat': 'Deep, fast-flowing rivers like the Narayani in Chitwan.',
    'diet': 'Carnivore — almost exclusively fish.',
    'facts': [
      'Gharials are one of the most critically endangered reptiles.',
      'Their long narrow snout is perfectly adapted for catching fish.',
      'Males develop a bulbous growth (ghara) on their snout.',
      'They can grow up to 6 metres long.',
      'Chitwan\'s Narayani River is one of their last safe havens.',
    ],
  },
};

class CNPExploreeApp extends StatelessWidget {
  const CNPExploreeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CNP Exploree',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: cnpGreen,
        fontFamily: 'Poppins',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 0;
  int _carouselIndex = 0;

  final List<Map<String, dynamic>> activities = [
    {'title': 'Jeep Safari', 'icon': Icons.directions_car},
    {'title': 'Bird Watching', 'icon': Icons.flutter_dash},
    {'title': 'Jungle Walk', 'icon': Icons.forest},
    {'title': 'Tharu Museum', 'icon': Icons.museum},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: cnpGreen,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.eco, color: cnpGreen, size: 28),
          ),
        ),
        title: const Text(
          'CNP EXPLOREE',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 20,
            letterSpacing: 1.5,
            fontFamily: 'Poppins',
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('About CNP Exploree'),
                  content: const Text(
                    'Explore the wildlife of Chitwan National Park.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar with camera icon
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                            fontFamily: 'Poppins',
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                        style: TextStyle(fontFamily: 'Poppins'),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.camera_alt, color: Colors.grey),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => const UniversalDetectorSheet(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Carousel
            Stack(
              children: [
                Container(
                  height: 220,
                  color: Colors.grey.shade300,
                  child: Center(
                    child: Icon(
                      Icons.landscape,
                      size: 80,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ),
                Positioned(
                  left: 8,
                  top: 90,
                  child: CircleAvatar(
                    backgroundColor: Colors.white54,
                    child: IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () => setState(() {
                        if (_carouselIndex > 0) _carouselIndex--;
                      }),
                    ),
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 90,
                  child: CircleAvatar(
                    backgroundColor: Colors.white54,
                    child: IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () => setState(() {
                        if (_carouselIndex < 4) _carouselIndex++;
                      }),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (i) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: i == _carouselIndex ? 12 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i == _carouselIndex
                              ? cnpGreen
                              : Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                'Activities',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                ),
              ),
            ),

            ...activities.map(
              (a) => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade200,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 70,
                        height: 70,
                        color: Colors.grey.shade300,
                        child: Icon(
                          a['icon'],
                          size: 36,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                    title: Text(
                      a['title'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cnpGreen,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Book',
                        style: TextStyle(fontFamily: 'Poppins'),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: cnpGreen,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(fontFamily: 'Poppins'),
        onTap: (i) => setState(() => _currentTab = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notice',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class UniversalDetectorSheet extends StatefulWidget {
  const UniversalDetectorSheet({super.key});
  @override
  State<UniversalDetectorSheet> createState() => _UniversalDetectorSheetState();
}

class _UniversalDetectorSheetState extends State<UniversalDetectorSheet> {
  File? _image;
  bool _isScanning = false;
  String? _detectedAnimal;
  double _confidence = 0.0;
  Interpreter? _interpreter;
  List<String>? _labels;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/animal_model.tflite');
      final labelData = await DefaultAssetBundle.of(
        context,
      ).loadString('assets/labels.txt');
      _labels = labelData.split('\n').where((s) => s.isNotEmpty).toList();
    } catch (e) {
      print('Error loading model: $e');
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      setState(() {
        _image = File(picked.path);
        _isScanning = true;
        _detectedAnimal = null;
      });
      await _runInference(_image!);
    }
  }

  void _resetScan() {
    setState(() {
      _image = null;
      _detectedAnimal = null;
      _confidence = 0.0;
      _isScanning = false;
    });
  }

  Future<void> _runInference(File imageFile) async {
    if (_interpreter == null || _labels == null) return;

    final imageData = await imageFile.readAsBytes();
    img.Image? originalImage = img.decodeImage(imageData);
    img.Image resizedImage = img.copyResize(
      originalImage!,
      width: 224,
      height: 224,
    );

    var input = Float32List(1 * 224 * 224 * 3);
    var buffer = Float32List.view(input.buffer);
    int pixelIndex = 0;
    for (var y = 0; y < 224; y++) {
      for (var x = 0; x < 224; x++) {
        var pixel = resizedImage.getPixel(x, y);
        buffer[pixelIndex++] = pixel.r / 255.0;
        buffer[pixelIndex++] = pixel.g / 255.0;
        buffer[pixelIndex++] = pixel.b / 255.0;
      }
    }

    var output = List<double>.filled(
      _labels!.length,
      0,
    ).reshape([1, _labels!.length]);
    _interpreter!.run(input.reshape([1, 224, 224, 3]), output);

    List<double> probs = List<double>.from(output[0]);
    double maxVal = probs.reduce((a, b) => a > b ? a : b);
    int maxIndex = probs.indexOf(maxVal);

    setState(() {
      _isScanning = false;
      _confidence = maxVal;
      if (maxVal < 0.60) {
        _detectedAnimal = null;
      } else {
        _detectedAnimal = _labels![maxIndex];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      builder: (context, scrollController) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            // Drag handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.center_focus_weak, color: cnpGreen),
                  const SizedBox(width: 10),
                  const Text(
                    'Visual Identifier',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const Spacer(),
                  if (_image != null && !_isScanning)
                    IconButton(
                      icon: const Icon(Icons.refresh, color: cnpGreen),
                      tooltip: 'Scan another',
                      onPressed: _resetScan,
                    ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Image preview
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: _image != null
                          ? Image.file(
                              _image!,
                              height: 220,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              height: 220,
                              width: double.infinity,
                              color: Colors.grey.shade100,
                              child: const Icon(
                                Icons.image,
                                size: 80,
                                color: Colors.grey,
                              ),
                            ),
                    ),
                    const SizedBox(height: 20),

                    // Camera / Gallery buttons always visible
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _pickImage(ImageSource.camera),
                            icon: const Icon(Icons.camera),
                            label: const Text(
                              'Camera',
                              style: TextStyle(fontFamily: 'Poppins'),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: cnpGreen,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _pickImage(ImageSource.gallery),
                            icon: const Icon(Icons.photo_library),
                            label: const Text(
                              'Gallery',
                              style: TextStyle(fontFamily: 'Poppins'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Result section
                    if (_isScanning)
                      const Column(
                        children: [
                          CircularProgressIndicator(color: cnpGreen),
                          SizedBox(height: 12),
                          Text(
                            'Identifying animal...',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      )
                    else if (_image == null)
                      Text(
                        'Scan an animal to see its full details',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade500,
                          fontFamily: 'Poppins',
                        ),
                        textAlign: TextAlign.center,
                      )
                    else if (_detectedAnimal == null)
                      // ✅ Updated "not in database" message
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.orange.shade200),
                        ),
                        child: Column(
                          children: [
                            const Text('🔍', style: TextStyle(fontSize: 48)),
                            const SizedBox(height: 10),
                            const Text(
                              'Not in Our Database Yet',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Poppins',
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'This animal or object is not currently available '
                              'in our database. We are working hard to include '
                              'more wildlife of Chitwan National Park — it will '
                              'be added in a future update very soon!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Currently supported: Tiger, Elephant, Rhino, '
                              'Mugger Crocodile & Gharial.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: _resetScan,
                                icon: const Icon(Icons.refresh),
                                label: const Text(
                                  'Try Again',
                                  style: TextStyle(fontFamily: 'Poppins'),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      AnimalInfoCard(
                        animalName: _detectedAnimal!,
                        confidence: _confidence,
                        data:
                            animalData[_detectedAnimal!] ??
                            animalData['Tiger']!,
                        onScanAgain: _resetScan,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimalInfoCard extends StatelessWidget {
  final String animalName;
  final double confidence;
  final Map<String, dynamic> data;
  final VoidCallback onScanAgain;

  const AnimalInfoCard({
    super.key,
    required this.animalName,
    required this.confidence,
    required this.data,
    required this.onScanAgain,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cnpGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cnpGreen.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Text(data['emoji'], style: const TextStyle(fontSize: 56)),
              const SizedBox(height: 8),
              Text(
                animalName,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  fontFamily: 'Poppins',
                  color: cnpGreen,
                ),
              ),
              Text(
                data['scientificName'],
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey.shade600,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: data['statusColor'].withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: data['statusColor']),
                    ),
                    child: Text(
                      data['conservationStatus'],
                      style: TextStyle(
                        color: data['statusColor'],
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: cnpGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: cnpGreen),
                    ),
                    child: Text(
                      '${(confidence * 100).toStringAsFixed(1)}% match',
                      style: const TextStyle(
                        color: cnpGreen,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Diet & Habitat
        _infoSection(
          icon: Icons.restaurant,
          title: 'Diet & Habitat',
          content: '🍖 ${data['diet']}\n\n🌿 ${data['habitat']}',
        ),

        const SizedBox(height: 12),

        // Scientific Name
        _infoSection(
          icon: Icons.science,
          title: 'Scientific Name',
          content: data['scientificName'],
          isItalic: true,
        ),

        const SizedBox(height: 12),

        // Fun Facts
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.amber.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.amber, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Fun Facts',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ...(data['facts'] as List<String>).map(
                (fact) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '• ',
                        style: TextStyle(color: Colors.amber, fontSize: 18),
                      ),
                      Expanded(
                        child: Text(
                          fact,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Scan Another Animal button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: onScanAgain,
            icon: const Icon(Icons.refresh),
            label: const Text(
              'Scan Another Animal',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: cnpGreen,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _infoSection({
    required IconData icon,
    required String title,
    required String content,
    bool isItalic = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: cnpGreen, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
