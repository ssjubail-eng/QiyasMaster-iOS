import Foundation

enum QiyasQuestionBank {

    static func questions(for track: ExamTrack) -> [TrainingQuestion] {
        allQuestions.filter { $0.track == track }
    }

    static func questions(for section: ExamSection, topic: String? = nil, difficulty: QuestionDifficulty? = nil) -> [TrainingQuestion] {
        allQuestions.filter { q in
            q.section == section &&
            (topic == nil || topic == "الكل" || q.topic == topic) &&
            (difficulty == nil || q.difficulty == difficulty)
        }
    }

    static func topics(for section: ExamSection) -> [String] {
        let seen = NSMutableOrderedSet()
        for q in allQuestions where q.section == section {
            seen.add(q.topic)
        }
        return (seen.array as? [String]) ?? []
    }

    static func buildMockQuestions(for blueprint: MockExamBlueprint) -> [TrainingQuestion] {
        var pool: [TrainingQuestion] = []
        let perSection = max(1, blueprint.questionCount / max(1, blueprint.sections.count))
        for section in blueprint.sections {
            let sectionPool = questions(for: section).shuffled()
            pool.append(contentsOf: sectionPool.prefix(perSection))
        }
        if pool.count < blueprint.questionCount {
            let existingIds = Set(pool.map(\.id))
            let extra = allQuestions
                .filter { blueprint.sections.contains($0.section) && !existingIds.contains($0.id) }
                .shuffled()
            pool.append(contentsOf: extra.prefix(blueprint.questionCount - pool.count))
        }
        return Array(pool.prefix(blueprint.questionCount))
    }

    static let mockBlueprints: [MockExamBlueprint] = [
        // القدرات
        MockExamBlueprint(
            id: "mock_qudurat_full",
            track: .qudurat,
            title: "اختبار القدرات الافتراضي الشامل",
            subtitle: "محاكاة كاملة للقسمين الكمي واللفظي بأسلوب قياس المحوسب",
            sections: [.quant, .verbal],
            questionCount: 40,
            durationMinutes: 40,
            badgeText: "محاكي قياس"
        ),
        MockExamBlueprint(
            id: "mock_qudurat_quant",
            track: .qudurat,
            title: "اختبار القدرات الكمي المكثف",
            subtitle: "تركيز على الجبر، الهندسة، النسب، الجذور، والمقارنات الكمية",
            sections: [.quant],
            questionCount: 25,
            durationMinutes: 25,
            badgeText: "كمي مكثف"
        ),
        MockExamBlueprint(
            id: "mock_qudurat_verbal",
            track: .qudurat,
            title: "اختبار القدرات اللفظي المكثف",
            subtitle: "تناظر لفظي، إكمال جمل، خطأ سياقي، استيعاب المقروء، وربط منطقي",
            sections: [.verbal],
            questionCount: 25,
            durationMinutes: 20,
            badgeText: "لفظي مكثف"
        ),
        // التحصيلي
        MockExamBlueprint(
            id: "mock_tahsili_full",
            track: .tahsili,
            title: "الاختبار التحصيلي الافتراضي الشامل",
            subtitle: "توزيع متوازن للمواد الأربع: رياضيات، فيزياء، كيمياء، أحياء",
            sections: [.math, .physics, .chemistry, .biology],
            questionCount: 40,
            durationMinutes: 40,
            badgeText: "شامل ٤ مواد"
        ),
        MockExamBlueprint(
            id: "mock_tahsili_math_phys",
            track: .tahsili,
            title: "اختبار التحصيلي المكثف (رياضيات + فيزياء)",
            subtitle: "تحدي المسائل الحسابية والقوانين الفيزيائية والتكامل",
            sections: [.math, .physics],
            questionCount: 24,
            durationMinutes: 25,
            badgeText: "تخصصي"
        ),
        MockExamBlueprint(
            id: "mock_tahsili_chem_bio",
            track: .tahsili,
            title: "اختبار التحصيلي المكثف (كيمياء + أحياء)",
            subtitle: "تركيز على التفاعلات، العضوية، الوراثة، وأجهزة الجسم",
            sections: [.chemistry, .biology],
            questionCount: 24,
            durationMinutes: 22,
            badgeText: "تخصصي"
        )
    ]

