import FaithCore
import Foundation

enum SankalpLibrary {
    static let shlokas: [SacredPassage] = [
        shloka("gita-2-47", "Bhagavad Gita 2.47", "कर्मण्येवाधिकारस्ते मा फलेषु कदाचन।", "Karmaṇy-evādhikāras te mā phaleṣhu kadāchana", "You have a right to the work itself, never to its fruits. Do not act for reward, and do not fall into inaction."),
        shloka("gita-2-20", "Bhagavad Gita 2.20", "न जायते म्रियते वा कदाचिन्", "Na jāyate mriyate vā kadāchin", "The Self is never born and never dies. Weapons do not cut it, and fire does not burn it."),
        shloka("gita-2-14", "Bhagavad Gita 2.14", "मात्रास्पर्शास्तु कौन्तेय शीतोष्णसुखदुःखदाः", "Mātrā-sparśhās tu kaunteya śhītoṣhṇa-sukha-duḥkha-dāḥ", "Contact with the world brings heat and cold, pleasure and pain. They come and go. Learn to endure them."),
        shloka("gita-2-48", "Bhagavad Gita 2.48", "योगस्थः कुरु कर्माणि सङ्गं त्यक्त्वा धनञ्जय", "Yoga-sthaḥ kuru karmāṇi saṅgaṁ tyaktvā dhanañjaya", "Established in yoga, perform action without clinging to success or failure. Evenness of mind is yoga."),
        shloka("gita-3-19", "Bhagavad Gita 3.19", "तस्मादसक्तः सततं कार्यं कर्म समाचर", "Tasmād asaktaḥ satataṁ kāryaṁ karma samāchara", "Therefore, always do the work that must be done, without attachment. By such action a person reaches the highest."),
        shloka("gita-4-7", "Bhagavad Gita 4.7", "यदा यदा हि धर्मस्य ग्लानिर्भवति भारत", "Yadā yadā hi dharmasya glānir bhavati bhārata", "Whenever dharma declines and adharma rises, I send myself forth."),
        shloka("gita-4-8", "Bhagavad Gita 4.8", "परित्राणाय साधूनां विनाशाय च दुष्कृताम्", "Paritrāṇāya sādhūnāṁ vināśhāya cha duṣhkṛitām", "To protect the good, to set right the harmful, and to establish dharma, I appear age after age."),
        shloka("gita-5-10", "Bhagavad Gita 5.10", "ब्रह्मण्याधाय कर्माणि सङ्गं त्यक्त्वा करोति यः", "Brahmaṇy ādhāya karmāṇi saṅgaṁ tyaktvā karoti yaḥ", "One who offers actions to the Divine and lets go of clinging is untouched by fault, as a lotus leaf is untouched by water."),
        shloka("gita-6-5", "Bhagavad Gita 6.5", "उद्धरेदात्मनात्मानं नात्मानमवसादयेत्", "Uddhared ātmanātmānaṁ nātmānam avasādayet", "Lift yourself by yourself; do not drag yourself down. The self can be a friend, and the self can be an enemy."),
        shloka("gita-6-6", "Bhagavad Gita 6.6", "बन्धुरात्मात्मनस्तस्य येनात्मैवात्मना जितः", "Bandhur ātmātmanas tasya yenātmaivātmanā jitaḥ", "For one who has mastered the self, the self is a friend. For one who has not, the self remains hostile."),
        shloka("gita-6-26", "Bhagavad Gita 6.26", "यतो यतो निश्चरति मनश्चञ्चलमस्थिरम्", "Yato yato niśhcharati manaśh chañchalam asthiram", "Wherever the restless mind wanders, bring it back and place it again under the Self."),
        shloka("gita-9-22", "Bhagavad Gita 9.22", "अनन्याश्चिन्तयन्तो मां ये जनाः पर्युपासते", "Ananyāśh chintayanto māṁ ye janāḥ paryupāsate", "To those who worship with undivided attention, I carry what they lack and preserve what they have."),
        shloka("gita-9-27", "Bhagavad Gita 9.27", "यत्करोषि यदश्नासि यज्जुहोषि ददासि यत्", "Yat karoṣhi yad aśhnāsi yaj juhoṣhi dadāsi yat", "Whatever you do, eat, offer, or give, and whatever austerity you practice, offer it to Me."),
        shloka("gita-12-13", "Bhagavad Gita 12.13", "अद्वेष्टा सर्वभूतानां मैत्रः करुण एव च", "Adveṣhṭā sarva-bhūtānāṁ maitraḥ karuṇa eva cha", "The one who hates no creature, who is friendly and compassionate, free of I and mine, is dear to Me."),
        shloka("gita-18-66", "Bhagavad Gita 18.66", "सर्वधर्मान्परित्यज्य मामेकं शरणं व्रज", "Sarva-dharmān parityajya mām ekaṁ śharaṇaṁ vraja", "Letting go of every other refuge, come to Me alone. I will free you from all that binds. Do not grieve."),
        shloka("gita-2-50", "Bhagavad Gita 2.50", "बुद्धियुक्तो जहातीह उभे सुकृतदुष्कृते", "Buddhi-yukto jahātīha ubhe sukṛita-duṣhkṛite", "One joined to wisdom leaves behind both good and bad results in this life. Yoga is skill in action."),
        shloka("gita-3-35", "Bhagavad Gita 3.35", "श्रेयान्स्वधर्मो विगुणः परधर्मात्स्वनुष्ठितात्", "Śhreyān sva-dharmo viguṇaḥ para-dharmāt sv-anuṣhṭhitāt", "Better one's own dharma, even if imperfect, than another's well performed. Follow the work that is truly yours."),
        shloka("gita-8-7", "Bhagavad Gita 8.7", "तस्मात्सर्वेषु कालेषु मामनुस्मर युध्य च", "Tasmāt sarveṣhu kāleṣhu mām anusmara yudhya cha", "Therefore remember Me at all times, and act. With mind and intellect offered, you will come to Me."),
        shloka("gita-11-33", "Bhagavad Gita 11.33", "तस्मात्त्वमुत्तिष्ठ यशो लभस्व", "Tasmāt tvam uttiṣhṭha yaśho labhasva", "Therefore arise and win honor. Meet the task in front of you; the outcome is already held in a larger order."),
        shloka("gita-16-1", "Bhagavad Gita 16.1", "अभयं सत्त्वसंशुद्धिर्ज्ञानयोगव्यवस्थितिः", "Abhayaṁ sattva-saṁśhuddhir jñāna-yoga-vyavasthitiḥ", "Fearlessness, purity of heart, and steadiness in knowledge and yoga are marks of a divine nature."),
        shloka("gita-17-15", "Bhagavad Gita 17.15", "अनुद्वेगकरं वाक्यं सत्यं प्रियहितं च यत्", "Anudvega-karaṁ vākyaṁ satyaṁ priya-hitaṁ cha yat", "Speech that does not agitate, that is true, kind, and beneficial, and regular study of sacred words: this is austerity of speech."),
        shloka("gita-18-46", "Bhagavad Gita 18.46", "यतः प्रवृत्तिर्भूतानां येन सर्वमिदं ततम्", "Yataḥ pravṛittir bhūtānāṁ yena sarvam idaṁ tatam", "By worshipping, through one's own work, the One from whom all beings arise, a person reaches fulfillment.")
    ]

