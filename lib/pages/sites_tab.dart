import 'package:flutter/material.dart';

class SitesTab extends StatelessWidget {
  const SitesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        SiteCard(
          name: 'البتراء',
          desc: 'مدينة أثرية تاريخية من عجائب الدنيا السبع.',
          image: 'assets/images/petra.jpg',
          details:
              'البتراء هي مدينة أثرية وردية اللون محفورة في الصخور، وتعتبر من عجائب الدنيا السبع. تتميز بالمعابد، المقابر، والمسارات المائية القديمة، وتوفر تجربة سياحية رائعة لاستكشاف التاريخ والنحت الصخري.',
        ),
        SiteCard(
          name: 'البحر الميت',
          desc: 'أخفض نقطة على سطح الأرض.',
          image: 'assets/images/dead_sea.jpg',
          details:
              'البحر الميت هو أخفض نقطة على سطح الأرض ويشتهر بمياهه المالحة وخصائصه العلاجية. يمكن للزوار الاستمتاع بالطفو على سطح الماء وتجربة الطين الغني بالمعادن.',
        ),
        SiteCard(
          name: 'جرش',
          desc: 'مدينة رومانية أثرية مشهورة عالميًا.',
          image: 'assets/images/jerash.jpg',
          details:
              'جرش تحتوي على آثار رومانية كاملة بما في ذلك الأعمدة، المسرح، والشوارع المرصوفة. تُعد واحدة من أفضل المدن الرومانية المحفوظة في الشرق الأوسط، وتمنح الزوار لمحة عن الحضارة الرومانية.',
        ),
        SiteCard(
          name: 'وادي رم',
          desc: 'صحراء ساحرة بمناظر طبيعية خلابة.',
          image: 'assets/images/wadi_rum.jpg',
          details:
              'وادي رم، المعروف بوادي القمر، يقدم تجربة صحراوية ساحرة. يمكن للزوار ركوب الجمال أو سيارات الدفع الرباعي لاستكشاف الكثبان الرملية والتكوينات الصخرية الرائعة.',
        ),
        SiteCard(
          name: 'جبل القلعة - عمان',
          desc: 'موقع أثري يطل على العاصمة عمان.',
          image: 'assets/images/amman_citadel.jpg',
          details:
              'جبل القلعة هو موقع أثري يضم بقايا معابد وقصور تاريخية ويطل على مدينة عمان. يوفر فرصة للتعرف على التاريخ الأردني القديم ومشاهدة مناظر بانورامية للمدينة.',
        ),
      ],
    );
  }
}

class SiteCard extends StatelessWidget {
  final String name;
  final String desc;
  final String image;
  final String details;

  const SiteCard({
    super.key,
    required this.name,
    required this.desc,
    required this.image,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // صورة المعلم
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(image, height: 180, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(desc, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E88E5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 14,
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SiteDetailsPage(
                            name: name,
                            image: image,
                            details: details,
                          ),
                        ),
                      );
                    },
                    child: const Text('المزيد'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// صفحة تفاصيل كل معلم
class SiteDetailsPage extends StatelessWidget {
  final String name;
  final String image;
  final String details;

  const SiteDetailsPage({
    super.key,
    required this.name,
    required this.image,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: const Color(0xFF1E88E5),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(image, height: 220, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
          Text(details, style: const TextStyle(fontSize: 16, height: 1.6)),
        ],
      ),
    );
  }
}
