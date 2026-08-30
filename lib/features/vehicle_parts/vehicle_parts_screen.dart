import 'package:flutter/material.dart';

import '../../core/app_language.dart';
import '../../core/ads/ad_banner.dart';

const _green = Color(0xFF176B4D);

class VehiclePart {
  const VehiclePart({
    required this.image,
    required this.englishName,
    required this.amharicName,
    required this.englishDescription,
    required this.amharicDescription,
  });
  final String image;
  final String englishName;
  final String amharicName;
  final String englishDescription;
  final String amharicDescription;
}

const vehicleParts = [
  VehiclePart(
    image: 'piston',
    englishName: 'Engine piston',
    amharicName: 'የሞተር ፒስተን',
    englishDescription:
        'Moves inside the engine cylinder and transfers the pressure created by combustion to the crankshaft.',
    amharicDescription:
        'በሞተር ሲሊንደር ውስጥ ወደላይና ወደታች በመንቀሳቀስ በቃጠሎ የሚፈጠረውን ግፊት ወደ ክራንክሻፍት ያስተላልፋል።',
  ),
  VehiclePart(
    image: 'battery',
    englishName: 'Battery',
    amharicName: 'ባትሪ',
    englishDescription:
        'Stores electrical energy, powers the starter motor, and supports the vehicle electrical system.',
    amharicDescription:
        'የኤሌክትሪክ ኃይል ያከማቻል፣ ሞተሩን ለማስነሳት ስታርተሩን ያንቀሳቅሳል እና የመኪናውን ኤሌክትሪክ ስርዓት ይደግፋል።',
  ),
  VehiclePart(
    image: 'carburetor',
    englishName: 'Carburetor',
    amharicName: 'ካርበሪተር',
    englishDescription:
        'Mixes fuel and air in older petrol engines. Modern vehicles usually use electronic fuel injection instead.',
    amharicDescription:
        'በአሮጌ የቤንዚን ሞተሮች ውስጥ አየርና ነዳጅን ይቀላቅላል። አዳዲስ መኪኖች በአብዛኛው ኤሌክትሮኒክ ፊውል ኢንጀክሽን ይጠቀማሉ።',
  ),
  VehiclePart(
    image: 'radiator',
    englishName: 'Radiator',
    amharicName: 'ራዲያተር',
    englishDescription:
        'Removes heat from engine coolant by passing air across small tubes and fins.',
    amharicDescription: 'የሞተር ማቀዝቀዣውን ሙቀት በቀጫጭን ቱቦዎችና ፊኖች ላይ አየር በማሳለፍ ያስወግዳል።',
  ),
  VehiclePart(
    image: 'dashboard',
    englishName: 'Dashboard',
    amharicName: 'ዳሽቦርድ',
    englishDescription:
        'Holds the instruments, warning lights, controls, and information displays used by the driver.',
    amharicDescription:
        'ነጂው የሚጠቀምባቸውን መለኪያዎች፣ የማስጠንቀቂያ መብራቶች፣ መቆጣጠሪያዎችና ማሳያዎች ይይዛል።',
  ),
  VehiclePart(
    image: 'brakes',
    englishName: 'Brake system',
    amharicName: 'የብሬክ ስርዓት',
    englishDescription:
        'Slows or stops the vehicle by converting movement into heat through friction at the wheels.',
    amharicDescription:
        'በጎማዎቹ ላይ በሚፈጠር ግጭት እንቅስቃሴን ወደ ሙቀት በመቀየር መኪናውን ያዘገያል ወይም ያቆማል።',
  ),
  VehiclePart(
    image: 'enginfun',
    englishName: 'Engine cooling fan',
    amharicName: 'የሞተር ማቀዝቀዣ ፋን',
    englishDescription:
        'Draws air through the radiator when natural airflow is not enough to keep the engine cool.',
    amharicDescription:
        'ተፈጥሯዊ የአየር ፍሰት በቂ ባልሆነ ጊዜ አየርን በራዲያተሩ ውስጥ በማሳለፍ ሞተሩን ያቀዘቅዛል።',
  ),
  VehiclePart(
    image: 'sparkplug',
    englishName: 'Spark plug',
    amharicName: 'ስፓርክ ፕላግ / ካንዴላ',
    englishDescription:
        'Creates the electric spark that ignites the compressed air-fuel mixture in a petrol engine.',
    amharicDescription:
        'በቤንዚን ሞተር ውስጥ የታመቀውን የአየርና ነዳጅ ድብልቅ የሚያቀጣጥል የኤሌክትሪክ ብልጭታ ይፈጥራል።',
  ),
  VehiclePart(
    image: 'sidemirror',
    englishName: 'Side mirror',
    amharicName: 'የጎን መስታወት',
    englishDescription:
        'Lets the driver observe traffic behind and beside the vehicle. It must be adjusted before driving.',
    amharicDescription:
        'ነጂው ከመኪናው ኋላና ጎን ያለውን ትራፊክ እንዲያይ ይረዳል፤ ከመንዳት በፊት መስተካከል አለበት።',
  ),
  VehiclePart(
    image: 'gearchangerm',
    englishName: 'Manual transmission',
    amharicName: 'ማኑዋል ማርሽ',
    englishDescription:
        'Allows the driver to select gear ratios using the clutch pedal and gear lever.',
    amharicDescription:
        'ነጂው የክላች ፔዳልና የማርሽ ዘንግ በመጠቀም ተስማሚውን የማርሽ ሬሾ እንዲመርጥ ያስችላል።',
  ),
  VehiclePart(
    image: 'gearchangera',
    englishName: 'Automatic transmission',
    amharicName: 'አውቶማቲክ ማርሽ',
    englishDescription:
        'Changes gear ratios automatically according to speed, load, and accelerator input.',
    amharicDescription: 'እንደ ፍጥነት፣ ጭነትና የአክስሌሬተር ግብዓት የማርሽ ሬሾን በራሱ ይቀይራል።',
  ),
  VehiclePart(
    image: 'camshaft',
    englishName: 'Camshaft',
    amharicName: 'ካምሻፍት',
    englishDescription:
        'Opens and closes the engine intake and exhaust valves at precisely timed intervals.',
    amharicDescription: 'የሞተሩን የአየር መግቢያና የጭስ መውጫ ቫልቮች በትክክለኛው ጊዜ ይከፍታል ይዘጋል።',
  ),
  VehiclePart(
    image: 'clutches',
    englishName: 'Clutch',
    amharicName: 'ክላች',
    englishDescription:
        'Temporarily connects or disconnects engine power from the transmission for smooth starts and gear changes.',
    amharicDescription:
        'ለስላሳ አነሳስና የማርሽ ቅያሬ የሞተሩን ኃይል ከትራንስሚሽኑ ለጊዜው ያገናኛል ወይም ይለያል።',
  ),
  VehiclePart(
    image: 'balestra',
    englishName: 'Leaf spring',
    amharicName: 'ቅጠል ስፕሪንግ / ባሌስትራ',
    englishDescription:
        'A layered suspension spring commonly used on trucks to carry load and absorb road shocks.',
    amharicDescription:
        'በጭነት መኪኖች ላይ በብዛት የሚገኝ፣ ጭነትን የሚሸከምና የመንገድ ንቅናቄን የሚቀንስ ተደራራቢ ስፕሪንግ ነው።',
  ),
  VehiclePart(
    image: 'body',
    englishName: 'Vehicle body',
    amharicName: 'የመኪና ቦዲ',
    englishDescription:
        'The exterior structure that encloses occupants and cargo and carries doors, windows, and body panels.',
    amharicDescription:
        'ተሳፋሪዎችንና ጭነትን የሚከልል፣ በሮችን፣ መስኮቶችንና የውጭ ፓነሎችን የሚይዝ የመኪናው ውጫዊ መዋቅር ነው።',
  ),
  VehiclePart(
    image: 'differential',
    englishName: 'Differential',
    amharicName: 'ዲፈረንሻል',
    englishDescription:
        'Divides drive torque and allows left and right wheels to rotate at different speeds while turning.',
    amharicDescription:
        'የመንዳት ኃይልን በመክፈል መኪናው ሲታጠፍ የግራና የቀኝ ጎማዎች በተለያየ ፍጥነት እንዲዞሩ ያስችላል።',
  ),
  VehiclePart(
    image: 'fuse',
    englishName: 'Electrical fuse',
    amharicName: 'ፊውዝ',
    englishDescription:
        'Protects wiring and electrical equipment by breaking the circuit when current becomes excessive.',
    amharicDescription:
        'የኤሌክትሪክ ፍሰት ከመጠን ሲያልፍ ወረዳውን በመቁረጥ ሽቦዎችንና መሳሪያዎችን ከመቃጠል ይጠብቃል።',
  ),
  VehiclePart(
    image: 'handbreak',
    englishName: 'Parking brake',
    amharicName: 'የመኪና ማቆሚያ ብሬክ',
    englishDescription:
        'Holds a parked vehicle in place and provides a mechanically independent backup on many vehicles.',
    amharicDescription:
        'የቆመ መኪና እንዳይንቀሳቀስ ይይዛል፤ በብዙ መኪኖች ላይ ከዋናው ብሬክ የተለየ ሜካኒካዊ መጠባበቂያ ነው።',
  ),
  VehiclePart(
    image: 'spring',
    englishName: 'Coil spring',
    amharicName: 'የሽቦ ስፕሪንግ',
    englishDescription:
        'Supports vehicle weight and absorbs vertical movement caused by uneven road surfaces.',
    amharicDescription:
        'የመኪናውን ክብደት ይሸከማል እና ባልተስተካከለ መንገድ የሚፈጠረውን ወደላይና ወደታች እንቅስቃሴ ይቀንሳል።',
  ),
  VehiclePart(
    image: 'tyre',
    englishName: 'Tyre',
    amharicName: 'ጎማ',
    englishDescription:
        'Provides grip, supports vehicle load, absorbs small road shocks, and transfers steering, braking, and drive forces.',
    amharicDescription:
        'ከመንገድ ጋር መያያዝ ይፈጥራል፣ ክብደት ይሸከማል፣ ንቅናቄ ይቀንሳል እና የመሪ፣ የብሬክና የመንዳት ኃይሎችን ያስተላልፋል።',
  ),
];

