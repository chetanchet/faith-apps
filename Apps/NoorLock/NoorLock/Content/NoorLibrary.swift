import FaithCore
import Foundation

enum NoorLibrary {
    static let ayahs: [SacredPassage] = [
        ayah("1-1", "Al-Fatihah 1:1", "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", "Bismillāhi r-raḥmāni r-raḥīm", "In the name of Allah, the Beneficent, the Merciful."),
        ayah("2-152", "Al-Baqarah 2:152", "فَاذْكُرُونِي أَذْكُرْكُمْ", "Fadhkurūnī adhkurkum", "Therefore remember Me, I will remember you."),
        ayah("2-186", "Al-Baqarah 2:186", "وَإِذَا سَأَلَكَ عِبَادِي عَنِّي فَإِنِّي قَرِيبٌ", "Wa idhā sa'alaka 'ibādī 'annī fa-innī qarīb", "And when My servants question thee concerning Me, then surely I am nigh."),
        ayah("2-255", "Al-Baqarah 2:255", "اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ", "Allāhu lā ilāha illā huwa l-ḥayyu l-qayyūm", "Allah! There is no God save Him, the Alive, the Eternal."),
        ayah("3-8", "Ali 'Imran 3:8", "رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا", "Rabbanā lā tuzigh qulūbanā ba'da idh hadaytanā", "Our Lord! Cause not our hearts to stray after Thou hast guided us."),
        ayah("13-28", "Ar-Ra'd 13:28", "أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ", "Alā bidhikri llāhi taṭma'innu l-qulūb", "Verily in the remembrance of Allah do hearts find rest!"),
        ayah("14-7", "Ibrahim 14:7", "لَئِن شَكَرْتُمْ لَأَزِيدَنَّكُمْ", "La'in shakartum la'azīdannakum", "If ye give thanks, I will give you more."),
        ayah("16-18", "An-Nahl 16:18", "وَإِن تَعُدُّوا نِعْمَةَ اللَّهِ لَا تُحْصُوهَا", "Wa in ta'uddū ni'mata llāhi lā tuḥṣūhā", "And if ye would count the favour of Allah ye cannot reckon it."),
        ayah("17-82", "Al-Isra 17:82", "وَنُنَزِّلُ مِنَ الْقُرْآنِ مَا هُوَ شِفَاءٌ", "Wa nunazzilu mina l-qur'āni mā huwa shifā'", "And We reveal of the Qur'an that which is a healing."),
        ayah("20-114", "Ta-Ha 20:114", "وَقُل رَّبِّ زِدْنِي عِلْمًا", "Wa qul rabbi zidnī 'ilmā", "And say: My Lord! Increase me in knowledge."),
        ayah("21-87", "Al-Anbiya 21:87", "لَّا إِلَٰهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ", "Lā ilāha illā anta subḥānaka innī kuntu mina ẓ-ẓālimīn", "There is no God save Thee. Be Thou Glorified! Lo! I have been a wrong-doer."),
        ayah("24-35", "An-Nur 24:35", "اللَّهُ نُورُ السَّمَاوَاتِ وَالْأَرْضِ", "Allāhu nūru s-samāwāti wa l-arḍ", "Allah is the Light of the heavens and the earth."),
        ayah("25-74", "Al-Furqan 25:74", "رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ", "Rabbanā hab lanā min azwājinā wa dhurriyyātinā qurrata a'yun", "Our Lord! Vouchsafe us comfort of our wives and of our offspring."),
        ayah("29-45", "Al-Ankabut 29:45", "إِنَّ الصَّلَاةَ تَنْهَىٰ عَنِ الْفَحْشَاءِ وَالْمُنكَرِ", "Inna ṣ-ṣalāta tanhā 'ani l-faḥshā'i wa l-munkar", "Lo! worship preserveth from lewdness and iniquity."),
        ayah("33-41", "Al-Ahzab 33:41", "يَا أَيُّهَا الَّذِينَ آمَنُوا اذْكُرُوا اللَّهَ ذِكْرًا كَثِيرًا", "Yā ayyuhā lladhīna āmanū dhkurū llāha dhikran kathīrā", "O ye who believe! Remember Allah with much remembrance."),
        ayah("39-53", "Az-Zumar 39:53", "لَا تَقْنَطُوا مِن رَّحْمَةِ اللَّهِ", "Lā taqnaṭū min raḥmati llāh", "Despair not of the mercy of Allah."),
        ayah("40-60", "Ghafir 40:60", "ادْعُونِي أَسْتَجِبْ لَكُمْ", "Ud'ūnī astajib lakum", "Pray unto Me, I will hear your prayer."),
        ayah("49-13", "Al-Hujurat 49:13", "إِنَّ أَكْرَمَكُمْ عِندَ اللَّهِ أَتْقَاكُمْ", "Inna akramakum 'inda llāhi atqākum", "Lo! the noblest of you, in the sight of Allah, is the best in conduct."),
        ayah("55-13", "Ar-Rahman 55:13", "فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ", "Fa bi-ayyi ālā'i rabbikumā tukadhdhibān", "Which is it, of the favours of your Lord, that ye deny?"),
        ayah("65-3", "At-Talaq 65:3", "وَمَن يَتَوَكَّلْ عَلَى اللَّهِ فَهُوَ حَسْبُهُ", "Wa man yatawakkal 'alā llāhi fa-huwa ḥasbuh", "And whosoever putteth his trust in Allah, He will suffice him."),
        ayah("93-5", "Ad-Duha 93:5", "وَلَسَوْفَ يُعْطِيكَ رَبُّكَ فَتَرْضَىٰ", "Wa la-sawfa yu'ṭīka rabbuka fa-tarḍā", "And verily thy Lord will give unto thee so that thou wilt be content."),
        ayah("94-5", "Ash-Sharh 94:5", "فَإِنَّ مَعَ الْعُسْرِ يُسْرًا", "Fa-inna ma'a l-'usri yusrā", "But lo! with hardship goeth ease."),
        ayah("103-1-3", "Al-Asr 103:1-3", "وَالْعَصْرِ إِنَّ الْإِنسَانَ لَفِي خُسْرٍ", "Wa l-'aṣr, inna l-insāna lafī khusr", "By the declining day, lo! man is a state of loss."),
        ayah("112-1", "Al-Ikhlas 112:1", "قُلْ هُوَ اللَّهُ أَحَدٌ", "Qul huwa llāhu aḥad", "Say: He is Allah, the One!")
    ]