    static let mantras: [SacredPassage] = [
        shloka("om", "Pranava", "ॐ", "Oṁ", "The seed sound of the Absolute; begin and end practice here.", category: "mantra"),
        shloka("gayatri", "Gayatri Mantra", "ॐ भूर्भुवः स्वः तत्सवितुर्वरेण्यं भर्गो देवस्य धीमहि धियो यो नः प्रचोदयात्", "Oṁ bhūr bhuvaḥ svaḥ tat savitur vareṇyaṁ bhargo devasya dhīmahi dhiyo yo naḥ prachodayāt", "We meditate on the radiant light of the Divine that illumines all realms. May that light inspire our understanding.", category: "mantra"),
        shloka("mahamrityunjaya", "Mahamrityunjaya", "ॐ त्र्यम्बकं यजामहे सुगन्धिं पुष्टिवर्धनम्", "Oṁ tryambakaṁ yajāmahe sugandhiṁ puṣhṭi-vardhanam", "We worship the three-eyed One who nourishes all. May we be released from fear of death as a ripe fruit leaves the vine.", category: "mantra"),
        shloka("asato-ma", "Pavamana", "असतो मा सद्गमय तमसो मा ज्योतिर्गमय", "Asato mā sad gamaya tamaso mā jyotir gamaya", "Lead me from the unreal to the real, from darkness to light, from death to immortality.", category: "mantra"),
        shloka("lokah", "Lokah Samastah", "लोकाः समस्ताः सुखिनो भवन्तु", "Lokāḥ samastāḥ sukhino bhavantu", "May all beings everywhere be happy and free.", category: "mantra"),
        shloka("shanti", "Shanti Path", "ॐ सर्वे भवन्तु सुखिनः सर्वे सन्तु निरामयाः", "Oṁ sarve bhavantu sukhinaḥ sarve santu nirāmayāḥ", "May all be happy. May all be free from illness. May all see what is auspicious.", category: "mantra")
    ]

    static func dailyShloka() -> SacredPassage {
        DailyContentRotator.passage(from: shlokas, salt: FaithBrandConfig.sankalp.contentSalt) ?? shlokas[0]
    }

    private static func shloka(
        _ id: String,
        _ reference: String,
        _ devanagari: String,
        _ transliteration: String,
        _ meaning: String,
        category: String = "shloka"
    ) -> SacredPassage {
        SacredPassage(
            id: id,
            title: reference,
            original: devanagari,
            transliteration: transliteration,
            translation: meaning,
            reference: reference,
            category: category
        )
    }
}