class VehiclePartsScreen extends StatefulWidget {
  const VehiclePartsScreen({super.key});

  @override
  State<VehiclePartsScreen> createState() => _VehiclePartsScreenState();
}

class _VehiclePartsScreenState extends State<VehiclePartsScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final language = AppLanguageScope.of(context);
    final amharic = language.isAmharic;
    final filtered = vehicleParts.where((part) {
      final haystack = '${part.englishName} ${part.amharicName}'.toLowerCase();
      return haystack.contains(query.toLowerCase());
    }).toList();
    return Scaffold(
      bottomNavigationBar: const AdBanner(),
      appBar: AppBar(title: Text(amharic ? 'የመኪና ክፍሎች' : 'Vehicle parts')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBar(
              leading: const Icon(Icons.search),
              hintText: amharic ? 'ክፍል ይፈልጉ' : 'Search parts',
              onChanged: (value) => setState(() => query = value),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: .82,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final part = filtered[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VehiclePartDetailScreen(part: part),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ColoredBox(
                            color: Colors.white,
                            child: Image.asset(
                              'assets/images/${part.image}.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            amharic ? part.amharicName : part.englishName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class VehiclePartDetailScreen extends StatelessWidget {
  const VehiclePartDetailScreen({super.key, required this.part});
  final VehiclePart part;

  @override
  Widget build(BuildContext context) {
    final amharic = AppLanguageScope.of(context).isAmharic;
    final title = amharic ? part.amharicName : part.englishName;
    final description = amharic
        ? part.amharicDescription
        : part.englishDescription;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 250,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.asset(
              'assets/images/${part.image}.png',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(description, style: const TextStyle(fontSize: 17, height: 1.6)),
          const SizedBox(height: 20),
          Text(
            amharic ? part.englishName : part.amharicName,
            style: const TextStyle(color: _green, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
