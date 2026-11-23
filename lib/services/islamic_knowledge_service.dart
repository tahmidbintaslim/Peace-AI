import '../models/islamic_content.dart';

class IslamicKnowledgeService {
  // Built-in verses. They have not been reviewed by a scholar.
  final List<QuranVerse> _quranVerses = [
    // Al-Fatihah (The Opening)
    QuranVerse(
      surah: 1,
      verse: 1,
      arabicText: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
      translation:
          'In the name of Allah, the Entirely Merciful, the Especially Merciful.',
      surahName: 'Al-Fatihah',
    ),
    QuranVerse(
      surah: 1,
      verse: 2,
      arabicText: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
      translation:
          '[All] praise is [due] to Allah, Lord of the worlds -',
      surahName: 'Al-Fatihah',
    ),
    QuranVerse(
      surah: 1,
      verse: 5,
      arabicText: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
      translation:
          'It is You we worship and You we ask for help.',
      surahName: 'Al-Fatihah',
    ),
    QuranVerse(
      surah: 1,
      verse: 6,
      arabicText: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
      translation:
          'Guide us to the straight path -',
      surahName: 'Al-Fatihah',
    ),

    // Al-Baqarah (The Cow)
    QuranVerse(
      surah: 2,
      verse: 255,
      arabicText: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ',
      translation:
          'Allah - there is no deity except Him, the Ever-Living, the Sustainer of [all] existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. Who is it that can intercede with Him except by His permission? He knows what is [presently] before them and what will be after them, and they encompass not a thing of His knowledge except for what He wills. His Kursi extends over the heavens and the earth, and their preservation tires Him not. And He is the Most High, the Most Great.',
      surahName: 'Al-Baqarah',
    ),
    QuranVerse(
      surah: 2,
      verse: 286,
      arabicText: 'لَا يُكَلِّفُ اللَّهُ نَفْسًا إِلَّا وُسْعَهَا',
      translation:
          'Allah does not charge a soul except [with that within] its capacity. It will have [the consequence of] what [good] it has gained, and it will bear [the consequence of] what [evil] it has earned. "Our Lord, do not impose blame upon us if we have forgotten or erred. Our Lord, and lay not upon us a burden like that which You laid upon those before us. Our Lord, and burden us not with that which we have no ability to bear. And pardon us; and forgive us; and have mercy upon us. You are our protector, so give us victory over the disbelieving people."',
      surahName: 'Al-Baqarah',
    ),
    QuranVerse(
      surah: 2,
      verse: 153,
      arabicText:
          'يَا أَيُّهَا الَّذِينَ آمَنُوا اسْتَعِينُوا بِالصَّبْرِ وَالصَّلَاةِ',
      translation:
          'O you who have believed, seek help through patience and prayer. Indeed, Allah is with the patient.',
      surahName: 'Al-Baqarah',
    ),
    QuranVerse(
      surah: 2,
      verse: 186,
      arabicText: 'وَإِذَا سَأَلَكَ عِبَادِي عَنِّي فَإِنِّي قَرِيبٌ',
      translation:
          'And when My servants ask you, [O Muhammad], concerning Me - indeed I am near. I respond to the invocation of the supplicant when he calls upon Me. So let them respond to Me [by obedience] and believe in Me that they may be [rightly] guided.',
      surahName: 'Al-Baqarah',
    ),
    QuranVerse(
      surah: 2,
      verse: 216,
      arabicText: 'وَعَسَىٰ أَن تَكْرَهُوا شَيْئًا وَهُوَ خَيْرٌ لَّكُمْ',
      translation:
          'Fighting has been enjoined upon you while it is hateful to you. But perhaps you hate a thing and it is good for you; and perhaps you love a thing and it is bad for you. And Allah Knows, while you know not.',
      surahName: 'Al-Baqarah',
    ),

    // Ali Imran (Family of Imran)
    QuranVerse(
      surah: 3,
      verse: 159,
      arabicText: 'وَشَاوِرْهُمْ فِي الْأَمْرِ',
      translation:
          'So by mercy from Allah, [O Muhammad], you were lenient with them. And if you had been rude [in speech] and harsh in heart, they would have disbanded from about you. So pardon them and ask forgiveness for them and consult them in the matter. And when you have decided, then rely upon Allah. Indeed, Allah loves those who rely [upon Him].',
      surahName: 'Ali Imran',
    ),
    QuranVerse(
      surah: 3,
      verse: 173,
      arabicText: 'حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ',
      translation:
          'Those to whom hypocrites said, "Indeed, the people have gathered against you, so fear them." But it [merely] increased them in faith, and they said, "Sufficient for us is Allah, and [He is] the best Disposer of affairs."',
      surahName: 'Ali Imran',
    ),
    QuranVerse(
      surah: 3,
      verse: 200,
      arabicText: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اصْبِرُوا وَصَابِرُوا',
      translation:
          'O you who have believed, persevere and endure and remain stationed and fear Allah that you may be successful.',
      surahName: 'Ali Imran',
    ),

    // An-Nisa (The Women)
    QuranVerse(
      surah: 4,
      verse: 58,
      arabicText:
          'إِنَّ اللَّهَ يَأْمُرُكُمْ أَن تُؤَدُّوا الْأَمَانَاتِ إِلَىٰ أَهْلِهَا',
      translation:
          'Indeed, Allah commands you to render trusts to whom they are due and when you judge between people to judge with justice. Excellent is that which Allah instructs you. Indeed, Allah is ever Hearing and Seeing.',
      surahName: 'An-Nisa',
    ),
    QuranVerse(
      surah: 4,
      verse: 135,
      arabicText:
          'يَا أَيُّهَا الَّذِينَ آمَنُوا كُونُوا قَوَّامِينَ بِالْقِسْطِ',
      translation:
          'O you who have believed, be persistently standing firm in justice, witnesses for Allah, even if it be against yourselves or parents and relatives. Whether one is rich or poor, Allah is more worthy of both. So follow not [personal] inclination, lest you not be just. And if you distort [your testimony] or refuse [to give it], then indeed Allah is ever, with what you do, Acquainted.',
      surahName: 'An-Nisa',
    ),

    // Al-Ma'idah (The Table Spread)
    QuranVerse(
      surah: 5,
      verse: 2,
      arabicText: 'وَتَعَاوَنُوا عَلَى الْبِرِّ وَالتَّقْوَىٰ',
      translation:
          'O you who have believed, do not violate the rites of Allah or [the sanctity of] the sacred month or [neglect the marking of] the sacrificial animals and garlanding [them] or [violate the safety of] those coming to the Sacred House seeking bounty from their Lord and [His] approval. But when you come out of ihram, then [you may] hunt. And do not let the hatred of a people for having obstructed you from al-Masjid al-Haram lead you to transgress. And cooperate in righteousness and piety, but do not cooperate in sin and aggression. And fear Allah; indeed, Allah is severe in penalty.',
      surahName: 'Al-Ma\'idah',
    ),
    QuranVerse(
      surah: 5,
      verse: 32,
      arabicText:
          'مَن قَتَلَ نَفْسًا بِغَيْرِ نَفْسٍ أَوْ فَسَادٍ فِي الْأَرْضِ فَكَأَنَّمَا قَتَلَ النَّاسَ جَمِيعًا',
      translation:
          'Because of that, We decreed upon the Children of Israel that whoever kills a soul unless for a soul or for corruption [done] in the land - it is as if he had slain mankind entirely. And whoever saves one - it is as if he had saved mankind entirely. And our messengers had certainly come to them with clear proofs. Then indeed many of them, [even] after that, throughout the land, were transgressors.',
      surahName: 'Al-Ma\'idah',
    ),

    // Ar-Ra'd (The Thunder)
    QuranVerse(
      surah: 13,
      verse: 28,
      arabicText: 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
      translation:
          'Those who have believed and whose hearts are assured by the remembrance of Allah. Unquestionably, by the remembrance of Allah hearts are assured."',
      surahName: 'Ar-Ra\'d',
    ),

    // An-Nahl (The Bee)
    QuranVerse(
      surah: 16,
      verse: 90,
      arabicText: 'إِنَّ اللَّهَ يَأْمُرُ بِالْعَدْلِ وَالْإِحْسَانِ',
      translation:
          'Indeed, Allah orders justice and good conduct and giving to relatives and forbids immorality and bad conduct and oppression. He admonishes you that perhaps you will be reminded.',
      surahName: 'An-Nahl',
    ),
    QuranVerse(
      surah: 16,
      verse: 97,
      arabicText:
          'مَنْ عَمِلَ صَالِحًا مِّن ذَكَرٍ أَوْ أُنثَىٰ وَهُوَ مُؤْمِنٌ فَلَنُحْيِيَنَّهُ حَيَاةً طَيِّبَةً',
      translation:
          'Whoever does righteousness, whether male or female, while he is a believer - We will surely cause him to live a good life, and We will surely give them their reward [in the Hereafter] according to the best of what they used to do.',
      surahName: 'An-Nahl',
    ),

    // Al-Isra (The Night Journey)
    QuranVerse(
      surah: 17,
      verse: 23,
      arabicText:
          'وَقَضَىٰ رَبُّكَ أَلَّا تَعْبُدُوا إِلَّا إِيَّاهُ وَبِالْوَالِدَيْنِ إِحْسَانًا',
      translation:
          'And your Lord has decreed that you not worship except Him, and to parents, good treatment. Whether one or both of them reach old age [while] with you, say not to them [so much as], "uff," and do not repel them but speak to them a noble word.',
      surahName: 'Al-Isra',
    ),
    QuranVerse(
      surah: 17,
      verse: 36,
      arabicText: 'وَلَا تَقْفُ مَا لَيْسَ لَكَ بِهِ عِلْمٌ',
      translation:
          'And do not pursue that of which you have no knowledge. Indeed, the hearing, the sight and the heart - about all those [one] will be questioned.',
      surahName: 'Al-Isra',
    ),

    // Al-Kahf (The Cave)
    QuranVerse(
      surah: 18,
      verse: 46,
      arabicText: 'الْمَالُ وَالْبَنُونَ زِينَةُ الْحَيَاةِ الدُّنْيَا',
      translation:
          'Wealth and children are [but] adornment of the worldly life. But the enduring good deeds are better to your Lord for reward and better for [one\'s] hope.',
      surahName: 'Al-Kahf',
    ),

    // Al-Anbiya (The Prophets)
    QuranVerse(
      surah: 21,
      verse: 107,
      arabicText: 'وَمَا أَرْسَلْنَاكَ إِلَّا رَحْمَةً لِّلْعَالَمِينَ',
      translation:
          'And We have not sent you, [O Muhammad], except as a mercy to the worlds.',
      surahName: 'Al-Anbiya',
    ),

    // An-Nur (The Light)
    QuranVerse(
      surah: 24,
      verse: 35,
      arabicText: 'اللَّهُ نُورُ السَّمَاوَاتِ وَالْأَرْضِ',
      translation:
          'Allah is the Light of the heavens and the earth. The example of His light is like a niche within which is a lamp, the lamp is within glass, the glass as if it were a pearly [white] star lit from [the oil of] a blessed olive tree, neither of the east nor of the west, whose oil would almost glow even if untouched by fire. Light upon light. Allah guides to His light whom He wills. And Allah presents examples for the people, and Allah is Knowing of all things.',
      surahName: 'An-Nur',
    ),

    // Al-Furqan (The Criterion)
    QuranVerse(
      surah: 25,
      verse: 63,
      arabicText:
          'وَعِبَادُ الرَّحْمَٰنِ الَّذِينَ يَمْشُونَ عَلَى الْأَرْضِ هَوْنًا',
      translation:
          'And the servants of the Most Merciful are those who walk upon the earth easily, and when the ignorant address them [harshly], they say [words of] peace,',
      surahName: 'Al-Furqan',
    ),

    // Luqman
    QuranVerse(
      surah: 31,
      verse: 18,
      arabicText:
          'وَلَا تُصَعِّرْ خَدَّكَ لِلنَّاسِ وَلَا تَمْشِ فِي الْأَرْضِ مَرَحًا',
      translation:
          'And do not turn your cheek [in contempt] toward people and do not walk through the earth exultantly. Indeed, Allah does not like everyone self-deluded and boastful.',
      surahName: 'Luqman',
    ),

    // Al-Ahzab (The Combined Forces)
    QuranVerse(
      surah: 33,
      verse: 35,
      arabicText: 'إِنَّ الْمُسْلِمِينَ وَالْمُسْلِمَاتِ',
      translation:
          'Indeed, the Muslim men and Muslim women, the believing men and believing women, the obedient men and obedient women, the truthful men and truthful women, the patient men and patient women, the humble men and humble women, the charitable men and charitable women, the fasting men and fasting women, the men who guard their private parts and the women who do so, and the men who remember Allah often and the women who do so - for them Allah has prepared forgiveness and a great reward.',
      surahName: 'Al-Ahzab',
    ),

    // Fatir (Originator)
    QuranVerse(
      surah: 35,
      verse: 3,
      arabicText: 'يَا أَيُّهَا النَّاسُ اذْكُرُوا نِعْمَتَ اللَّهِ عَلَيْكُمْ',
      translation:
          'O mankind, remember the favor of Allah upon you. Is there any creator other than Allah who provides for you from the heaven and earth? There is no deity except Him, so how are you deluded?',
      surahName: 'Fatir',
    ),

    // Az-Zumar (The Troops)
    QuranVerse(
      surah: 39,
      verse: 53,
      arabicText:
          'قُلْ يَا عِبَادِيَ الَّذِينَ أَسْرَفُوا عَلَىٰ أَنفُسِهِمْ لَا تَقْنَطُوا مِن رَّحْمَةِ اللَّهِ',
      translation:
          'Say, "O My servants who have transgressed against themselves [by sinning], do not despair of the mercy of Allah. Indeed, Allah forgives all sins. Indeed, it is He who is the Forgiving, the Merciful."',
      surahName: 'Az-Zumar',
    ),

    // Ash-Shura (The Consultation)
    QuranVerse(
      surah: 42,
      verse: 38,
      arabicText: 'وَأَمْرُهُمْ شُورَىٰ بَيْنَهُمْ',
      translation:
          'And those who have responded to their lord and established prayer and whose affair is [determined by] consultation among themselves, and from what We have provided them, they spend.',
      surahName: 'Ash-Shura',
    ),

    // Al-Hujurat (The Rooms)
    QuranVerse(
      surah: 49,
      verse: 10,
      arabicText: 'إِنَّمَا الْمُؤْمِنُونَ إِخْوَةٌ',
      translation:
          'The believers are but brothers, so make settlement between your brothers. And fear Allah that you may receive mercy.',
      surahName: 'Al-Hujurat',
    ),
    QuranVerse(
      surah: 49,
      verse: 13,
      arabicText: 'إِنَّ أَكْرَمَكُمْ عِندَ اللَّهِ أَتْقَاكُمْ',
      translation:
          'O mankind, indeed We have created you from male and female and made you peoples and tribes that you may know one another. Indeed, the most noble of you in the sight of Allah is the most righteous of you. Indeed, Allah is Knowing and Acquainted.',
      surahName: 'Al-Hujurat',
    ),

    // Adh-Dhariyat (The Winnowing Winds)
    QuranVerse(
      surah: 51,
      verse: 56,
      arabicText: 'وَمَا خَلَقْتُ الْجِنَّ وَالْإِنسَ إِلَّا لِيَعْبُدُونِ',
      translation:
          'And I did not create the jinn and mankind except to worship Me.',
      surahName: 'Adh-Dhariyat',
    ),

    // Ar-Rahman (The Beneficent)
    QuranVerse(
      surah: 55,
      verse: 13,
      arabicText: 'فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ',
      translation:
          'So which of the favors of your Lord would you deny?',
      surahName: 'Ar-Rahman',
    ),

    // Al-Mulk (The Sovereignty)
    QuranVerse(
      surah: 67,
      verse: 2,
      arabicText:
          'الَّذِي خَلَقَ الْمَوْتَ وَالْحَيَاةَ لِيَبْلُوَكُمْ أَيُّكُمْ أَحْسَنُ عَمَلًا',
      translation:
          '[He] who created death and life to test you [as to] which of you is best in deed - and He is the Exalted in Might, the Forgiving -',
      surahName: 'Al-Mulk',
    ),

    // Al-Insan (The Man)
    QuranVerse(
      surah: 76,
      verse: 3,
      arabicText:
          'إِنَّا هَدَيْنَاهُ السَّبِيلَ إِمَّا شَاكِرًا وَإِمَّا كَفُورًا',
      translation:
          'Indeed, We guided him to the way, be he grateful or be he ungrateful.',
      surahName: 'Al-Insan',
    ),

    // Al-A'la (The Most High)
    QuranVerse(
      surah: 87,
      verse: 14,
      arabicText: 'قَدْ أَفْلَحَ مَن تَزَكَّىٰ',
      translation:
          'He has certainly succeeded who purifies himself',
      surahName: 'Al-A\'la',
    ),

    // Al-Balad (The City)
    QuranVerse(
      surah: 90,
      verse: 17,
      arabicText:
          'ثُمَّ كَانَ مِنَ الَّذِينَ آمَنُوا وَتَوَاصَوْا بِالصَّبْرِ وَتَوَاصَوْا بِالْمَرْحَمَةِ',
      translation:
          'And then being among those who believed and advised one another to patience and advised one another to compassion.',
      surahName: 'Al-Balad',
    ),

    // Ash-Sharh (The Relief)
    QuranVerse(
      surah: 94,
      verse: 5,
      arabicText: 'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا',
      translation:
          'For indeed, with hardship [will be] ease.',
      surahName: 'Ash-Sharh',
    ),
    QuranVerse(
      surah: 94,
      verse: 6,
      arabicText: 'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
      translation:
          'Indeed, with hardship [will be] ease.',
      surahName: 'Ash-Sharh',
    ),

    // Al-Asr (The Declining Day)
    QuranVerse(
      surah: 103,
      verse: 1,
      arabicText: 'وَالْعَصْرِ',
      translation:
          'By time,',
      surahName: 'Al-Asr',
    ),
    QuranVerse(
      surah: 103,
      verse: 3,
      arabicText:
          'إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ',
      translation:
          'Except for those who have believed and done righteous deeds and advised each other to truth and advised each other to patience.',
      surahName: 'Al-Asr',
    ),

    // Al-Ikhlas (The Sincerity)
    QuranVerse(
      surah: 112,
      verse: 1,
      arabicText: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
      translation:
          'Say, "He is Allah, [who is] One,',
      surahName: 'Al-Ikhlas',
    ),
    QuranVerse(
      surah: 112,
      verse: 2,
      arabicText: 'اللَّهُ الصَّمَدُ',
      translation:
          'Allah, the Eternal Refuge.',
      surahName: 'Al-Ikhlas',
    ),

    // Al-Falaq (The Daybreak)
    QuranVerse(
      surah: 113,
      verse: 1,
      arabicText: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ',
      translation:
          'Say, "I seek refuge in the Lord of daybreak',
      surahName: 'Al-Falaq',
    ),

    // An-Nas (Mankind)
    QuranVerse(
      surah: 114,
      verse: 1,
      arabicText: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
      translation:
          'Say, "I seek refuge in the Lord of mankind,',
      surahName: 'An-Nas',
    ),
  ];