    static let duas: [SacredPassage] = [
        ayah("dua-morning", "Morning remembrance", "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ", "Aṣbaḥnā wa aṣbaḥa l-mulku lillāh", "We have entered the morning and the dominion belongs to Allah.", category: "dua"),
        ayah("dua-evening", "Evening remembrance", "أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ", "Amsaynā wa amsā l-mulku lillāh", "We have entered the evening and the dominion belongs to Allah.", category: "dua"),
        ayah("dua-after-salah", "After salah", "أَسْتَغْفِرُ اللَّهَ", "Astaghfirullāh", "I seek the forgiveness of Allah.", category: "dua"),
        ayah("dua-anxiety", "For anxiety", "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ", "Allāhumma innī a'ūdhu bika mina l-hammi wa l-ḥazan", "O Allah, I seek refuge in You from worry and grief.", category: "dua"),
        ayah("dua-knowledge", "For knowledge", "رَبِّ زِدْنِي عِلْمًا", "Rabbi zidnī 'ilmā", "My Lord, increase me in knowledge.", category: "dua"),
        ayah("dua-parents", "For parents", "رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا", "Rabbi rḥamhumā kamā rabbayānī ṣaghīrā", "My Lord, have mercy on them both as they cared for me when I was little.", category: "dua")
    ]

    static let dhikr: [SacredPassage] = [
        ayah("dhikr-subhanallah", "Tasbih", "سُبْحَانَ اللَّهِ", "SubḥānAllāh", "Glory be to Allah.", category: "dhikr"),
        ayah("dhikr-alhamdulillah", "Tahmid", "الْحَمْدُ لِلَّهِ", "Alḥamdulillāh", "All praise is for Allah.", category: "dhikr"),
        ayah("dhikr-allahuakbar", "Takbir", "اللَّهُ أَكْبَرُ", "Allāhu Akbar", "Allah is the Greatest.", category: "dhikr"),
        ayah("dhikr-lailaha", "Tahlil", "لَا إِلَٰهَ إِلَّا اللَّهُ", "Lā ilāha illā Allāh", "There is no god but Allah.", category: "dhikr")
    ]

    static func dailyAyah() -> SacredPassage {
        DailyContentRotator.passage(from: ayahs, salt: FaithBrandConfig.noorLock.contentSalt) ?? ayahs[0]
    }

    private static func ayah(
        _ id: String,
        _ reference: String,
        _ arabic: String,
        _ transliteration: String,
        _ english: String,
        category: String = "ayah"
    ) -> SacredPassage {
        SacredPassage(
            id: id,
            title: reference,
            original: arabic,
            transliteration: transliteration,
            translation: english,
            reference: reference,
            category: category
        )
    }
}
