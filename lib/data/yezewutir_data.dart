// lib/data/yezewutir_data.dart
import 'package:wudase_mariam/models/prayer_model.dart';

// THIS IS THE CORRECTED DATA STRUCTURE
final List<Prayer> yezewutirPrayerData = [
  // --- PRAYER 1: The Main Daily Prayer ---
  Prayer(
    id: 'yezewutir_tselot_basic', // Unique ID for the main prayer
    category: 'Daily',
    content: {
      'am': PrayerContent(
          title: 'የዘወትር ጸሎት',
          // ✅ THIS AMHARIC SECTION HAS BEEN UPDATED WITH YOUR NEW TEXT
          body: '''በጌታዬ በኢየሱስ ክርስቶስ ትምህርተ መስቀል ፊቴን እና መላ ሰውነቴን ሦስት ጊዜ አማትባለሁ። በስመ አብ ወወልድ ወመንፈስ ቅዱስ አሐዱ አምላክ አሜን(፫ ጊዜ ማማተብ)

፩፤ አንድ አምላክ በሚሆን በአብ በወልድ በመንፈስ ቅዱስ ስም ንጹሕ ልዩ ክቡር ጽሩይ በሆኑ በሦስትነት ወይም በሥላሴ እያመንኩና እየተማፀንኩ ጠላቴ ሰይጣንን እክድሃለሁ። በእዚች በእናቴ በቤተ ክርስቲያን ፊት ቆሜ እክድሃለሁ። ለዚህም ምስክሬ ማርያም ናት በዚህም ዓለም በወዲያኛውም ዓለም እሷን አምባ መጠጊያ አድርጌ እክድሃለሁ።

፪፤ አቤቱ እናመሰግንሃለን ፤ አቤቱ እናከብርሃለን ፤ አቤቱ እንገዛልሃለን ፤ አቤቱ ቅዱስ ስምህን እናመስግናለን ፤ ጉልበት ሁሉ የሚሰግድልህ ፤ አቤቱ እንሰግድልሃለን ፤ አንደበትም ሁሉ ላንተ ይገዛል ፤ የአምላኮች አምላክ ፤ የጌቶች ጌታ ፥ የንጉሦችም ንጉሥ አንተ ነህ። የሥጋም የነፍስም ፈጣሪ አንተ ነህ። እናንተስ በምትጸልዩበት ጊዜ እንዲህ ብላችሁ ጸልዩ ብሎ ቅዱስ ልጅህ እንዳስተማረን እንጠራሃለን።

አባታችን ሆይ በሰማያት የምትኖር ስምህ ይቀደስ መንግስትህ ትምጣ ፈቃድህ በሰማይ እንደሆነች እንዲሁም በምድር ትሁን።የዕለት እንጀራችንን ስጠን ዛሬ በደላችንንም ይቅር በለን፤ እኛም የበደሉንን ይቅር እንደምንል። አቤቱ ወደ ፈተናም አታግባን ከክፉ ሁሉ አድነን እንጂ መንግስት የአንተ ናትና ኃይል ክብር ምስጋና ለዘለዓለሙ አሜን።

እመቤታችን ቅድስት ድንግል ማርያም ሆይ፤ በመልአኩ በቅዱስ ገብርኤል ሰላምታ ሰላም እንልሻለን በሃሳብሽ ድንግል ነሽ፣ በሥጋሽም ድንግል ነሽ። የአሸናፊው የእግዚአብሔር እናት ሆይ፤ ሰላምታ ላንቺ ይገባሻል። ከሴቶች ሁሉ ተለይተሽ አንቺ የተባረክሽ ነሽና የማኅፀንሽም ፍሬ የተባረከ ነው። ጸጋን የተመላሽ ድንግል ሆይ ደስ ይበልሽ ልዑል እግዚአብሔር ካንቺ ጋር ነውና ከተወደደው ልጅሽ ከጌታችን መድኃኒትችን ከኢየሱስ ክርስቶስ ዘንድ ይቅርታን እና ምሕረትን ለምኝልን ኃጢአታችንን ያስተሰርይልን ዘንድ ለዘለዓለሙ አሜን።

አሸናፊ እግዚአብሔር ቅዱስ ቅዱስ ቅዱስ ተብለህ ትመሰገናለህ። ምስጋናህም በሰማይ በምድር የመላ ነው። ክርስቶስ ላንተ እንሰግድልሃለን ከሰማያዊ ከቸር አባትህ ጋራ አዳኝ ከሆነ ከመንፈስ ቅዱስም ጋራ እንሰግድልሃለን ወደዚህ ዓለም መጥተህ አድነኸናልና።

ለአብ ለወልድ ለመንፈስ ቅዱስ አንዲት ስግደት እሰግዳለሁ (3 ጊዜ በል) ። አንድ ሲሆን ሦስት ሦስት ሲሆኑ አንድ በአካል ሦስት ሲሆኑ በመለኮት አንድ ለሚሆኑ እሰግዳለሁ አምላክን ለወለደች ለእመቤታችን ለድንግል ማርያም እሰግዳለሁ፣ ዓለምን ሁሉ ለማዳን ሲል ኢየሱስ ክርስቶስ ለተሰቀለበት መስቀልም እስገዳለሁ። መስቀል ኃይላችን ነው ፣ ኃይላችን መስቀል ነው ፣ የሚያፀናን መስቀል ነው ፣ መስቀል ቤዛችን ነው ፣ አይሁድ ይክዱታል እኛ ግን እናምነዋለን ያመነውም እኛ በመስቀሉ እንድናለን ድነናልም።

ለአብ ምስጋና ይገባል፣ ለወልድም ምስጋና ይገባል፣ ለመንፈስ ቅዱስም ምስጋና ይገባል /3 ጊዜ በል/። አምላክን ለወለደች ለእመቤታችን ለድንግል ማርያም ምስጋና ይገባል። ለኢየሱስ ክርስቶስ መስቀልም ምስጋና ይገባል። ክርስቶስ በቸርነቱ ያስበን ዘንድ ዳግመኛም ፣ በመጣ ጊዜ እንዳያዳፍረን ፣ ስሙን ለማመስገን ያነቃን ዘንድ ፣ እርሱንም በማምለክ ያጸናን ዘንድ፣ እመቤታችን ጸሎታችንን አሳርጊልን ፣ ኃጢአታችንንም አስተሥርዩልን በጌታችን መንበር ፊት ጸሎታችንን አሳርጊልን ፣ ይህንን ኅብስት ላበላን ይህንንም ጽዋ ላጠጣን ምግባችንን እና ልብሳችንን ላዘጋጀልን ኃጢአታችንንም ሁሉ ለታገሠልን ቅዱስ ሥጋውን ክቡር ደሙን ለሰጠን እስከዚችም ሰዓት ላደረሰን ለእሱ ለልዑል እግዚአብሔር ፍፁም ምስጋና ይገባዋል ለወለደችውም ለድንግልም ምስጋና ይገባል። ለኢየሱስ ክርስቶስም መስቀልም ምስጋና ይገባል። የእግዚአብሔር ስሙ ፈጽሞ ይመሰገን ዘንድ ዘወትር በየጊዜያቱ እና በየሰዓቱ ምስጋና ይገባል።

እናታችን ማርያም ሆይ ሰላም ላንቺ ይሁን እያልን እንሰግድልሻለን እንማልድሻለን ከአዳኝ አውሬ ታድኝን ዘንድ ተማጽነንብሻል ስለ እናትሽ ስለ ሐና ብለሽ ስለ አባትሽ ስለ ኢያቄም ብለሽ ድንግል ማኅበራችንን ዛሬ ባርኪልን።

አምላክን በድንግልና የወለደች የእመቤታችን የማርያም ጸሎት ምርያምም አለች ነፍሴ እግዚአብሔርን ታላቅ ታደርገዋለች መንፈሴም በመድኃኒቴ በእግዚአብሔር ደስ ይላታል። የባሪያይቱን መዋረድ አይቷልና። እነሆ ከዛሬ ጀምሮ ትውልድ ሁሉ ያመሰግኑኛል። እርሱ ብርቱ የሚሆን ታላቅ ሥራን ለእኔ አድርጓልና ስሙም ቅዱስ ነው። ለሚፈሩትም ምሕረቱ ለልጅ ልጅ ነው ኃይልን በክንዱ አደረገ። በልባቸው አሳብ የሚኮሩ ትዕቢተኞችን በታተናቸው ብርቱዎችንም ከዙፋናቸው አዋረዳቸው የተዋረዱትንም ከፍ ከፍ አደረጋቸው የተራቡትንም በቸርነቱ አጠገባቸው ባለጠጎችንም ባዶ እጃቸውን ሰደዳቸው ምሕረቱን እንዲያስብ እስራኤል ባሪያውን ተቀበለ። ለአባቶቻችን ለአብርሃምና ለዘሩም እስከዘለዓለሙ ድረስ እንደተናገረው።'''
      ),
      'gez': PrayerContent(
          title: 'ጸሎት ዘዘወትር',
          body: '''አአትብ ገጽየ ወኲለንታየ በትእምርተመስቀል። በስመ አብ ወወልድ ወመንፈስ ቅዱስ አሐዱ አምላክ በቅድስት ሥላሴ እንዘ አአምን ወእትመኃጸን እክህደከ ሰይጣን በቅድመ ዛቲ እምየ ቅድስት ቤተክርስቲያን እንተ ይእቲ ስምእየ ማርያም ጽዮን ለዓለመ ዓለም።

ነአኩተከ እግዚኦ ወንሴብሓከ ንባርከከ እግዚኦ ወንትአመነከ ንስእለከ እግዚኦ ወናስተብቁዓከ ንገኒ ለከ እግዚኦ ወንትቀነይ ለስምከ ቅዱስ። ንሰግድ ለከ ኦ ዘለከ ይሰግድ ኩሉ ብርክ ወለከ ይትቀነይ ኩሉ ልሳን። አንተ ውእቱ አምላክ አማልክት ውእግዚኣ አጋእዝት ወንጉሰ ነገስት ኣምላክ አንተ ለኩሉ ዘሥጋ ወለኩላ ዘነፍስ ወንጼውኣከ ንሕነ በከመ መሃረነ ቅዱስ ወልድከ እንዘ ይብል አንትሙሰ ሶበ ትጸልዩ ከመዝ በሉ።

አቡነ ዘበሰማያት ይትቀደስ ስምከ ትምጻእ መንግሥትከ ወይኩን ፈቃድከ በከመ በሰማይ ከማሁ በምድር ሲሳየነዘለለ ዕለትነ ሃበነ ዮም።ኅድግ ለነአበሳነ ወጌጋየነከመ ንሕነኒ ንኅድግ ለዘአበሰለነ። ኢትአብአነ እግዚኦ ውናስተመንሱት ኣላ አድኅነነ ወባልሐነ እምኩሉ እኩይእስመ ዚኣከ ይእቲ መንግሥት ኃይል ወስብሐት ለዓለመ ዓለም።

በሰላመ ቅዱስ ገብርኤል መልአክ ኦ እግዝእትየ ማርያም ሰላም ለኪ ድንግል በኅሊናኪ ወድንግል በሥጋኪ። እመ እግዚአብሔር ጸባዖት ሰላም ለኪ። ቡርክት አንቲ እማአንስት ወቡሩክ ፍሬ ከርሥኪ። ተፈሥሒ ፍሥሕት ኦ ምልእተ ጸጋ እግዚአብሔር ምስሌኪ። ሰአሊ ውጸልዪ ምሕረት በእንቲአነ ኅበ ፍቁር ወልድኪ ኢየሱስ ክርስቶስ ከመ ይሥረይ ለነ ኃጣውኢነ።'''
      ),
      'en': PrayerContent(
          title: 'The Daily Prayer',
          body: '''I cross my face and all of myself in the symbol of the Cross
In the Name of the Father Son and Holy Spirit One God Amen.

We thank You Lord and we praise You
We Bless You Lord and we believe in You
We beg You Lord look to you
We come to You and serve Your Holy Name
We bow to You to whom all knees bow and all tongues worship
You are Lord of lords, God of gods, King of kings
You are God of All flesh and Spirit
We call out Your name as Your Holy Son taught us saying:
“When you pray Say..."

Our Father, Who is in heaven,
Holy is Your Name
Your kingdom come,
Your will be done,
on earth as it is in heaven.
Give us this day our daily bread, and forgive us our sins,
as we forgive those who sin against us; and lead us not into temptation, but deliver us from all evil.
For Yours is the Kingdom, and the Power and Glory
Forever and Ever Amen.

In the Greeting of the Angel Qidus Gabriel
Oh Our Lady Mariam, Peace be unto you
You are Virgin in conscience and Virgin in body
Oh Mother of God, Peace be unto you
Blessed are you amongst women and Blessed is the Fruit of your womb
Rejoice you who is full of Grace, the Lord is with you
beg and pray for us to your Beloved Son Eyesus Christos
That He may have mercy on us and Forgive us our sins Amen.'''
      ),
    },
  ),
  // --- PRAYER 2: The Creed (Haymanot) ---
  Prayer(
    id: 'yezewutir_tselot_creed', // Unique ID for the Creed
    category: 'Daily',
    content: {
      'am': PrayerContent(
          title: 'የሃይማኖተ ጸሎት',
          // ✅ THIS AMHARIC SECTION HAS BEEN UPDATED WITH YOUR NEW TEXT
          body: '''ሁሉን የፈጠረ አንድ አምላክ በሚሆን በእግዚአብሔር አብ እናምናለን። ሰማይና ምድርን የፈጠረ የሚታየውንና የማይታየውን ዓለም ሳይፈጠር ከርሱ ጋር በነበረ አንድ የአብ ልጅ በሚሆን በአንድ ጌታ በኢየሱስ ክርስቶስ እናምናለን ከብርሃን የተገኘ ብርሃን ከእውነተኛ አምላክ የተገኘ እውነተኛ አምላክ የተወለደ እንጂ ያልተፈጠረ በባሕርዩ ከአብ ጋር የሚስተካከል ሁሉ በእርሱ የሆነ በሰማይም ካለው በምድርም ካለው ያለርሱ ምንም ምን የሆነ የለም ስለኛ ስለ ሰዎች እኛን ለማዳን ከሰማይ ወረደ በመንፈስ ቅዱስ ግብር ከቅድስት ድንግል ማርያም ፍጹም ሰው ሆነ ፣ ደግሞ ስለኛ ተሰቀለ በጴንጤናዊው በጲላጦስ ዘመን እርሱ መከራን ተቀበለ ሞተ ፣ ተቀበረ በሦስተኛውም ቀን ከሙታን ተለይቶ ተነሣ፣ በቅዱሳት መጻህፍት እንደተጻፈ በክብር በምስጋና ወደሰማይ ዐረገ። በአባቱም ቀኝ ተቀመጠ፣ ዳግመኛም በሕያዋንና በሙታን ለመፍረድ በምስጋና ይመጣል ለመንግስቱም ፍጻሜ የለውም። በመንፈስ ቅዱስም እናምናለን እርሱ ጌታ ሕይወትን የሚሰጥ ከአብ የሠረፀ ከአብ እና ከወልድ ጋራ በአንድነት እንሰግድለታለን ፣ እናመሰግነዋለን እርሱም በነቢያት አድሮ የተናገረው ነው ከሁሉም በላይ ብምትሆን ሐዋርያት በሰበሰቧት (በሠሯት) በአንዲት ክብርት ቤተ ክርስቲያን እናምናለን። ኃጢአት በሚሠረይባት በአንዲት ጥምቀት እናምናለን የሙታንንም መነሣት ተስፋ እናደርጋለን የሚመጣውንም ሕይወት ለዘላለሙ አሜን።'''
      ),
      'gez': PrayerContent(
          title: 'ጸሎተ ሃይማኖት',
          body: '''ነአምን በአሐዱ አምላክ እግዚአብሔር አብ አኃዜ ኩሉ ገባሬ ሰማያት ወምድር ዘያስተርኢ ወዘኢያስተርኢ። ወነአምን በአሐዱ እግዚእ ኢየሱስ ክርስቶስ ወልደ አብ ዋሕድ ዘህልው ምስሌሁ እምቅድመ ይትፈጠር ዓለም። ብርሃን ዘእምብርሃን አምላክ ዘእምአምላክ ዘበአማን ዘተወልደ ወአኮ ዘተገብረ ዘዕሩይ ምስለ አብ በመለኮቱ። ዘቦቱ ኩሉ ኮነ ወዘእንበሌሁሰ አልቦ ዘኮነ ወኢምንትኒ ዘበሰማይኒ ወዘበምድርኒ። ዘበእንቲአነ ለሰብእ ወበእንተ መድኃኒትነ ወረደ እምሰማያት ተሰብአ ወተሰገወ እም መንፈስ ቅዱስ ወእም ማርያም እም ቅድስት ድንግል ኮነ ብእሴ ወተሰቅለ በእንቲአነ በመዋዕለ ጲላጦስ ጰንጤናዊ። ሐመ ወሞተ ወተቀበረ ወተንሥአ እሙታን አመ ሣልስት ዕለት በከመ ጽሑፍ ውስተ ቅዱሳት መጻህፍት ዐርገ በስብሐት ውስተ ሰማያት ወነበረ በየማነ አቡሁ ዳግመ ይመጽእ በስብሐት ይኮንን ሕያዋን ወሙታነ ወአልቦ ማኅለቅት ለመንግሥቱ። ወነአምን በመንፈስ ቅዱስ እግዚእ ማኅየዊ ዘሠረጸ እም አብ ንስግድ ሎቱ ወንሰብሖ ምስለ አብ ወወልድ ዘነበበ በነብያት። ወነአምን በአሐቲ ቅድስት ቤተ ክርስቲያን እንተ ላእለ ኩሉ ጉባኤ ዘሐዋሪያት። ወነአምን በአሐቲ ጥምቀት ለሥርየት ኃጢኣት ወንሴፎ ትንሣኤ ሙታን ወሕይወተ ዘይመጽእ ለዓለመ ዓለም።'''
      ),
      'en': PrayerContent(
          title: 'Prayer of Faith',
          body: '''We believe in one God, God the Father Almighty
Who created heaven & earth and all things seen and unseen.
We believe in one Lord, Jesus Christ, the Only-Begotten Son of God, begotten of the Father before all ages;
Light from Light, true God of true God, begotten not created, of one essence with the Father, by Whom all things were made
Who for us men and for our salvation He came down from Heaven;
and was incarnate of the Holy Spirit and the Virgin Mary, and became Man.
For our sake, He was crucified under Pontius Pilate;
He suffered, died, and was buried. And on the third day He rose from the dead, in fulfillment of the Scriptures; He ascended into Heaven and is seated at the right hand of the Father. He is coming again in His glory to judge the living and the dead, and His kingdom shall have no end
Yes, We believe in the Holy Spirit, milking the Lord, the Life-Giver, who proceeds from the Father, Who with the Father and the Son is worshipped and glorified, Who has spoken through the Prophets.
We believe in one Holy Universal and apostolic Church, And we confess one baptism for the remission of sins.
We look for the resurrection of the dead, and the life of the world to come. Amen!'''
      ),
    },
  ),
];