    static let studyLaws: [StudyLawCard] = [
        // قوانين القدرات
        StudyLawCard(
            id: "law_q_1",
            track: .qudurat,
            section: .quant,
            title: "قانون السرعة المتوسطة (ذهاب وعودة)",
            formulaOrRule: "السرعة المتوسطة = (٢ × ع١ × ع٢) ÷ (ع١ + ع٢)",
            example: "ذهب أحمد بسرعة ٦٠ كم/س وعاد بسرعة ٤٠ كم/س، فالمتوسطة = (٢×٦٠×٤٠) ÷ ١٠٠ = ٤٨ كم/س."
        ),
        StudyLawCard(
            id: "law_q_2",
            track: .qudurat,
            section: .quant,
            title: "الزمن اللازم للعمل المشترك",
            formulaOrRule: "١/ن = ١/ن١ + ١/ن٢  ← أو مباشرة: (ن١ × ن٢) ÷ (ن١ + ن٢)",
            example: "ينجز الأول العمل في ٣ ساعات والثاني في ٦ ساعات: معاً = (٣×٦)÷(٣+٦) = ٢ ساعة."
        ),
        StudyLawCard(
            id: "law_q_3",
            track: .qudurat,
            section: .quant,
            title: "مجموع الزوايا الداخلية لمضلع",
            formulaOrRule: "مجموع الزوايا = (ن - ٢) × ١٨٠°",
            example: "السداسي المنتظم: (٦ - ٢) × ١٨٠ = ٧٢٠°، وكل زاوية داخلية = ٧٢٠ ÷ ٦ = ١٢٠°."
        ),
        StudyLawCard(
            id: "law_q_4",
            track: .qudurat,
            section: .quant,
            title: "مثلثات فيثاغورس الشهيرة",
            formulaOrRule: "(٣، ٤، ٥) — (٦، ٨، ١٠) — (٥، ١٢، ١٣) — (٨، ١٥، ١٧)",
            example: "احفظ هذه الثلاثيات لتوفير ٤٠ ثانية في مسائل الأشكال الهندسية دون حساب الجذور."
        ),
        StudyLawCard(
            id: "law_q_5",
            track: .qudurat,
            section: .quant,
            title: "نسبة الزيادة أو النقصان المتتالية",
            formulaOrRule: "التغير الصافي٪ = أ + ب + (أ × ب) ÷ ١٠٠",
            example: "زيادة ٢٠٪ ثم خصم ٢٠٪: +٢٠ - ٢٠ + (٢٠×-٢٠)÷١٠٠ = -٤٪ (نقصان صافي ٤٪)."
        ),
        StudyLawCard(
            id: "law_q_6",
            track: .qudurat,
            section: .verbal,
            title: "استراتيجية التناظر اللفظي",
            formulaOrRule: "حدد العلاقة بدقة + اتجاهها (من اليمين لليسار أم العكس) قبل النظر للخيارات",
            example: "علاقة (سبب : نتيجة) تختلف عن (نتيجة : سبب)، وكذلك (جزء : كل) تختلف عن (كل : جزء)."
        ),
        StudyLawCard(
            id: "law_q_7",
            track: .qudurat,
            section: .verbal,
            title: "استراتيجية الخطأ السياقي",
            formulaOrRule: "قسّم الجملة إلى شطرين وتأكد من توافق الكلمة الملونة مع المعنى العام وإلا ابحث عن ضدها",
            example: "غالباً الكلمة الخاطئة تكون عكس المقصود تماماً (مثل: الفشل بدل النجاح، الصدق بدل الكذب)."
        ),
        // قوانين التحصيلي
        StudyLawCard(
            id: "law_t_1",
            track: .tahsili,
            section: .math,
            title: "قاعدة مشتقة القوة والتكامل الأساسي",
            formulaOrRule: "d/dx (xⁿ) = n·xⁿ⁻¹  |  ∫ xⁿ dx = xⁿ⁺¹ / (n+1) + C",
            example: "مشتقة ٣س⁴ هي ١٢س³، وتكامل ٣س² هو س³ + ث."
        ),
        StudyLawCard(
            id: "law_t_2",
            track: .tahsili,
            section: .math,
            title: "معادلة الدائرة والبعد بين نقطتين",
            formulaOrRule: "(x - h)² + (y - k)² = r²  |  المسافة = √((x₂-x₁)² + (y₂-y₁)²)",
            example: "دائرة مركزها (٢، -٣) ونصف قطرها ٥ معادلتها: (x-2)² + (y+3)² = 25."
        ),
        StudyLawCard(
            id: "law_t_3",
            track: .tahsili,
            section: .physics,
            title: "قانون أوم والقدرة الكهربائية",
            formulaOrRule: "V = I × R  |  P = I × V = I² × R = V² / R",
            example: "مقاومة ٥ أوم يمر بها تيار ٢ أمبير: الجهد = ١٠ فولت، والقدرة = ٢٠ واط."
        ),
        StudyLawCard(
            id: "law_t_4",
            track: .tahsili,
            section: .physics,
            title: "قانون حفظ الطاقة وطاقة الحركة",
            formulaOrRule: "KE = ½ m v²  |  PE = m g h",
            example: "إذا تضاعفت السرعة مرتين فإن الطاقة الحركية تزداد ٤ مرات."
        ),
        StudyLawCard(
            id: "law_t_5",
            track: .tahsili,
            section: .chemistry,
            title: "حساب عدد المولات والرقم الهيدروجيني",
            formulaOrRule: "n = الكتلة (جم) ÷ الكتلة المولية  |  pH = -log[H⁺]  |  pH + pOH = 14",
            example: "إذا كان [H⁺] = 10⁻³ M فإن pH = 3 و pOH = 11 (وسط حمضي)."
        ),
        StudyLawCard(
            id: "law_t_6",
            track: .tahsili,
            section: .biology,
            title: "قواعد الاقتران النيتروجيني في DNA و RNA",
            formulaOrRule: "في DNA: (A ↔ T) و (G ↔ C) | في RNA: (A ↔ U) و (G ↔ C)",
            example: "إذا كانت نسبة الأدينين A = ٢٠٪ في DNA فالثايمين T = ٢٠٪ والسايتوسين C = ٣٠٪."
        ),
        StudyLawCard(
            id: "law_q_8",
            track: .qudurat,
            section: .quant,
            title: "قانون الزاوية بين عقربي الساعة",
            formulaOrRule: "الزاوية = | (الساعات × ٣٠) - (الدقائق × ٥.٥) |",
            example: "الساعة ٤:٢٠ ← |١٢٠ - ١١٠| = ١٠° (وإذا نتج > ١٨٠° نطرح من ٣٦٠°)."
        ),
        StudyLawCard(
            id: "law_q_9",
            track: .qudurat,
            section: .quant,
            title: "زكاة المال وحساب رأس المال",
            formulaOrRule: "مقدار الزكاة = المال ÷ ٤٠  |  رأس المال = مقدار الزكاة × ٤٠",
            example: "إذا أخرج ١٢٠٠ ريال زكاة (٢.٥٪) فإن رأس ماله = ١٢٠٠ × ٤٠ = ٤٨٠٠٠ ريال."
        ),
        StudyLawCard(
            id: "law_q_10",
            track: .qudurat,
            section: .quant,
            title: "آحاد قوى الأعداد الكبيرة",
            formulaOrRule: "اقسم الأس على ٤ واستخدم الباقي (١، ٢، ٣، أو ٤ إذا كان الباقي صفراً)",
            example: "آحاد ٣¹⁰: ١٠ ÷ ٤ الباقي ٢ ← آحاد ٣² = ٩."
        ),
        StudyLawCard(
            id: "law_q_11",
            track: .qudurat,
            section: .verbal,
            title: "استراتيجية استيعاب المقروء",
            formulaOrRule: "اقرأ السؤال أولاً ثم ابحث عن الكلمات المفتاحية داخل الفقرة دون الاعتماد على معلومات خارجية",
            example: "في أسئلة الضمائر (على من يعود الضمير) اقرأ الجملة التي قبل الضمير مباشرة."
        ),
        StudyLawCard(
            id: "law_t_7",
            track: .tahsili,
            section: .math,
            title: "مجموع المتسلسلة الهندسية اللانهائية",
            formulaOrRule: "S = a₁ / (1 - r)   بشرط |r| < 1",
            example: "٨ + ٤ + ٢ + ... ← الأساس r = 0.5 ← S = 8 ÷ 0.5 = 16."
        ),
        StudyLawCard(
            id: "law_t_8",
            track: .tahsili,
            section: .math,
            title: "الاختلاف المركزي للقطوع المخروطية",
            formulaOrRule: "دائرة: e = 0 | ناقص: 0 < e < 1 | مكافئ: e = 1 | زائد: e > 1",
            example: "أي قطع اختلافه المركزي ١.٤ هو قطع زائد مباشرة."
        ),
        StudyLawCard(
            id: "law_t_9",
            track: .tahsili,
            section: .physics,
            title: "كمية الحرارة والمحولات الكهربائية",
            formulaOrRule: "Q = m · c · ΔT   |   Vs / Vp = Ns / Np",
            example: "إذا تضاعف عدد لفات الملف الثانوي ٣ مرات تضاعف الجهد الخارج ٣ مرات."
        ),
        StudyLawCard(
            id: "law_t_10",
            track: .tahsili,
            section: .chemistry,
            title: "المولارية والتخفيف والغاز المثالي",
            formulaOrRule: "M = n / V(L)   |   M₁V₁ = M₂V₂   |   1 mol @ STP = 22.4 L",
            example: "لتخفيف محلول ٤ مولار إلى ١ مولار بحجم ٢٠٠ مل نسحب ٥٠ مل ونكمل بالماء."
        ),
        StudyLawCard(
            id: "law_t_11",
            track: .tahsili,
            section: .biology,
            title: "قاعدة الـ ١٠٪ البيئية وحجرات القلب",
            formulaOrRule: "طاقة السلسلة: تنتقل ١٠٪ فقط لكل مستوى | القلب: أسماك(٢) برمائيات(٣) ثدييات(٤)",
            example: "إذا كان لدى المنتجات ١٠٠٠ جول يصل للمستهلك الأول ١٠٠ جول وللثاني ١٠ جول."
        )
    ]

    static let allQuestions: [TrainingQuestion] = {
        var combined: [TrainingQuestion] = []
        combined.append(contentsOf: quduratQuantQuestions)
        combined.append(contentsOf: quduratQuantExtraQuestions)
        combined.append(contentsOf: mathGeometryExtraQuestions)
        combined.append(contentsOf: quduratVerbalQuestions)
        combined.append(contentsOf: quduratVerbalExtraQuestions)
        combined.append(contentsOf: tahsiliMathQuestions)
        combined.append(contentsOf: tahsiliMathExtraQuestions)
        combined.append(contentsOf: tahsiliPhysicsQuestions)
        combined.append(contentsOf: tahsiliPhysicsExtraQuestions)
        combined.append(contentsOf: tahsiliChemistryQuestions)
        combined.append(contentsOf: tahsiliChemistryExtraQuestions)
        combined.append(contentsOf: tahsiliBiologyQuestions)
        combined.append(contentsOf: tahsiliBiologyExtraQuestions)
        return combined
    }()

