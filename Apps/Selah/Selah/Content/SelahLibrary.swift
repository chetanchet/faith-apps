import FaithCore
import Foundation

enum SelahLibrary {
    static let verses: [SacredPassage] = [
        verse("psalm-46-10", "Psalm 46:10", "Be still, and know that I am God.", "Be still, and know that I am God: I will be exalted among the heathen, I will be exalted in the earth."),
        verse("lamentations-3-22-23", "Lamentations 3:22-23", "Yahweh’s loving kindnesses indeed never cease, for his compassions don’t fail. They are new every morning; great is your faithfulness.", "It is of the LORD's mercies that we are not consumed, because his compassions fail not. They are new every morning: great is thy faithfulness."),
        verse("philippians-4-6-7", "Philippians 4:6-7", "In nothing be anxious, but in everything, by prayer and petition with thanksgiving, let your requests be made known to God. And the peace of God, which surpasses all understanding, will guard your hearts and your thoughts in Christ Jesus.", "Be careful for nothing; but in every thing by prayer and supplication with thanksgiving let your requests be made known unto God. And the peace of God, which passeth all understanding, shall keep your hearts and minds through Christ Jesus."),
        verse("matthew-11-28", "Matthew 11:28", "Come to me, all you who labor and are heavily burdened, and I will give you rest.", "Come unto me, all ye that labour and are heavy laden, and I will give you rest."),
        verse("isaiah-41-10", "Isaiah 41:10", "Don’t you be afraid, for I am with you. Don’t be dismayed, for I am your God. I will strengthen you. Yes, I will help you. Yes, I will uphold you with the right hand of my righteousness.", "Fear thou not; for I am with thee: be not dismayed; for I am thy God: I will strengthen thee; yea, I will help thee; yea, I will uphold thee with the right hand of my righteousness."),
        verse("proverbs-3-5-6", "Proverbs 3:5-6", "Trust in Yahweh with all your heart, and don’t lean on your own understanding. In all your ways acknowledge him, and he will make your paths straight.", "Trust in the LORD with all thine heart; and lean not unto thine own understanding. In all thy ways acknowledge him, and he shall direct thy paths."),
        verse("joshua-1-9", "Joshua 1:9", "Haven’t I commanded you? Be strong and courageous. Don’t be afraid. Don’t be dismayed, for Yahweh your God is with you wherever you go.", "Have not I commanded thee? Be strong and of a good courage; be not afraid, neither be thou dismayed: for the LORD thy God is with thee whithersoever thou goest."),
        verse("psalm-23-1", "Psalm 23:1", "Yahweh is my shepherd: I shall lack nothing.", "The LORD is my shepherd; I shall not want."),
        verse("john-14-27", "John 14:27", "Peace I leave with you. My peace I give to you; not as the world gives, give I to you. Don’t let your heart be troubled, neither let it be fearful.", "Peace I leave with you, my peace I give unto you: not as the world giveth, give I unto you. Let not your heart be troubled, neither let it be afraid."),
        verse("romans-8-28", "Romans 8:28", "We know that all things work together for good for those who love God, to those who are called according to his purpose.", "And we know that all things work together for good to them that love God, to them who are the called according to his purpose."),
        verse("psalm-119-105", "Psalm 119:105", "Your word is a lamp to my feet, and a light for my path.", "Thy word is a lamp unto my feet, and a light unto my path."),
        verse("micah-6-8", "Micah 6:8", "He has shown you, O man, what is good. What does Yahweh require of you, but to act justly, to love mercy, and to walk humbly with your God?", "He hath shewed thee, O man, what is good; and what doth the LORD require of thee, but to do justly, and to love mercy, and to walk humbly with thy God?"),
        verse("galatians-5-22-23", "Galatians 5:22-23", "But the fruit of the Spirit is love, joy, peace, patience, kindness, goodness, faith, gentleness, and self-control.", "But the fruit of the Spirit is love, joy, peace, longsuffering, gentleness, goodness, faith, meekness, temperance."),
        verse("2-corinthians-12-9", "2 Corinthians 12:9", "He has said to me, “My grace is sufficient for you, for my power is made perfect in weakness.”", "My grace is sufficient for thee: for my strength is made perfect in weakness."),
        verse("psalm-27-1", "Psalm 27:1", "Yahweh is my light and my salvation. Whom shall I fear? Yahweh is the strength of my life. Of whom shall I be afraid?", "The LORD is my light and my salvation; whom shall I fear? the LORD is the strength of my life; of whom shall I be afraid?"),
        verse("isaiah-40-31", "Isaiah 40:31", "But those who wait for Yahweh will renew their strength. They will mount up with wings like eagles. They will run, and not be weary. They will walk, and not faint.", "But they that wait upon the LORD shall renew their strength; they shall mount up with wings as eagles; they shall run, and not be weary; and they shall walk, and not faint."),
        verse("matthew-6-33", "Matthew 6:33", "But seek first God’s Kingdom, and his righteousness; and all these things will be given to you as well.", "But seek ye first the kingdom of God, and his righteousness; and all these things shall be added unto you."),
        verse("james-1-5", "James 1:5", "But if any of you lacks wisdom, let him ask of God, who gives to all liberally and without reproach; and it will be given to him.", "If any of you lack wisdom, let him ask of God, that giveth to all men liberally, and upbraideth not; and it shall be given him."),
        verse("psalm-34-8", "Psalm 34:8", "Oh taste and see that Yahweh is good. Blessed is the man who takes refuge in him.", "O taste and see that the LORD is good: blessed is the man that trusteth in him."),
        verse("1-peter-5-7", "1 Peter 5:7", "Casting all your worries on him, because he cares for you.", "Casting all your care upon him; for he careth for you."),
        verse("colossians-3-15", "Colossians 3:15", "And let the peace of God rule in your hearts, to which also you were called in one body; and be thankful.", "And let the peace of God rule in your hearts, to the which also ye are called in one body; and be ye thankful."),
        verse("hebrews-4-16", "Hebrews 4:16", "Let us therefore draw near with boldness to the throne of grace, that we may receive mercy, and may find grace for help in time of need.", "Let us therefore come boldly unto the throne of grace, that we may obtain mercy, and find grace to help in time of need."),
        verse("psalm-91-1", "Psalm 91:1", "He who dwells in the secret place of the Most High will rest in the shadow of the Almighty.", "He that dwelleth in the secret place of the most High shall abide under the shadow of the Almighty."),
        verse("john-3-16", "John 3:16", "For God so loved the world, that he gave his one and only Son, that whoever believes in him should not perish, but have eternal life.", "For God so loved the world, that he gave his only begotten Son, that whosoever believeth in him should not perish, but have everlasting life."),
        verse("romans-12-2", "Romans 12:2", "Don’t be conformed to this world, but be transformed by the renewing of your mind.", "And be not conformed to this world: but be ye transformed by the renewing of your mind."),
        verse("psalm-19-14", "Psalm 19:14", "Let the words of my mouth and the meditation of my heart be acceptable in your sight, Yahweh, my rock, and my redeemer.", "Let the words of my mouth, and the meditation of my heart, be acceptable in thy sight, O LORD, my strength, and my redeemer."),
        verse("zephaniah-3-17", "Zephaniah 3:17", "Yahweh, your God, is among you, a mighty one who will save. He will rejoice over you with joy. He will calm you in his love. He will rejoice over you with singing.", "The LORD thy God in the midst of thee is mighty; he will save, he will rejoice over thee with joy; he will rest in his love, he will joy over thee with singing."),
        verse("matthew-5-16", "Matthew 5:16", "Even so, let your light shine before men; that they may see your good works, and glorify your Father who is in heaven.", "Let your light so shine before men, that they may see your good works, and glorify your Father which is in heaven."),
        verse("psalm-37-5", "Psalm 37:5", "Commit your way to Yahweh. Trust also in him, and he will do this.", "Commit thy way unto the LORD; trust also in him; and he shall bring it to pass."),
        verse("2-timothy-1-7", "2 Timothy 1:7", "For God didn’t give us a spirit of fear, but of power, love, and self-control.", "For God hath not given us the spirit of fear; but of power, and of love, and of a sound mind."),
        verse("psalm-121-1-2", "Psalm 121:1-2", "I will lift up my eyes to the hills. Where does my help come from? My help comes from Yahweh, who made heaven and earth.", "I will lift up mine eyes unto the hills, from whence cometh my help. My help cometh from the LORD, which made heaven and earth."),
        verse("jeremiah-29-11", "Jeremiah 29:11", "For I know the thoughts that I think toward you, says Yahweh, thoughts of peace, and not of evil, to give you hope and a future.", "For I know the thoughts that I think toward you, saith the LORD, thoughts of peace, and not of evil, to give you an expected end.")
    ]