  // Sample Hadiths - In production, this would come from a database or API
  final List<Hadith> _hadiths = [
    // Faith and Intentions
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '1',
      arabicText: 'إِنَّمَا الْأَعْمَالُ بِالنِّيَّاتِ',
      translation:
          'Verily, actions are by intentions, and every person will have what they intended.',
      narrator: 'Umar bin Al-Khattab',
    ),

    // Islamic Brotherhood
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '10',
      arabicText:
          'الْمُسْلِمُ مَنْ سَلِمَ الْمُسْلِمُونَ مِنْ لِسَانِهِ وَيَدِهِ',
      translation:
          'The Muslim is the one from whose tongue and hand the Muslims are safe.',
      narrator: 'Abdullah bin Amr',
    ),
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '13',
      arabicText:
          'لَا يُؤْمِنُ أَحَدُكُمْ حَتَّى يُحِبَّ لِأَخِيهِ مَا يُحِبُّ لِنَفْسِهِ',
      translation:
          'None of you truly believes until he loves for his brother what he loves for himself.',
      narrator: 'Anas bin Malik',
    ),

    // Mercy and Compassion
    Hadith(
      collection: 'Al-Adab Al-Mufrad',
      bookNumber: '',
      hadithNumber: '380',
      arabicText: 'ارْحَمُوا تُرْحَمُوا',
      translation:
          'Show mercy to others and you will receive mercy. Forgive others and Allah will forgive you.',
      narrator: 'Abdullah bin Amr',
    ),
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '1924',
      arabicText: 'الرَّاحِمُونَ يَرْحَمُهُمُ الرَّحْمَنُ',
      translation:
          'The merciful will be shown mercy by the Most Merciful. Be merciful to those on earth and He who is in the heavens will have mercy upon you.',
      narrator: 'Abdullah bin Amr',
    ),

    // Knowledge and Learning
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2699a',
      arabicText:
          'مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ',
      translation:
          'Whoever travels a path in search of knowledge, Allah will make easy for him a path to Paradise.',
      narrator: 'Abu Hurairah',
    ),

    // Good Character
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '2018',
      arabicText:
          'إِنَّ مِنْ أَحَبِّكُمْ إِلَيَّ وَأَقْرَبِكُمْ مِنِّي مَجْلِسًا يَوْمَ الْقِيَامَةِ أَحَاسِنَكُمْ أَخْلَاقًا',
      translation:
          'The most beloved of you to me and the nearest to me in the Hereafter are those with the best character.',
      narrator: 'Jabir bin Abdullah',
    ),
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2553a',
      arabicText: 'الْبِرُّ حُسْنُ الْخُلُقِ',
      translation: 'Righteousness is good character.',
      narrator: 'An-Nawwas bin Sam\'an',
    ),

    // Prayer
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '223',
      arabicText: 'الصَّلَاةُ نُورٌ',
      translation: 'Prayer is light.',
      narrator: 'Abu Malik Al-Ash\'ari',
    ),
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '528',
      arabicText:
          'أَرْأَيْتُمْ لَوْ أَنَّ نَهْرًا بِبَابِ أَحَدِكُمْ يَغْتَسِلُ فِيهِ كُلَّ يَوْمٍ خَمْسًا',
      translation:
          'If there was a river at the door of any one of you and he bathed in it five times a day, would any dirt remain on him? That is the example of the five prayers with which Allah wipes out sins.',
      narrator: 'Abu Hurairah',
    ),

    // Patience and Gratitude
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2999',
      arabicText: 'عَجَبًا لِأَمْرِ الْمُؤْمِنِ إِنَّ أَمْرَهُ كُلَّهُ خَيْرٌ',
      translation:
          'How wonderful is the affair of the believer, for all his affairs are good. If something good happens to him, he is grateful, and if something bad happens, he is patient.',
      narrator: 'Suhaib',
    ),

    // Charity and Kindness
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6021',
      arabicText: 'كُلُّ مَعْرُوفٍ صَدَقَةٌ',
      translation: 'Every good deed is charity.',
      narrator: 'Jabir bin Abdullah',
    ),
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '1956',
      arabicText: 'تَبَسُّمُكَ فِي وَجْهِ أَخِيكَ صَدَقَةٌ',
      translation: 'Your smile in the face of your brother is charity.',
      narrator: 'Abu Dharr',
    ),

    // Justice and Honesty
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2607a',
      arabicText:
          'عَلَيْكُمْ بِالصِّدْقِ فَإِنَّ الصِّدْقَ يَهْدِي إِلَى الْبِرِّ',
      translation:
          'Be truthful, for truthfulness leads to righteousness, and righteousness leads to Paradise.',
      narrator: 'Abdullah bin Mas\'ud',
    ),

    // Family and Parents
    Hadith(
      collection: 'Sunan At-Tirmidhi',
      bookNumber: '',
      hadithNumber: '1899',
      arabicText: 'رِضَا الرَّبِّ فِي رِضَا الْوَالِدِ',
      translation:
          'The pleasure of the Lord is in the pleasure of the parent, and the displeasure of the Lord is in the displeasure of the parent.',
      narrator: 'Abdullah bin Amr',
    ),

    // Unity and Cooperation
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6026',
      arabicText:
          'الْمُؤْمِنُ لِلْمُؤْمِنِ كَالْبُنْيَانِ يَشُدُّ بَعْضُهُ بَعْضًا',
      translation:
          'The believer to another believer is like a building whose different parts enforce each other.',
      narrator: 'Abu Musa',
    ),

    // Remembrance of Allah
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6406',
      arabicText:
          'كَلِمَتَانِ خَفِيفَتَانِ عَلَى اللِّسَانِ ثَقِيلَتَانِ فِي الْمِيزَانِ',
      translation:
          'There are two words which are light on the tongue, heavy on the scales: SubhanAllah wa bihamdihi, SubhanAllah al-Azim (Glory be to Allah and praise Him, Glory be to Allah the Almighty).',
      narrator: 'Abu Hurairah',
    ),

    // Avoiding Sin
    Hadith(
      collection: 'Sahih Muslim',
      bookNumber: '',
      hadithNumber: '2563a',
      arabicText: 'إِيَّاكُمْ وَالظَّنَّ فَإِنَّ الظَّنَّ أَكْذَبُ الْحَدِيثِ',
      translation:
          'Beware of suspicion, for suspicion is the worst of false tales.',
      narrator: 'Abu Hurairah',
    ),

    // Hope and Fear
    Hadith(
      collection: 'Sahih Bukhari',
      bookNumber: '',
      hadithNumber: '6485',
      arabicText:
          'لَوْ تَعْلَمُونَ مَا أَعْلَمُ لَضَحِكْتُمْ قَلِيلًا وَلَبَكَيْتُمْ كَثِيرًا',
      translation:
          'If you knew what I know, you would laugh little and weep much.',
      narrator: 'Abu Hurairah',
    ),
  ];

  List<QuranVerse> searchQuran(String query) {
    final lowerQuery = query.toLowerCase();
    return _quranVerses.where((verse) {
      return verse.translation.toLowerCase().contains(lowerQuery) ||
          verse.surahName.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  List<Hadith> searchHadith(String query) {
    final lowerQuery = query.toLowerCase();
    return _hadiths.where((hadith) {
      return hadith.translation.toLowerCase().contains(lowerQuery) ||
          hadith.narrator.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  QuranVerse? getRandomVerse() {
    if (_quranVerses.isEmpty) return null;
    return _quranVerses[
        DateTime.now().millisecondsSinceEpoch % _quranVerses.length];
  }

  Hadith? getRandomHadith() {
    if (_hadiths.isEmpty) return null;
    return _hadiths[DateTime.now().millisecondsSinceEpoch % _hadiths.length];
  }

  // Get all Quran verses
  List<QuranVerse> getAllVerses() {
    return List.unmodifiable(_quranVerses);
  }

  // Get all Hadiths
  List<Hadith> getAllHadiths() {
    return List.unmodifiable(_hadiths);
  }

  // Get verse by surah and verse number
  QuranVerse? getVerse(int surah, int verse) {
    try {
      return _quranVerses.firstWhere(
        (v) => v.surah == surah && v.verse == verse,
      );
    } catch (e) {
      return null;
    }
  }

  // Get verses by surah name
  List<QuranVerse> getVersesBySurah(String surahName) {
    return _quranVerses
        .where(
            (verse) => verse.surahName.toLowerCase() == surahName.toLowerCase())
        .toList();
  }

  // Words that say nothing about the subject of a question.
  static const Set<String> _stopWords = {
    'a',
    'about',
    'am',
    'an',
    'and',
    'any',
    'are',
    'as',
    'at',
    'be',
    'by',
    'can',
    'could',
    'did',
    'do',
    'doe',
    'for',
    'from',
    'has',
    'have',
    'how',
    'i',
    'if',
    'in',
    'into',
    'is',
    'islam',
    'it',
    'me',
    'my',
    'of',
    'on',
    'or',
    'our',
    'please',
    'quran',
    'hadith',
    'say',
    'should',
    'show',
    'so',
    'some',
    'tell',
    'than',
    'that',
    'the',
    'their',
    'them',
    'there',
    'these',
    'thi',
    'to',
    'us',
    'verse',
    'was',
    'we',
    'what',
    'when',
    'where',
    'which',
    'who',
    'why',
    'will',
    'with',
    'would',
    'you',
    'your'
  };

  /// Lowercased whole words of [text].
  // shortcut: a trailing "s" is dropped so "parents" matches "parent"; this
  // is not real stemming ("patient" does not match "patience"). Replace it
  // when search by meaning lands.
  static List<String> wordsOf(String text) {
    return RegExp('[a-z]+')
        .allMatches(text.toLowerCase())
        .map((m) => m[0]!)
        .map((w) =>
            w.length > 3 && w.endsWith('s') ? w.substring(0, w.length - 1) : w)
        .toList();
  }

  /// The words of [query] worth searching for, without stop words.
  static Set<String> significantWords(String query) {
    return wordsOf(query)
        .where((w) => w.length > 1 && !_stopWords.contains(w))
        .toSet();
  }

  /// How many of the significant words of [query] occur in [text].
  static int matchCount(String query, String text) {
    return significantWords(query).intersection(wordsOf(text).toSet()).length;
  }

  // Items matching at least one word, most matching words first. Ties keep
  // the dataset order.
  List<T> _rank<T>(List<T> items, String query, String Function(T) text) {
    final scores = {for (final i in items) i: matchCount(query, text(i))};
    final found = items.where((i) => scores[i]! > 0).toList();
    final order = {for (var i = 0; i < found.length; i++) found[i]: i};
    found.sort((a, b) {
      final byScore = scores[b]!.compareTo(scores[a]!);
      return byScore != 0 ? byScore : order[a]!.compareTo(order[b]!);
    });
    return found;
  }

  /// Verses whose translation or surah name contains words of [query].
  List<QuranVerse> rankQuran(String query) {
    return _rank(_quranVerses, query, verseSearchText);
  }

  /// Hadiths whose translation or narrator contains words of [query].
  List<Hadith> rankHadith(String query) {
    return _rank(_hadiths, query, hadithSearchText);
  }

  static String verseSearchText(QuranVerse v) =>
      '${v.translation} ${v.surahName}';

  static String hadithSearchText(Hadith h) => '${h.translation} ${h.narrator}';

  /// The verse or hadith a reference string points to, or null.
  Object? findByReference(String reference) {
    for (final verse in _quranVerses) {
      if (verse.reference == reference) return verse;
    }
    for (final hadith in _hadiths) {
      if (hadith.reference == reference) return hadith;
    }
    return null;
  }

  /// Hadith collection names with the number of hadiths from each.
  Map<String, int> get hadithCollections {
    final counts = <String, int>{};
    for (final hadith in _hadiths) {
      counts[hadith.collection] = (counts[hadith.collection] ?? 0) + 1;
    }
    return counts;
  }

  // Get statistics
  int get totalVerses => _quranVerses.length;
  int get totalHadiths => _hadiths.length;

  // Get unique surah names
  List<String> getSurahNames() {
    final names = <String>{};
    for (var verse in _quranVerses) {
      names.add(verse.surahName);
    }
    return names.toList()..sort();
  }
}