    // MARK: - 1. القدرات - القسم الكمي
    static let quduratQuantQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "qq_01",
            track: .qudurat,
            section: .quant,
            topic: "الجبر والمعادلات",
            difficulty: .foundation,
            prompt: "إذا كان ٣س + ٥ = ٢٠، فما قيمة ٦س - ٤؟",
            options: ["٢٠", "٢٦", "٣٠", "٢٤"],
            correctIndex: 1,
            explanation: "٣س = ٢٠ - ٥ = ١٥، إذن س = ٥. بالتعويض: ٦(٥) - ٤ = ٣٠ - ٤ = ٢٦.",
            strategyTip: "لا داعي لإيجاد س أحياناً: اضرب المعادلة الأولى في ٢ لتحصل على ٦س + ١٠ = ٤٠، إذن ٦س = ٣٠، ثم اطرح ٤ = ٢٦."
        ),
        TrainingQuestion(
            id: "qq_02",
            track: .qudurat,
            section: .quant,
            topic: "النسب والتناسب",
            difficulty: .standard,
            prompt: "اشترى تاجر سلعة بمبلغ ٤٠٠ ريال وباعها بربح ٢٥٪، فما سعر البيع؟",
            options: ["٤٧٥ ريال", "٥٠٠ ريال", "٥٢٥ ريال", "٤٨٠ ريال"],
            correctIndex: 1,
            explanation: "٢٥٪ تعني ربع المبلغ. ربع الـ ٤٠٠ = ١٠٠ ريال. سعر البيع = ٤٠٠ + ١٠٠ = ٥٠٠ ريال.",
            strategyTip: "حوّل النسب المشهورة فوراً لكسور: ٢٥٪ = ¼، ٢٠٪ = ⅕، ٥٠٪ = ½، ١٠٪ = ⅒."
        ),
        TrainingQuestion(
            id: "qq_03",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            prompt: "ما قياس الزاوية الداخلية الواحدة في مضلع خماسي منتظم؟",
            options: ["٩٠°", "١٠٨°", "١٢٠°", "١٣٥°"],
            correctIndex: 1,
            explanation: "مجموع الزوايا = (٥ - ٢) × ١٨٠ = ٥٤٠°. قياس الزاوية الواحدة = ٥٤٠ ÷ ٥ = ١٠٨°.",
            strategyTip: "احفظ: المثلث المنتظم ٦٠°، المربع ٩٠°، الخماسي ١٠٨°، السداسي ١٢٠°، الثماني ١٣٥°."
        ),
        TrainingQuestion(
            id: "qq_04",
            track: .qudurat,
            section: .quant,
            topic: "المقارنات الكمية",
            difficulty: .standard,
            comparisonA: "مساحة مربع طول ضلعه ٦ سم",
            comparisonB: "مساحة مثلث قاعدته ١٢ سم وارتفاعه ٦ سم",
            prompt: "قارن بين القيمتين التاليتين:",
            options: [
                "القيمة الأولى أكبر من الثانية",
                "القيمة الثانية أكبر من الأولى",
                "القيمتان متساويتان",
                "المعطيات غير كافية"
            ],
            correctIndex: 2,
            explanation: "مساحة المربع = ٦ × ٦ = ٣٦ سم². مساحة المثلث = ½ × ١٢ × ٦ = ٣٦ سم². إذن القيمتان متساويتان.",
            strategyTip: "في المقارنات احسب كل قيمة بأبسط صورة ثم قارن؛ لا تتسرع قبل حساب المثلث بنصف القاعدة."
        ),
        TrainingQuestion(
            id: "qq_05",
            track: .qudurat,
            section: .quant,
            topic: "المسائل الحركية",
            difficulty: .advanced,
            prompt: "سارت سيارة من الرياض إلى الدمام بسرعة ١٢٠ كم/س، وعادت في نفس الطريق بسرعة ٨٠ كم/س. ما متوسط السرعة للرحلة كاملة؟",
            options: ["١٠٠ كم/س", "٩٦ كم/س", "٩٨ كم/س", "٩٢ كم/س"],
            correctIndex: 1,
            explanation: "متوسط السرعة = (٢ × ١٢٠ × ٨٠) ÷ (١٢٠ + ٨٠) = ١٩٢٠٠ ÷ ٢٠٠ = ٩٦ كم/س.",
            strategyTip: "تجنب الفخ المشهور بأخذ المتوسط الحسابي (١٠٠)! استخدم دائماً قانون (٢×ع١×ع٢)÷(ع١+ع٢) عندما تتساوى المسافتان."
        ),
        TrainingQuestion(
            id: "qq_06",
            track: .qudurat,
            section: .quant,
            topic: "الإحصاء والاحتمالات",
            difficulty: .foundation,
            prompt: "إذا كان المتوسط الحسابي للأعداد (٨، ١٢، س، ٢٠) يساوي ١٥، فما قيمة س؟",
            options: ["١٥", "١٨", "٢٠", "٢٢"],
            correctIndex: 2,
            explanation: "مجموع الأعداد = المتوسط × العدد = ١٥ × ٤ = ٦٠. مجموع الأعداد المعلومة = ٨ + ١٢ + ٢٠ = ٤٠. إذن س = ٦٠ - ٤٠ = ٢٠.",
            strategyTip: "المجموع الكلي = المتوسط × عدد القيم، هذه القاعدة تحل ٩٠٪ من أسئلة المتوسطات في القدرات."
        ),
        TrainingQuestion(
            id: "qq_07",
            track: .qudurat,
            section: .quant,
            topic: "النسب والتناسب",
            difficulty: .advanced,
            prompt: "ارتفع سعر جهاز بنسبة ٢٠٪ ثم انخفض السعر الجديد بنسبة ٢٠٪. ما نسبة التغير الإجمالية مقارنة بالسعر الأصلي؟",
            options: ["لم يتغير السعر", "نقص ٤٪", "زاد ٤٪", "نقص ٢٪"],
            correctIndex: 1,
            explanation: "نفرض السعر ١٠٠ ريال: بعد زيادة ٢٠٪ يصبح ١٢٠ ريال، ثم خصم ٢٠٪ من ١٢٠ = ٢٤ ريال ← ١٢٠ - ٢٤ = ٩٦ ريال. إذن نقص ٤٪.",
            strategyTip: "افترض دائماً أن السعر الأصلي = ١٠٠ في مسائل النسب المتتالية لتصل للإجابة في ١٠ ثوانٍ."
        ),
        TrainingQuestion(
            id: "qq_08",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            prompt: "مثلث قائم الزاوية طولا ضلعي القائمة فيه ٥ سم و١٢ سم. ما محيطه؟",
            options: ["٢٥ سم", "٣٠ سم", "٣٥ سم", "٢٧ سم"],
            correctIndex: 1,
            explanation: "من ثلاثيات فيثاغورس الشهيرة (٥، ١٢، ١٣) الوتر = ١٣ سم. المحيط = ٥ + ١٢ + ١٣ = ٣٠ سم.",
            strategyTip: "تذكر ثلاثية (٥، ١٢، ١٣) فوراً دون تربيع."
        ),
        TrainingQuestion(
            id: "qq_09",
            track: .qudurat,
            section: .quant,
            topic: "الجبر والمعادلات",
            difficulty: .standard,
            prompt: "إذا كان س + ص = ٩، و س² - ص² = ٣٦، فما قيمة س - ص؟",
            options: ["٣", "٤", "٦", "٥"],
            correctIndex: 1,
            explanation: "س² - ص² = (س - ص)(س + ص) ← ٣٦ = (س - ص) × ٩ ← س - ص = ٣٦ ÷ ٩ = ٤.",
            strategyTip: "الفرق بين مربعين يتكرر كثيراً في القدرات: (أ² - ب²) = (أ - ب)(أ + ب)."
        ),
        TrainingQuestion(
            id: "qq_10",
            track: .qudurat,
            section: .quant,
            topic: "العمل المشترك",
            difficulty: .standard,
            prompt: "ينجز خالد عملاً في ٤ ساعات، وينجزه فيصل في ١٢ ساعة. كم ساعة يحتاجان لإنجاز العمل معاً؟",
            options: ["٢ ساعة", "٣ ساعات", "٤ ساعات", "٨ ساعات"],
            correctIndex: 1,
            explanation: "الزمن معاً = (٤ × ١٢) ÷ (٤ + ١٢) = ٤٨ ÷ ١٦ = ٣ ساعات.",
            strategyTip: "استخدم (حاصل الضرب ÷ المجموع) عندما يعمل شخصان أو حنفيتان معاً."
        ),
        TrainingQuestion(
            id: "qq_11",
            track: .qudurat,
            section: .quant,
            topic: "المقارنات الكمية",
            difficulty: .advanced,
            comparisonA: "(-٢)⁵",
            comparisonB: "(-٢)⁴",
            prompt: "قارن بين القيمتين التاليتين:",
            options: [
                "القيمة الأولى أكبر من الثانية",
                "القيمة الثانية أكبر من الأولى",
                "القيمتان متساويتان",
                "المعطيات غير كافية"
            ],
            correctIndex: 1,
            explanation: "(-٢)⁵ = -٣٢ (الأس الفردي يحافظ على السالب)، بينما (-٢)⁴ = +١٦ (الأس الزوجي يلغي السالب). إذن القيمة الثانية أكبر.",
            strategyTip: "أي عدد سالب مرفوع لأس زوجي يصبح موجباً، والموجب دائماً أكبر من السالب."
        ),
        TrainingQuestion(
            id: "qq_12",
            track: .qudurat,
            section: .quant,
            topic: "الأنماط والأعداد",
            difficulty: .foundation,
            prompt: "أكمل المتتابعة التالية: ٣، ٧، ١٥، ٣١، ٦٣، ...",
            options: ["٩٥", "١٢٥", "١٢٧", "١٣١"],
            correctIndex: 2,
            explanation: "كل حد = (الحد السابق × ٢) + ١، أو الفرق يتضاعف (+٤، +٨، +١٦، +٣٢، +٦٤). إذن ٦٣ + ٦٤ = ١٢٧.",
            strategyTip: "جرب طرح كل حدين متتاليين أولاً لتكتشف نمط الزيادة فوراً."
        ),
        TrainingQuestion(
            id: "qq_13",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .advanced,
            prompt: "دائرة مساحتها ٦٤ ط سم²، أوجد محيطها:",
            options: ["٨ ط سم", "١٦ ط سم", "٣٢ ط سم", "٦٤ ط سم"],
            correctIndex: 1,
            explanation: "المساحة = ط نق² = ٦٤ ط ← نق² = ٦٤ ← نق = ٨ سم. المحيط = ٢ ط نق = ٢ × ط × ٨ = ١٦ ط سم.",
            strategyTip: "من المساحة أوجد جذر معامل (ط) لتحصل على نصف القطر، ثم اضربه في ٢ لتحصل على المحيط."
        ),
        TrainingQuestion(
            id: "qq_14",
            track: .qudurat,
            section: .quant,
            topic: "الإحصاء والاحتمالات",
            difficulty: .standard,
            prompt: "صندوق يحتوي على ٤ كرات حمراء و٦ كرات زرقاء و١٠ كرات خضراء. ما احتمال سحب كرة زرقاء عشوائياً؟",
            options: ["١/٥", "٣/١٠", "١/٢", "٢/٥"],
            correctIndex: 1,
            explanation: "إجمالي الكرات = ٤ + ٦ + ١٠ = ٢٠ كرة. احتمال الزرقاء = ٦ ÷ ٢٠ = ٣ ÷ ١٠.",
            strategyTip: "اجمع الكل أولاً في المقام، وضع المطلوب في البسط ثم بسّط الكسر."
        ),
        TrainingQuestion(
            id: "qq_15",
            track: .qudurat,
            section: .quant,
            topic: "النسب والتناسب",
            difficulty: .standard,
            prompt: "إذا كان عمر محمد ٣ أضعاف عمر ابنه، ومجموع عمريهما ٤٨ سنة، فما عمر الابن؟",
            options: ["١٠ سنوات", "١٢ سنة", "١٤ سنة", "١٦ سنة"],
            correctIndex: 1,
            explanation: "عدد الأجزاء = ٣ (الأب) + ١ (الابن) = ٤ أجزاء. قيمة الجزء الواحد = ٤٨ ÷ ٤ = ١٢ سنة وهو عمر الابن.",
            strategyTip: "حلها بطريقة الأجزاء: ١ جزء + ٣ أجزاء = ٤ أجزاء، اقسم المجموع على ٤ مباشرة."
        )
    ]

    // MARK: - 2. القدرات - القسم اللفظي
    static let quduratVerbalQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "qv_01",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .foundation,
            prompt: "نجار : منشار",
            options: ["طبيب : مستشفى", "جزار : سكين", "معلم : طالب", "مزارع : محصول"],
            correctIndex: 1,
            explanation: "العلاقة هي (صاحب المهنة : الأداة التي يستخدمها في عمله)، والنجار يستخدم المنشار كما يستخدم الجزار السكين.",
            strategyTip: "انتبه للتمييز بين (المهنة : الأداة) و(المهنة : المكان) مثل طبيب : مستشفى."
        ),
        TrainingQuestion(
            id: "qv_02",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .standard,
            prompt: "نحلة : عسل",
            options: ["بقرة : حليب", "شجرة : غابة", "غيمة : سماء", "كتاب : مكتبة"],
            correctIndex: 0,
            explanation: "العلاقة (منتِج : مُنتَج طبيعي يؤكل/يُشرب)، فالنحلة تنتج العسل والبقرة تنتج الحليب.",
            strategyTip: "صغ جملة رابطة واضحة: (النحلة تُنتج العسل) وطبقها بنفس الترتيب."
        ),
        TrainingQuestion(
            id: "qv_03",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .advanced,
            prompt: "غمد : سيف",
            options: ["عرين : أسد", "إصبع : خاتم", "صفحة : كتاب", "ماء : كوب"],
            correctIndex: 0,
            explanation: "العلاقة (مكان حفظ واحتواء خاص بالشيء): الغمد بيت السيف كما أن العرين بيت الأسد.",
            strategyTip: "لاحظ الترتيب: (المكان/الحاوية أولاً ثم المحفوظ ثانياً)، لذا (ماء : كوب) معكوسة الترتيب."
        ),
        TrainingQuestion(
            id: "qv_04",
            track: .qudurat,
            section: .verbal,
            topic: "إكمال الجمل",
            difficulty: .foundation,
            prompt: "من لم يتعلم في صغره لم ........ في كبره.",
            options: ["يسعد", "يتقدم", "يأمل", "يكتمل"],
            correctIndex: 1,
            explanation: "الحكمة التربوية الصحيحة والمألوفة في سياق طلب العلم هي: من لم يتعلم في صغره لم يتقدم في كبره.",
            strategyTip: "جرّب الخيارات داخل الجملة واقرأها كاملة بسلاسة لتكتشف الأنسب لغوياً ومنطقياً."
        ),
        TrainingQuestion(
            id: "qv_05",
            track: .qudurat,
            section: .verbal,
            topic: "إكمال الجمل",
            difficulty: .standard,
            prompt: "القراءة هي ........ العقل التي تمنحه القوة على ........ المشكلات واتخاذ القرارات السليمة.",
            options: ["غذاء - حل", "بوابة - تعقيد", "نافذة - تجاهل", "مرآة - صنع"],
            correctIndex: 0,
            explanation: "التكامل السياقي الإيجابي يتطلب (غذاء العقل) و(حل المشكلات)، بينما باقي الخيارات تحتوي على معانٍ سلبية.",
            strategyTip: "تحقق من الكلمة الثانية أولاً؛ فهي تحذف ٣ خيارات غير منطقية بسرعة."
        ),
        TrainingQuestion(
            id: "qv_06",
            track: .qudurat,
            section: .verbal,
            topic: "الخطأ السياقي",
            difficulty: .standard,
            prompt: "حدد الكلمة التي لا يتفق معناها مع السياق العام للجملة:\n«المتفائل يرى فرصة في كل صعوبة، بينما المتشائم يرى صعوبة في كل فشل».",
            options: ["المتفائل", "صعوبة", "المتشائم", "فشل"],
            correctIndex: 3,
            explanation: "الصحيح في المقابلة البلاغية: «بينما المتشائم يرى صعوبة في كل فرصة»، فكلمة (فشل) خاطئة سياقياً.",
            strategyTip: "في جمل المقارنة والتضاد (المتفائل vs المتشائم) قارن المفردات المتقابلة حرفياً."
        ),
        TrainingQuestion(
            id: "qv_07",
            track: .qudurat,
            section: .verbal,
            topic: "الخطأ السياقي",
            difficulty: .advanced,
            prompt: "حدد الكلمة الخطأ سياقياً:\n«إخوان السوء كالنار يحرق بعضهم بعضاً، فاحرص على مصاحبتهم لتسلم من أذاهم».",
            options: ["السوء", "يحرق", "مصاحبتهم", "أذاهم"],
            correctIndex: 2,
            explanation: "إذا كانوا كالنار فالنصيحة المنطقية هي (مجانبتهم / الابتعاد عنهم) وليس (مصاحبتهم) لتسلم من أذاهم.",
            strategyTip: "ابحث عن أداة التعليل (لـِ)؛ ما قبلها يجب أن يؤدي منطقياً لما بعدها."
        ),
        TrainingQuestion(
            id: "qv_08",
            track: .qudurat,
            section: .verbal,
            topic: "استيعاب المقروء",
            difficulty: .standard,
            passage: "شهدت المملكة العربية السعودية تحولاً رقمياً متسارعاً ضمن رؤية ٢٠٣٠، حيث ارتفع ترتيبها في مؤشرات الحكومة الإلكترونية عالمياً بفضل توحيد المنصات الحكومية وتسهيل الوصول إلى الخدمات عبر الهواتف الذكية، مما وفر الوقت والجهد ورفع كفاءة الأداء المؤسسي.",
            prompt: "يفهم من النص أن العامل الرئيسي في ارتفاع ترتيب المملكة عالمياً في الحكومة الإلكترونية هو:",
            options: [
                "توحيد المنصات وتسهيل الوصول للخدمات رقمياً",
                "زيادة عدد الموظفين في المكاتب التقليدية",
                "تأجيل تنفيذ المشاريع التقنية",
                "تقليص الاعتماد على الهواتف الذكية"
            ],
            correctIndex: 0,
            explanation: "النص يذكر صراحة: «بفضل توحيد المنصات الحكومية وتسهيل الوصول إلى الخدمات عبر الهواتف الذكية».",
            strategyTip: "إجابة استيعاب المقروء تكون مرتبطة حرفياً أو دلالياً بما ورد في النص فقط، لا بمعلوماتك الخارجية."
        ),
        TrainingQuestion(
            id: "qv_09",
            track: .qudurat,
            section: .verbal,
            topic: "استيعاب المقروء",
            difficulty: .standard,
            passage: "شهدت المملكة العربية السعودية تحولاً رقمياً متسارعاً ضمن رؤية ٢٠٣٠، حيث ارتفع ترتيبها في مؤشرات الحكومة الإلكترونية عالمياً بفضل توحيد المنصات الحكومية وتسهيل الوصول إلى الخدمات عبر الهواتف الذكية، مما وفر الوقت والجهد ورفع كفاءة الأداء المؤسسي.",
            prompt: "النتيجة المباشرة التي أشار إليها النص في نهايته هي:",
            options: [
                "ارتفاع تكلفة المعاملات الورقية",
                "توفير الوقت والجهد ورفع كفاءة الأداء",
                "توقف استخدام المنصات الإلكترونية",
                "انخفاض سرعة الإنترنت"
            ],
            correctIndex: 1,
            explanation: "عبارة «مما وفر الوقت والجهد ورفع كفاءة الأداء المؤسسي» تدل بوضوح على النتيجة.",
            strategyTip: "انتبه لكلمات السبب والنتيجة في النص مثل (مما أدى، ونتيجةً لذلك، وبفضل)."
        ),
        TrainingQuestion(
            id: "qv_10",
            track: .qudurat,
            section: .verbal,
            topic: "المفردة الشاذة",
            difficulty: .foundation,
            prompt: "اختر الكلمة المختلفة (الشاذة) من بين الكلمات التالية:",
            options: ["أسد", "نمر", "فهد", "صقر"],
            correctIndex: 3,
            explanation: "الأسد والنمر والفهد من الثدييات المفترسة (السنوريات)، أما الصقر فمن الطيور الجارحة.",
            strategyTip: "ابحث عن الصفة المشتركة بين ٣ كلمات واستبعد الكلمة التي تخرج عن تصنيفها."
        ),
        TrainingQuestion(
            id: "qv_11",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .standard,
            prompt: "أصفر : فاقع",
            options: ["أبيض : ناصع", "ليل : نهار", "قلم : حبر", "جبل : قمة"],
            correctIndex: 0,
            explanation: "العلاقة (اللون : صفته المؤكدة في اللغة العربية): أصفر فاقع كما يقال أبيض ناصع وأسود حالك.",
            strategyTip: "أشهر صفات الألوان في قياس: أصفر فاقع، أبيض ناصع، أسود حالك، أحمر قانٍ، أخضر يانع."
        ),
        TrainingQuestion(
            id: "qv_12",
            track: .qudurat,
            section: .verbal,
            topic: "إكمال الجمل",
            difficulty: .advanced,
            prompt: "لا تجعل ........ الماضي تحرمك من ........ الحاضر، فكل تجربة درسٌ يقودك نحو النضج.",
            options: ["إخفاقات - متعة", "انتصارات - خوف", "أفراح - ألم", "نجاحات - خسارة"],
            correctIndex: 0,
            explanation: "السياق يواسي الإنسان بألا تجعل إخفاقات الماضي تحرمه من الاستمتاع بالحاضر والاستفادة من التجارب.",
            strategyTip: "النصف الثاني من الجملة (فكل تجربة درس) يشير إلى أن المقصود في البداية تجارب غير موفقة (إخفاقات)."
        ),
        TrainingQuestion(
            id: "qv_13",
            track: .qudurat,
            section: .verbal,
            topic: "الخطأ السياقي",
            difficulty: .standard,
            prompt: "حدد الكلمة الخطأ سياقياً:\n«تُعدّ الكلمة الطيبة مفتاحاً للقلوب، فهي تزرع المحبة وتزيد من الكراهية بين الناس».",
            options: ["الطيبة", "مفتاحاً", "المحبة", "الكراهية"],
            correctIndex: 3,
            explanation: "الكلمة الطيبة تقلل من الكراهية أو تزيلها، ولا تزيدها؛ لذا كلمة (الكراهية) مع فعل (تزيد) غير منسجمة سياقياً.",
            strategyTip: "اقرأ الفعل مع المفعول به بعناية: (تزيد من الكراهية) تناقض (تزرع المحبة)."
        ),
        TrainingQuestion(
            id: "qv_14",
            track: .qudurat,
            section: .verbal,
            topic: "المفردة الشاذة",
            difficulty: .standard,
            prompt: "اختر الكلمة الشاذة:",
            options: ["الرياض", "جدة", "الدمام", "القاهرة"],
            correctIndex: 3,
            explanation: "الرياض وجدة والدمام مدن سعودية، بينما القاهرة عاصمة جمهورية مصر العربية.",
            strategyTip: "صنف الكلمات جغرافياً أو وظيفياً بسرعة."
        )
    ]

    // MARK: - 3. التحصيلي - الرياضيات
    static let tahsiliMathQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "tm_01",
            track: .tahsili,
            section: .math,
            topic: "التفاضل والتكامل",
            difficulty: .foundation,
            prompt: "إذا كانت د(س) = ٣س⁴ - ٥س + ٧، فما قيمة المشتقة الأولى د'(س)؟",
            options: ["١٢س³ - ٥", "١٢س⁴ - ٥", "٣س³ - ٥", "١٢س³ + ٧"],
            correctIndex: 0,
            explanation: "نضرب الأس في المعامل ونطرح ١ من الأس: ٣×٤ س³ = ١٢س³، ومشتقة -٥س هي -٥، ومشتقة الثابت ٧ هي صفر.",
            strategyTip: "مشتقة الثابت دائماً صفر، ومشتقة أ·س هي أ فقط."
        ),
        TrainingQuestion(
            id: "tm_02",
            track: .tahsili,
            section: .math,
            topic: "التفاضل والتكامل",
            difficulty: .standard,
            prompt: "ما قيمة التكامل المحدود ∫₀² (٣س²) دس؟",
            options: ["٦", "٨", "١٢", "٤"],
            correctIndex: 1,
            explanation: "تكامل ٣س² هو س³. بالتعويض من ٠ إلى ٢: (٢)³ - (٠)³ = ٨ - ٠ = ٨.",
            strategyTip: "أوجد الدالة الأصلية أولاً ثم عوّض بالحد العلوي ناقص الحد السفلي."
        ),
        TrainingQuestion(
            id: "tm_03",
            track: .tahsili,
            section: .math,
            topic: "النهايات",
            difficulty: .standard,
            prompt: "ما قيمة النهاية: lim(س ← ٣) (س² - ٩) ÷ (س - ٣)؟",
            options: ["٠", "٣", "٦", "غير موجودة"],
            correctIndex: 2,
            explanation: "بتحليل البسط فرق بين مربعين: (س-٣)(س+٣) ÷ (س-٣) = س + ٣. عند س = ٣ تصبح ٣ + ٣ = ٦.",
            strategyTip: "أو استخدم قاعدة لوبيتال مباشرة: مشتقة البسط ٢س ÷ مشتقة المقام ١ = ٢(٣) = ٦."
        ),
        TrainingQuestion(
            id: "tm_04",
            track: .tahsili,
            section: .math,
            topic: "المصفوفات والمتجهات",
            difficulty: .standard,
            prompt: "ما قيمة محددة المصفوفة [ ٤  ٢ ; ٣  ٥ ] (الصف الأول ٤ و٢، الصف الثاني ٣ و٥)؟",
            options: ["١٤", "٢٦", "١٠", "١٨"],
            correctIndex: 0,
            explanation: "المحددة = (حاصل ضرب القطر الرئيسي) - (حاصل ضرب القطر الآخر) = (٤ × ٥) - (٢ × ٣) = ٢٠ - ٦ = ١٤.",
            strategyTip: "تذكّر القطر الرئيسي (أعلى اليمين/اليسار حسب الترتيب) ناقص القطر الفرعي."
        ),
        TrainingQuestion(
            id: "tm_05",
            track: .tahsili,
            section: .math,
            topic: "المثلثات",
            difficulty: .foundation,
            prompt: "إذا كانت الزاوية θ تقع في الربع الأول وكان sin θ = ٣/٥، فما قيمة cos θ؟",
            options: ["٤/٥", "٣/٤", "٥/٤", "٢/٥"],
            correctIndex: 0,
            explanation: "من متطابقة فيثاغورس sin²θ + cos²θ = 1، أو مثلث (٣، ٤، ٥): المجاور ٤ والوتر ٥ ← cos θ = ٤/٥.",
            strategyTip: "مثلث (٣، ٤، ٥) يحل مسائل النسب المثلثية في ثانية واحدة."
        ),
        TrainingQuestion(
            id: "tm_06",
            track: .tahsili,
            section: .math,
            topic: "اللوغاريتمات والأسس",
            difficulty: .standard,
            prompt: "ما قيمة log₂(٣٢)؟",
            options: ["٤", "٥", "٦", "١٦"],
            correctIndex: 1,
            explanation: "بما أن ٢⁵ = ٣٢، فإن log₂(٣٢) = ٥.",
            strategyTip: "اسأل نفسك: ما الأس الذي نرفع له الأساس ٢ لنحصل على ٣٢؟ الجواب ٥."
        ),
        TrainingQuestion(
            id: "tm_07",
            track: .tahsili,
            section: .math,
            topic: "القطوع المخروطية",
            difficulty: .advanced,
            prompt: "ما مركز الدائرة التي معادلتها: (x - 4)² + (y + 7)² = 36؟",
            options: ["(4, 7)", "(-4, 7)", "(4, -7)", "(-4, -7)"],
            correctIndex: 2,
            explanation: "الصورة القياسية (x - h)² + (y - k)² = r²، إذن h = 4 و k = -7، فالمركز هو (4, -7) ونصف القطر 6.",
            strategyTip: "اعكس الإشارات داخل الأقواس مباشرة للحصول على إحداثيات المركز."
        ),
        TrainingQuestion(
            id: "tm_08",
            track: .tahsili,
            section: .math,
            topic: "المتتابعات",
            difficulty: .standard,
            prompt: "متتابعة حسابية حدها الأول ٢ وأساسها ٣. ما قيمة الحد العاشر؟",
            options: ["٢٩", "٣٠", "٣٢", "٢٧"],
            correctIndex: 0,
            explanation: "حₙ = أ + (ن - ١)د = ٢ + (١٠ - ١) × ٣ = ٢ + ٢٧ = ٢٩.",
            strategyTip: "انتبه لـ (ن - ١) وليس ن، فالحد العاشر يحتاج ٩ قفزات فقط."
        ),
        TrainingQuestion(
            id: "tm_09",
            track: .tahsili,
            section: .math,
            topic: "المصفوفات والمتجهات",
            difficulty: .advanced,
            prompt: "متى يكون المتجهان u = (2, k) و v = (6, -3) متعامدين؟",
            options: ["k = 4", "k = -4", "k = 2", "k = 1"],
            correctIndex: 0,
            explanation: "يتعامد المتجهان إذا كان الضرب الداخلي = ٠ ← (٢)(٦) + (ك)(-٣) = ٠ ← ١٢ - ٣ك = ٠ ← ك = ٤.",
            strategyTip: "تعامد المتجهات ⇔ الضرب القياسي (الداخلي) = صفر."
        ),
        TrainingQuestion(
            id: "tm_10",
            track: .tahsili,
            section: .math,
            topic: "الدوال",
            difficulty: .foundation,
            prompt: "ما مجال الدالة د(س) = √(س - ٤) في مجموعة الأعداد الحقيقية؟",
            options: ["س ≥ ٤", "س > ٤", "س ≤ ٤", "جميع الأعداد الحقيقية"],
            correctIndex: 0,
            explanation: "ما تحت الجذر التربيعي في البسط يجب أن يكون ≥ ٠ ← س - ٤ ≥ ٠ ← س ≥ ٤.",
            strategyTip: "إذا كان الجذر في البسط نأخذ (≥ ٠)، وإذا كان في المقام نأخذ (> ٠) فقط."
        )
    ]

    // MARK: - 4. التحصيلي - الفيزياء
    static let tahsiliPhysicsQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "tp_01",
            track: .tahsili,
            section: .physics,
            topic: "الكهرباء",
            difficulty: .foundation,
            prompt: "مقاومتان قيمتهما ٦ أوم و٣ أوم موصلتان على التوازي. ما المقاومة المكافئة لهما؟",
            options: ["٩ أوم", "٢ أوم", "٤.٥ أوم", "١٨ أوم"],
            correctIndex: 1,
            explanation: "في التوازي: ١/R = ١/٦ + ١/٣ = ٣/٦ = ١/٢ ← R = ٢ أوم.",
            strategyTip: "لمقاومتين على التوازي استخدم (الضرب ÷ المجموع): (٦×٣)÷(٦+٣) = ١٨÷٩ = ٢ أوم."
        ),
        TrainingQuestion(
            id: "tp_02",
            track: .tahsili,
            section: .physics,
            topic: "الميكانيكا",
            difficulty: .foundation,
            prompt: "جسم كتلته ٤ كجم يتحرك بتسارع ٣ م/ث². ما مقدار القوة المحصلة المؤثرة عليه؟",
            options: ["٠.٧٥ نيوتن", "٧ نيوتن", "١٢ نيوتن", "١.٣٣ نيوتن"],
            correctIndex: 2,
            explanation: "من قانون نيوتن الثاني: F = m × a = ٤ × ٣ = ١٢ نيوتن.",
            strategyTip: "وحدة النيوتن تكافئ كجم·م/ث²، اضرب الكتلة في التسارع مباشرة."
        ),
        TrainingQuestion(
            id: "tp_03",
            track: .tahsili,
            section: .physics,
            topic: "الطاقة والشغل",
            difficulty: .standard,
            prompt: "إذا تضاعفت سرعة جسم متحرك مرتين مع بقاء كتلته ثابتة، فماذا يحدث لطاقته الحركية؟",
            options: ["تتضاعف مرتين", "تزداد ٤ مرات", "تقل للنصف", "تبقى ثابتة"],
            correctIndex: 1,
            explanation: "الطاقة الحركية KE = ½ m v² تتناسب طردياً مع مربع السرعة؛ لذا (٢)² = ٤ أضعاف.",
            strategyTip: "أي متغير تربيعي في القانون يضاعف النتيجة بمقدار مربعه."
        ),
        TrainingQuestion(
            id: "tp_04",
            track: .tahsili,
            section: .physics,
            topic: "البصريات والضوء",
            difficulty: .standard,
            prompt: "مرآة مقعرة بعدها البؤري ١٠ سم، وُضع جسم على بُعد ٢٠ سم منها. أين تتكون الصورة؟",
            options: ["على بُعد ١٠ سم", "على بُعد ٢٠ سم (عند مركز التكور)", "خلف المرآة", "في اللانهاية"],
            correctIndex: 1,
            explanation: "بما أن البعد البؤري f = ١٠ سم فإن مركز التكور C = 2f = ٢٠ سم. الجسم عند C تتكون صورته عند C حقيقية مقلوبة مساوية.",
            strategyTip: "عند وضع الجسم عند مركز التكور (2f) تتكون الصورة في نفس الموضع (2f) ومساوية لطول الجسم."
        ),
        TrainingQuestion(
            id: "tp_05",
            track: .tahsili,
            section: .physics,
            topic: "الفيزياء الحديثة",
            difficulty: .advanced,
            prompt: "تنبعث إلكترونات من سطح فلز عند سقوط ضوء تردده أكبر من أو يساوي تردد العتبة، وتُعرف هذه الظاهرة بـ:",
            options: ["تأثير دوبلر", "التأثير الكهروضوئي", "الحيود الضوئي", "الرنين المغناطيسي"],
            correctIndex: 1,
            explanation: "التأثير الكهروضوئي هو انبعاث الإلكترونات من سطح فلز عند سقوط إشعاع كهرومغناطيسي بتردد كافٍ (≥ تردد العتبة).",
            strategyTip: "تردد العتبة وارتباطه بطاقة الفوتون E = hf مفتاح أسئلة الظاهرة الكهروضوئية."
        ),
        TrainingQuestion(
            id: "tp_06",
            track: .tahsili,
            section: .physics,
            topic: "الموجات",
            difficulty: .standard,
            prompt: "موجة ترددها ٥٠ هرتز وطولها الموجي ٤ أمتار. ما سرعتها؟",
            options: ["١٢.٥ م/ث", "٥٤ م/ث", "٢٠٠ م/ث", "٠.٠٨ م/ث"],
            correctIndex: 2,
            explanation: "سرعة الموجة v = λ × f = ٤ × ٥٠ = ٢٠٠ م/ث.",
            strategyTip: "احفظ مثلث الموجة: السرعة = التردد × الطول الموجي."
        ),
        TrainingQuestion(
            id: "tp_07",
            track: .tahsili,
            section: .physics,
            topic: "الكهرباء",
            difficulty: .standard,
            prompt: "جهاز كهربائي يعمل على جهد ٢٢٠ فولت ويمر به تيار ٢ أمبير. ما قدرته الكهربائية؟",
            options: ["١١٠ واط", "٢٢٢ واط", "٤٤٠ واط", "٨٨٠ واط"],
            correctIndex: 2,
            explanation: "القدرة P = I × V = ٢ × ٢٢٠ = ٤٤٠ واط.",
            strategyTip: "القدرة (واط) = التيار (أمبير) × الجهد (فولت)."
        ),
        TrainingQuestion(
            id: "tp_08",
            track: .tahsili,
            section: .physics,
            topic: "الحركة الدائرية والجاذبية",
            difficulty: .advanced,
            prompt: "كم يبلغ تسارع الجاذبية إذا ازداد نصف قطر المدار حول كوكب إلى الضعف (مع ثبات كتلة الكوكب)؟",
            options: ["يزداد للضعف", "يقل للنصف", "يقل للربع", "يزداد ٤ مرات"],
            correctIndex: 2,
            explanation: "تتناسب شدة مجال الجاذبية عكسياً مع مربع المسافة g ∝ 1/r²، فعند مضاعفة r يصبح ١/٢² = ١/٤ (الربع).",
            strategyTip: "قانون التربيع العكسي ينطبق على الجاذبية، والقوة الكهربائية (كولوم)، وشدة الإضاءة."
        ),
        TrainingQuestion(
            id: "tp_09",
            track: .tahsili,
            section: .physics,
            topic: "الميكانيكا",
            difficulty: .standard,
            prompt: "يتناسب زخم الجسم (الكمية الحركية) طردياً مع:",
            options: ["الكتلة والتسارع", "الكتلة والسرعة", "القوة والزمن فقط", "مربع السرعة"],
            correctIndex: 1,
            explanation: "الزخم p = m × v، ويتناسب طردياً مع كل من الكتلة والسرعة.",
            strategyTip: "الزخم (p = mv) وحدته كجم·م/ث، بينما الدفع (FΔt) يساوي التغير في الزخم."
        ),
        TrainingQuestion(
            id: "tp_10",
            track: .tahsili,
            section: .physics,
            topic: "الفيزياء النووية",
            difficulty: .standard,
            prompt: "عند انبعاث جسيم ألفا (α) من نواة ذرية، فإن:",
            options: [
                "ينقص العدد الذري بمقدار ٢ والكتلي بمقدار ٤",
                "يزداد العدد الذري بمقدار ١ ويبقى الكتلي ثابتاً",
                "لا يتغير العدد الذري ولا الكتلي",
                "ينقص العدد الذري بمقدار ٤ والكتلي بمقدار ٢"
            ],
            correctIndex: 0,
            explanation: "جسيم ألفا هو نواة هيليوم ⁴₂He، لذلك ينقص العدد الكتلي ٤ والعدد الذري ٢.",
            strategyTip: "ألفا: (-٢ ذري، -٤ كتلي) | بيتا السالب: (+١ ذري، ٠ كتلي) | جاما: (لا تغيير)."
        )
    ]

    // MARK: - 5. التحصيلي - الكيمياء
    static let tahsiliChemistryQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "tc_01",
            track: .tahsili,
            section: .chemistry,
            topic: "الأحماض والقواعد",
            difficulty: .foundation,
            prompt: "إذا كان الرقم الهيدروجيني لمحلول pH = 3، فما قيمة pOH له عند ٢٥°م؟",
            options: ["3", "7", "11", "14"],
            correctIndex: 2,
            explanation: "بما أن pH + pOH = 14 عند ٢٥°م، فإن pOH = 14 - 3 = 11.",
            strategyTip: "مجموع pH و pOH دائماً ١٤، وأقل من ٧ حمض وأكبر من ٧ قاعدة."
        ),
        TrainingQuestion(
            id: "tc_02",
            track: .tahsili,
            section: .chemistry,
            topic: "الحسابات الكيميائية",
            difficulty: .foundation,
            prompt: "كم عدد مولات الماء H₂O في عينة كتلتها ٣٦ جم؟ (علماً بأن الكتل الذرية: H=1, O=16)",
            options: ["١ مول", "٢ مول", "٣ مول", "٠.٥ مول"],
            correctIndex: 1,
            explanation: "الكتلة المولية للماء = ٢(١) + ١٦ = ١٨ جم/مول. عدد المولات = ٣٦ ÷ ١٨ = ٢ مول.",
            strategyTip: "احفظ الكتلة المولية للماء = ١٨، وثاني أكسيد الكربون CO₂ = ٤٤ لتسريع الحسابات."
        ),
        TrainingQuestion(
            id: "tc_03",
            track: .tahsili,
            section: .chemistry,
            topic: "الكيمياء العضوية",
            difficulty: .standard,
            prompt: "ما الصيغة العامة للألكانات (الهيدروكربونات المشبعة)؟",
            options: ["CₙH₂ₙ₊₂", "CₙH₂ₙ", "CₙH₂ₙ₋₂", "CₙHₙ"],
            correctIndex: 0,
            explanation: "الألكانات روابطها أحادية وصيغتها CₙH₂ₙ₊₂ (مثل الميثان CH₄ والإيثان C₂H₆).",
            strategyTip: "ألكان (+٢)، ألكين (٢ن فقط)، ألكاين (-٢)."
        ),
        TrainingQuestion(
            id: "tc_04",
            track: .tahsili,
            section: .chemistry,
            topic: "الأكسدة والاختزال",
            difficulty: .standard,
            prompt: "عملية الأكسدة في التفاعلات الكيميائية تعني:",
            options: ["اكتساب إلكترونات", "فقدان إلكترونات", "نقصان عدد التأكسد", "تكوّن راسب دائماً"],
            correctIndex: 1,
            explanation: "الأكسدة هي فقدان الذرة أو الأيون للإلكترونات مما يؤدي إلى زيادة عدد التأكسد.",
            strategyTip: "تذكر: (أكسدة = فقدان وزيادة في عدد التأكسد) بينما (اختزال = اكتساب ونقصان)."
        ),
        TrainingQuestion(
            id: "tc_05",
            track: .tahsili,
            section: .chemistry,
            topic: "الروابط والتركيب الذري",
            difficulty: .standard,
            prompt: "أي الجزيئات التالية يكون شكلها الهندسي خطياً وزاويته ١٨٠°؟",
            options: ["H₂O", "NH₃", "CO₂", "CH₄"],
            correctIndex: 2,
            explanation: "ثاني أكسيد الكربون CO₂ لا يحتوي أزواجاً حرة على الذرة المركزية، وله رابطتان ثنائيتان متقابلتان بزاوية ١٨٠° (خطي).",
            strategyTip: "CH₄ رباعي الأوجه (١٠٩.٥°)، NH₃ هرمي ثلاثي (١٠٧°)، H₂O منحني (١٠٤.٥°)، CO₂ خطي (١٨٠°)."
        ),
        TrainingQuestion(
            id: "tc_06",
            track: .tahsili,
            section: .chemistry,
            topic: "الاتزان الكيميائي",
            difficulty: .advanced,
            prompt: "حسب مبدأ لوتشاتلييه، عند زيادة التركيز في المتفاعلات لتفاعل متزن فإن الاتزان ينزاح نحو:",
            options: ["المتفاعلات", "النواتج", "لا يتأثر", "يتوقف التفاعل"],
            correctIndex: 1,
            explanation: "زيادة تركيز المتفاعلات تدفع التفاعل نحو اليمين (النواتج) لتخفيف الزيادة والوصول لاتزان جديد.",
            strategyTip: "النظام يعاكس التغيير؛ إذا زدت جهة يهرب للجهة المقابلة."
        ),
        TrainingQuestion(
            id: "tc_07",
            track: .tahsili,
            section: .chemistry,
            topic: "الكيمياء العضوية",
            difficulty: .standard,
            prompt: "تُعرف المجموعة الوظيفية (-OH) المرتبطة بسلسلة هيدروكربونية أليفاتية بمجموعة:",
            options: ["الكيتونات", "الأحماض الكربوكسيلية", "الكحولات (الهيدروكسيل)", "الإسترات"],
            correctIndex: 2,
            explanation: "المجموعة (-OH) هي الهيدروكسيل وتميز الكحولات (مثل الإيثانول C₂H₅OH).",
            strategyTip: "-OH كحول | -CHO ألدهيد | -COOH حمض كربوكسيلي | -O- إيثر."
        ),
        TrainingQuestion(
            id: "tc_08",
            track: .tahsili,
            section: .chemistry,
            topic: "الجدول الدوري",
            difficulty: .foundation,
            prompt: "أي المجموعات التالية في الجدول الدوري تُسمى (الغازات النبيلة) وتمتاز بخمولها الكيميائي؟",
            options: ["المجموعة ١", "المجموعة ٢", "المجموعة ١٧", "المجموعة ١٨"],
            correctIndex: 3,
            explanation: "المجموعة ١٨ (الهيليوم، النيون، الأرجون...) مستوياتها الخارجية مكتملة بالإلكترونات لذا فهي مستقرة وخاملة.",
            strategyTip: "١: القلوية | ٢: القلوية الأرضية | ١٧: الهالوجينات | ١٨: الغازات النبيلة."
        ),
        TrainingQuestion(
            id: "tc_09",
            track: .tahsili,
            section: .chemistry,
            topic: "الغازات",
            difficulty: .standard,
            prompt: "القانون الذي ينص على أن حجم الغاز يتناسب عكسياً مع الضغط عند ثبوت درجة الحرارة هو قانون:",
            options: ["شارل", "بويل", "جاي-لوساك", "أفوجادرو"],
            correctIndex: 1,
            explanation: "قانون بويل: P₁V₁ = P₂V₂ (علاقة عكسية بين الضغط والحجم عند ثبوت T).",
            strategyTip: "بويل (ضغط وحجم عكسي) | شارل (حجم وحرارة طردي) | جاي لوساك (ضغط وحرارة طردي)."
        ),
        TrainingQuestion(
            id: "tc_10",
            track: .tahsili,
            section: .chemistry,
            topic: "الأحماض والقواعد",
            difficulty: .advanced,
            prompt: "المادة التي تستقبل زوجاً من الإلكترونات تُعرّف بأنها:",
            options: ["حمض لويس", "قاعدة لويس", "حمض أرهينيوس", "قاعدة برونشتد"],
            correctIndex: 0,
            explanation: "حسب تعريف لويس: الحمض مادة مستقبِلة لزوج إلكترونات، والقاعدة مادة مانحة لزوج إلكترونات.",
            strategyTip: "برونشتد يتحدث عن البروتون H⁺، بينما لويس يتحدث عن أزواج الإلكترونات."
        )
    ]

    // MARK: - 6. التحصيلي - الأحياء
    static let tahsiliBiologyQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "tb_01",
            track: .tahsili,
            section: .biology,
            topic: "الخلية وعضياتها",
            difficulty: .foundation,
            prompt: "ما العضية المسؤولة عن إنتاج الطاقة (ATP) داخل الخلية حقيقية النواة؟",
            options: ["الشبكة الإندوبلازمية", "الميتوكندريا", "جهاز جولجي", "الرايبوسومات"],
            correctIndex: 1,
            explanation: "الميتوكندريا هي مصنع الطاقة في الخلية حيث يحدث التنفس الخلوي لإنتاج جزيئات ATP.",
            strategyTip: "الميتوكندريا = الطاقة | الرايبوسومات = البروتين | جهاز جولجي = التغليف والتصنيف."
        ),
        TrainingQuestion(
            id: "tb_02",
            track: .tahsili,
            section: .biology,
            topic: "الوراثة وDNA",
            difficulty: .standard,
            prompt: "إذا كانت نسبة القاعدة النيتروجينية الأدينين (A) في عينة DNA تساوي ٣٠٪، فما نسبة الجوانين (G)؟",
            options: ["٣٠٪", "٢٠٪", "٤٠٪", "١٥٪"],
            correctIndex: 1,
            explanation: "A = T = ٣٠٪، إذن مجموعهما ٦٠٪. المتبقي ٤٠٪ ينقسم بالتساوي بين G و C ← G = ٢٠٪.",
            strategyTip: "مجموع A + G يساوي دائماً ٥٠٪ في جزيء DNA المزدوج، لذا ٥٠٪ - ٣٠٪ = ٢٠٪ مباشرة!"
        ),
        TrainingQuestion(
            id: "tb_03",
            track: .tahsili,
            section: .biology,
            topic: "أجهزة جسم الإنسان",
            difficulty: .foundation,
            prompt: "أي فصائل الدم التالية تُعدّ (معطياً عاماً) لخلايا الدم الحمراء لعدم وجود مولدات ضد A أو B على سطحها؟",
            options: ["فصيلة AB", "فصيلة A", "فصيلة B", "فصيلة O"],
            correctIndex: 3,
            explanation: "فصيلة O لا تحمل مولدات ضد A أو B لذلك يمكن نقل خلاياها الحمراء للجميع، بينما AB مستقبل عام.",
            strategyTip: "O معطٍ عام | AB مستقبل عام."
        ),
        TrainingQuestion(
            id: "tb_04",
            track: .tahsili,
            section: .biology,
            topic: "انقسام الخلية",
            difficulty: .standard,
            prompt: "ينتج عن الانقسام المنصف (الميوزي) للخلية الواحدة:",
            options: [
                "خليتان متطابقتان بنفس عدد الكروموسومات (2n)",
                "٤ خلايا تحتوي كل منها على نصف عدد الكروموسومات (1n)",
                "خليتان بنصف عدد الكروموسومات",
                "٤ خلايا متطابقة بعدد كروموسومات (2n)"
            ],
            correctIndex: 1,
            explanation: "الانقسام المنصف يحدث في الخلايا التناسلية لإنتاج ٤ أمشاج أحادية المجموعة الكروموسومية (1n).",
            strategyTip: "المتساوي = خليتان (2n) للنمو | المنصف = ٤ خلايا (1n) للأمشاج."
        ),
        TrainingQuestion(
            id: "tb_05",
            track: .tahsili,
            section: .biology,
            topic: "البيئة والتصنيف",
            difficulty: .foundation,
            prompt: "العلاقة التكافلية التي يستفيد فيها كلا المخلوقين الحيّين من الآخر تُسمى:",
            options: ["التطفل", "التقايض", "التعايش", "الافتراس"],
            correctIndex: 1,
            explanation: "التقايض (+ / +) يستفيد الطرفان؛ أما التعايش (+ / ٠) فيستفيد أحدهما دون ضرر الآخر.",
            strategyTip: "تقايض: استفادة متبادلة | تعايش: استفادة لطرف وحياد للآخر | تطفل: استفادة وضرر."
        ),
        TrainingQuestion(
            id: "tb_06",
            track: .tahsili,
            section: .biology,
            topic: "أجهزة جسم الإنسان",
            difficulty: .standard,
            prompt: "أين تبدأ عملية الهضم الكيميائي للكربوهيدرات (النشا) في جسم الإنسان؟",
            options: ["المعدة", "الفم", "الأمعاء الدقيقة", "المريء"],
            correctIndex: 1,
            explanation: "يحتوي اللعاب في الفم على إنزيم الأميليز الذي يحلل النشا إلى سكريات أبسط.",
            strategyTip: "الفم يهضم النشا (أميليز)، والمعدة تهضم البروتين (بيبسين)."
        ),
        TrainingQuestion(
            id: "tb_07",
            track: .tahsili,
            section: .biology,
            topic: "النبات والبناء الضوئي",
            difficulty: .standard,
            prompt: "أين تحدث التفاعلات الضوئية لعملية البناء الضوئي داخل البلاستيدة الخضراء؟",
            options: ["في السدى (اللحمة)", "في أغشية الثايلاكويد", "في الميتوكندريا", "في الفجوة العصارية"],
            correctIndex: 1,
            explanation: "التفاعلات المعتمدة على الضوء تحدث في أغشية الثايلاكويد، بينما حلقة كالفن تحدث في السدى.",
            strategyTip: "ثايلاكويد = ضوء + ماء ← أكسجين | سدى (حلقة كالفن) = CO₂ ← جلوكوز."
        ),
        TrainingQuestion(
            id: "tb_08",
            track: .tahsili,
            section: .biology,
            topic: "الوراثة وDNA",
            difficulty: .advanced,
            prompt: "القاعدة النيتروجينية الموجودة في جزيء RNA ولا توجد في جزيء DNA هي:",
            options: ["الثايمين (T)", "الأدينين (A)", "اليوراسيل (U)", "السايتوسين (C)"],
            correctIndex: 2,
            explanation: "يستبدل جزيء RNA الثايمين (T) بقاعدة اليوراسيل (U).",
            strategyTip: "RNA يتميز بـ (اليوراسيل U + سكر رايبوز + شريط مفرد)."
        ),
        TrainingQuestion(
            id: "tb_09",
            track: .tahsili,
            section: .biology,
            topic: "أجهزة جسم الإنسان",
            difficulty: .standard,
            prompt: "ما الوحدة الوظيفية الأساسية للترشيح وتنقية الدم داخل الكلية؟",
            options: ["الحويصلة الهوائية", "النيفرون (الوحدة الكلوية)", "الخملة المعوية", "الخلية العصبية"],
            correctIndex: 1,
            explanation: "تحتوي كل كلية على نحو مليون وحدة كلوية (نيفرون) تقوم بترشيح الدم وإعادة الامتصاص.",
            strategyTip: "النيفرون للكلية، والحويصلة للرئة، والعصبون للجهاز العصبي."
        ),
        TrainingQuestion(
            id: "tb_10",
            track: .tahsili,
            section: .biology,
            topic: "التصنيف",
            difficulty: .standard,
            prompt: "ما الترتيب الصحيح لمستويات التصنيف من الأوسع (الأشمل) إلى الأضيق؟",
            options: [
                "فوق مملكة ← مملكة ← شعبة ← طائفة ← رتبة ← فصيلة ← جنس ← نوع",
                "مملكة ← فوق مملكة ← طائفة ← شعبة ← فصيلة ← رتبة ← جنس ← نوع",
                "نوع ← جنس ← فصيلة ← رتبة ← طائفة ← شعبة ← مملكة",
                "شعبة ← مملكة ← رتبة ← طائفة ← جنس ← فصيلة ← نوع"
            ],
            correctIndex: 0,
            explanation: "يبدأ التصنيف الحديث بفوق المملكة وينتهي بالنوع كأكثر مستوى تحديداً.",
            strategyTip: "احفظ التسلسل من الأعلى للأدنى: فوق مملكة، مملكة، شعبة، طائفة، رتبة، فصيلة، جنس، نوع."
        )
    ]
}