    static let prayers: [GuidedPrayer] = [
        GuidedPrayer(
            id: "morning",
            title: "Morning Prayer",
            slot: "morning",
            body: "Lord, the day is yours before it is mine. Quiet the urge to reach for the phone. Give me a clean first attention: gratitude, Scripture, and one faithful next step. Guard my eyes and my hours.",
            durationMinutes: 3
        ),
        GuidedPrayer(
            id: "midday",
            title: "Midday Prayer",
            slot: "midday",
            body: "Jesus, I pause in the middle of the noise. Reset my motives. If I have been scattered, gather me. If I have been proud, humble me. Let the next hour be useful and kind.",
            durationMinutes: 2
        ),
        GuidedPrayer(
            id: "evening",
            title: "Evening Prayer",
            slot: "evening",
            body: "Father, I return what I cannot carry. Forgive what I did poorly, receive what I did well, and keep watch while I rest. Teach me to end the day without one more scroll.",
            durationMinutes: 3
        ),
        GuidedPrayer(
            id: "peace",
            title: "Prayer for Peace",
            slot: "peace",
            body: "Prince of Peace, my thoughts are loud. Breathe your calm into this room. I release the need to check, refresh, and compare. Hold my heart until it is still.",
            durationMinutes: 2
        ),
        GuidedPrayer(
            id: "gratitude",
            title: "Prayer of Gratitude",
            slot: "gratitude",
            body: "Thank you for breath, bread, and mercy that is new this morning. Thank you for people who have been patient with me. Make gratitude louder than complaint today.",
            durationMinutes: 2
        )
    ]

    static func dailyVerse(translation: String) -> SacredPassage {
        var passage = DailyContentRotator.passage(from: verses, salt: FaithBrandConfig.selah.contentSalt) ?? verses[0]
        passage.translation = passage.resolvedTranslation(preferring: translation)
        return passage
    }

    private static func verse(_ id: String, _ reference: String, _ web: String, _ kjv: String) -> SacredPassage {
        SacredPassage(
            id: id,
            title: reference,
            translation: web,
            reference: reference,
            category: "verse",
            translationWEB: web,
            translationKJV: kjv
        )
    }
}
