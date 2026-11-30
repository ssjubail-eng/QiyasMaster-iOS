import Foundation

extension QiyasQuestionBank {
    static let mathGeometryExtraQuestions: [TrainingQuestion] = [
        // 10 أسئلة قدرات كمية (هندسة بأشكال توضيحية + جبر ومسائل)
        TrainingQuestion(
            id: "qq_31",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            figure: QuestionFigure(type: .rightTriangle, labels: ["٦ سم", "٨ سم", "س"]),
            prompt: "في المثلث القائم الموضح بالشكل، إذا كان طولا ضلعي القائمة ٦ سم و٨ سم، فما طول الوتر (س)؟",
            options: ["٩ سم", "١٠ سم", "١٢ سم", "١٤ سم"],
            correctIndex: 1,
            explanation: "بتطبيق نظرية فيثاغورس (أو الثلاثية الشهيرة ٦، ٨، ١٠): س = √(٦² + ٨²) = √(٣٦ + ٦٤) = √١٠٠ = ١٠ سم.",
            strategyTip: "الثلاثية (٣، ٤، ٥) مضروبة في ٢ تعطي (٦، ٨، ١٠) مباشرة."
        ),
        TrainingQuestion(
            id: "qq_32",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            figure: QuestionFigure(type: .shadedRectangleTriangle, labels: ["٦ سم", "١٠ سم"]),
            prompt: "في الشكل المقابل: مستطيل طوله ١٠ سم وعرضه ٦ سم، وبداخله مثلث مظلل قاعدته تساوي طول المستطيل وارتفاعه يساوي عرضه. ما مساحة الجزء المظلل؟",
            options: ["٢٠ سم²", "٣٠ سم²", "٤٠ سم²", "٦٠ سم²"],
            correctIndex: 1,
            explanation: "مساحة المستطيل = ١٠ × ٦ = ٦٠ سم². المثلث المرسوم داخل المستطيل ومشترك معه في القاعدة والارتفاع مساحته نصف مساحة المستطيل = ٦٠ ÷ ٢ = ٣٠ سم².",
            strategyTip: "قاعدة ذهبية في القدرات: أي مثلث رأسه على ضلع المستطيل المقابل لقاعدته يساوي نصف مساحة المستطيل دائماً."
        ),
        TrainingQuestion(
            id: "qq_33",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .foundation,
            figure: QuestionFigure(type: .supplementaryAngles, labels: ["٢س", "س"]),
            prompt: "من الشكل المقابل على الخط المستقيم، ما قيمة الزاوية (س)؟",
            options: ["٤٥°", "٦٠°", "٩٠°", "١٢٠°"],
            correctIndex: 1,
            explanation: "الزاويتان على خط مستقيم متكاملتان ومجموعهما ١٨٠° ← س + ٢س = ١٨٠° ← ٣س = ١٨٠° ← س = ٦٠°.",
            strategyTip: "مجموع الزوايا المتجاورة على مستقيم واحد يساوي دائماً ١٨٠°."
        ),
        TrainingQuestion(
            id: "qq_34",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            figure: QuestionFigure(type: .parallelLinesAngle, labels: ["١١٠°", "س"]),
            prompt: "في الشكل المقابل المستقيمان الأفقيان متوازيان. ما قياس الزاوية (س) المناظرة للزاوية ١١٠°؟",
            options: ["٧٠°", "١١٠°", "٩٠°", "١٢٠°"],
            correctIndex: 1,
            explanation: "بما أن المستقيمين متوازيان فإن الزاويتين في وضع تناظر متساويتان في القياس ← س = ١١٠°.",
            strategyTip: "في التوازي: المتناظرتان متساويتان، والمتبادلتان متساويتان، والمتحالفتان مجموعهما ١٨٠°."
        ),
        TrainingQuestion(
            id: "qq_35",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            figure: QuestionFigure(type: .circleRadius, labels: ["نق = ٥ سم", "أوجد المساحة والمحيط"]),
            prompt: "دائرة نصف قطرها ٥ سم كما في الشكل. ما النسبة بين مساحتها إلى محيطها عددياً؟",
            options: ["٢ : ١", "٥ : ٢", "٥ : ١", "١٠ : ١"],
            correctIndex: 1,
            explanation: "المساحة = ط × ٥² = ٢٥ ط. المحيط = ٢ × ط × ٥ = ١٠ ط. النسبة = ٢٥ ط ÷ ١٠ ط = ٥ : ٢.",
            strategyTip: "النسبة بين مساحة الدائرة ومحيطها تساوي دائماً (نق ÷ ٢)."
        ),
        TrainingQuestion(
            id: "qq_36",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .advanced,
            figure: QuestionFigure(type: .regularHexagon, labels: ["ضلع = ٤ سم"]),
            prompt: "في الشكل المقابل سداسي منتظم طول ضلعه ٤ سم. ما محيطه وما قياس كل زاوية داخلية فيه؟",
            options: [
                "المحيط ٢٤ سم، الزاوية ١٢٠°",
                "المحيط ٢٤ سم، الزاوية ١٠٨°",
                "المحيط ٢٠ سم، الزاوية ١٢٠°",
                "المحيط ١٦ سم، الزاوية ٩٠°"
            ],
            correctIndex: 0,
            explanation: "المحيط = ٦ × ٤ = ٢٤ سم. الزاوية الداخلية للسداسي المنتظم = (٦ - ٢) × ١٨٠ ÷ ٦ = ١٢٠°.",
            strategyTip: "احفظ زاوية السداسي المنتظم ١٢٠° دون إعادة حسابها كل مرة."
        ),
        TrainingQuestion(
            id: "qq_37",
            track: .qudurat,
            section: .quant,
            topic: "الجبر والمعادلات",
            difficulty: .standard,
            prompt: "إذا كان (س - ٣)² = ١٦، وكان س > ٠، فما قيمة س؟",
            options: ["٤", "٧", "١", "١٣"],
            correctIndex: 1,
            explanation: "بأخذ الجذر التربيعي للطرفين: س - ٣ = ٤ أو س - ٣ = -٤. بما أن س > ٠ فإن س = ٧ (بينما -١ سالب مرفوض).",
            strategyTip: "عوّض الخيارات سريعاً: (٧ - ٣)² = ٤² = ١٦."
        ),
        TrainingQuestion(
            id: "qq_38",
            track: .qudurat,
            section: .quant,
            topic: "النسب والتناسب",
            difficulty: .standard,
            prompt: "ينتج مصنع ٢٤٠ علبة عصير في ٣ ساعات. كم علبة ينتجها في ٧ ساعات بنفس المعدل؟",
            options: ["٤٨٠ علبة", "٥٢٠ علبة", "٥٦٠ علبة", "٦٠٠ علبة"],
            correctIndex: 2,
            explanation: "معدل الإنتاج في الساعة = ٢٤٠ ÷ ٣ = ٨٠ علبة/ساعة. في ٧ ساعات = ٨٠ × ٧ = ٥٦٠ علبة.",
            strategyTip: "احسب معدل الساعة الواحدة أولاً ثم اضرب في عدد الساعات المطلوب."
        ),
        TrainingQuestion(
            id: "qq_39",
            track: .qudurat,
            section: .quant,
            topic: "الجذور والأسس",
            difficulty: .advanced,
            prompt: "ما ناتج: (٣⁶ × ٣⁴) ÷ ٣⁸؟",
            options: ["٣", "٩", "٢٧", "٨١"],
            correctIndex: 1,
            explanation: "عند الضرب نجمع الأسس: ٣⁶⁺⁴ = ٣¹⁰. عند القسمة نطرح الأسس: ٣¹⁰⁻⁸ = ٣² = ٩.",
            strategyTip: "بسط الأسس بجمع أسس البسط وطرح أس المقام في خطوة واحدة: ٦ + ٤ - ٨ = ٢."
        ),
        TrainingQuestion(
            id: "qq_40",
            track: .qudurat,
            section: .quant,
            topic: "المقارنات الكمية",
            difficulty: .standard,
            comparisonA: "٤٠٪ من ٦٠",
            comparisonB: "٦٠٪ من ٤٠",
            prompt: "قارن بين القيمتين التاليتين:",
            options: [
                "القيمة الأولى أكبر من الثانية",
                "القيمة الثانية أكبر من الأولى",
                "القيمتان متساويتان",
                "المعطيات غير كافية"
            ],
            correctIndex: 2,
            explanation: "أ٪ من ب = (أ × ب) ÷ ١٠٠ = ب٪ من أ! فكلاهما يساوي ٢٤.",
            strategyTip: "القاعدة الإبدالية للنسب: س٪ من ص يساوي دائماً ص٪ من س!"
        ),

        // 10 أسئلة رياضيات تحصيلي (رسوم بيانية وهندسة وتفاضل)
        TrainingQuestion(
            id: "tm_26",
            track: .tahsili,
            section: .math,
            topic: "الهندسة التحليلية",
            difficulty: .foundation,
            figure: QuestionFigure(type: .coordinateLineSlope, labels: ["(٠، ٢)", "(٣، ٨)"]),
            prompt: "من التمثيل البياني للمستقيم المار بالنقطتين (٠، ٢) و(٣، ٨)، ما ميل هذا المستقيم؟",
            options: ["١", "٢", "٣", "٦"],
            correctIndex: 1,
            explanation: "الميل m = (y₂ - y₁) ÷ (x₂ - x₁) = (٨ - ٢) ÷ (٣ - ٠) = ٦ ÷ ٣ = ٢.",
            strategyTip: "فرق الصادات على فرق السينات، وانتبه لترتيب النقطتين."
        ),
        TrainingQuestion(
            id: "tm_27",
            track: .tahsili,
            section: .math,
            topic: "القطوع المخروطية",
            difficulty: .standard,
            figure: QuestionFigure(type: .coordinateParabola, labels: ["الرأس (٠، -٤)"]),
            prompt: "القطع المكافئ المرسوم في الشكل مفتوح للأعلى ورأسه (٠، -٤) ومعادلته y = x² - 4. ما نقطتا تقاطعه مع محور x؟",
            options: ["(±٢، ٠)", "(±٤، ٠)", "(٠، ±٢)", "(±١، ٠)"],
            correctIndex: 0,
            explanation: "لإيجاد التقاطع مع محور x نضع y = 0 ← x² - 4 = 0 ← x² = 4 ← x = ±2، أي النقطتان (٢، ٠) و(-٢، ٠).",
            strategyTip: "التقاطع مع محور x يعني وضع y = 0، والتقاطع مع محور y يعني وضع x = 0."
        ),
        TrainingQuestion(
            id: "tm_28",
            track: .tahsili,
            section: .math,
            topic: "المثلثات",
            difficulty: .standard,
            figure: QuestionFigure(type: .rightTriangle, labels: ["٣", "٤", "٥"]),
            prompt: "في المثلث القائم الموضح (٣، ٤، ٥)، ما قيمة tan(θ) للزاوية الحادة المحصورة بين الضلع ٤ والوتر ٥؟",
            options: ["٣/٤", "٤/٣", "٣/٥", "٤/٥"],
            correctIndex: 0,
            explanation: "ظل الزاوية tan(θ) = المقابل ÷ المجاور = ٣ ÷ ٤.",
            strategyTip: "sin = مقابل/وتر | cos = مجاور/وتر | tan = مقابل/مجاور."
        ),
        TrainingQuestion(
            id: "tm_29",
            track: .tahsili,
            section: .math,
            topic: "التفاضل والتكامل",
            difficulty: .advanced,
            prompt: "ما النقطة الحرجة (القيمة الصغرى المحلية) للدالة f(x) = x² - 6x + 11؟",
            options: ["x = 3", "x = -3", "x = 6", "x = 2"],
            correctIndex: 0,
            explanation: "نساوي المشتقة الأولى بالصفر: f'(x) = 2x - 6 = 0 ← 2x = 6 ← x = 3.",
            strategyTip: "القيم العظمى والصغرى المحلية تحدث عند أصفار المشتقة الأولى f'(x) = 0."
        ),
        TrainingQuestion(
            id: "tm_30",
            track: .tahsili,
            section: .math,
            topic: "التفاضل والتكامل",
            difficulty: .standard,
            prompt: "ما مشتقة الدالة المثلثية f(x) = sin(3x)؟",
            options: ["cos(3x)", "3 cos(3x)", "-3 cos(3x)", "3 sin(3x)"],
            correctIndex: 1,
            explanation: "مشتقة sin(u) هي cos(u) × u'، ومشتقة 3x هي 3 ← الناتج 3 cos(3x).",
            strategyTip: "لا تنسَ ضرب المشتقة في مشتقة الزاوية الداخلية (قاعدة السلسلة)."
        ),
        TrainingQuestion(
            id: "tm_31",
            track: .tahsili,
            section: .math,
            topic: "المصفوفات والمتجهات",
            difficulty: .standard,
            prompt: "إذا كانت المصفوفة A من الرتبة 2×3 والمصفوفة B من الرتبة 3×4، فما رتبة مصفوفة الضرب A·B؟",
            options: ["3×3", "2×4", "4×2", "لا يمكن الضرب"],
            correctIndex: 1,
            explanation: "بما أن أعمدة الأولى (٣) تساوي صفوف الثانية (٣) فالضرب ممكن، والرتبة الناتجة هي صفوف الأولى × أعمدة الثانية = 2×4.",
            strategyTip: "الرقمان الداخليان متساويان للشرط، والرقمان الخارجيان يحددان رتبة الناتج."
        ),
        TrainingQuestion(
            id: "tm_32",
            track: .tahsili,
            section: .math,
            topic: "الأعداد المركبة",
            difficulty: .standard,
            prompt: "ما ناتج ضرب العددين المركبين المترافقين: (3 + 4i)(3 - 4i)؟",
            options: ["7", "25", "-7", "9 - 16i"],
            correctIndex: 1,
            explanation: "(a + bi)(a - bi) = a² + b² = 3² + 4² = 9 + 16 = 25.",
            strategyTip: "ضرب أي عدد مركب في مرافقه يعطي دائماً عدداً حقيقياً يساوي مجموع مربعي المعاملين (a² + b²)."
        ),
        TrainingQuestion(
            id: "tm_33",
            track: .tahsili,
            section: .math,
            topic: "اللوغاريتمات والأسس",
            difficulty: .advanced,
            prompt: "حل المعادلة اللوغاريتمية: log₂(x - 1) = 3",
            options: ["x = 7", "x = 8", "x = 9", "x = 10"],
            correctIndex: 2,
            explanation: "نحوّل للصورة الأسية: x - 1 = 2³ = 8 ← x = 8 + 1 = 9.",
            strategyTip: "اللوغاريتم يساوي الأس؛ ارفع الأساس (٢) للطرف الآخر (٣) لتفك اللوغاريتم."
        ),
        TrainingQuestion(
            id: "tm_34",
            track: .tahsili,
            section: .math,
            topic: "الاحتمالات والإحصاء",
            difficulty: .standard,
            prompt: "بكم طريقة يمكن ترتيب ٤ كتب مختلفة على رف واحد؟",
            options: ["١٢ طريقة", "١٦ طريقة", "٢٤ طريقة", "٣٦ طريقة"],
            correctIndex: 2,
            explanation: "عدد التباديل لـ ٤ عناصر = 4! = 4 × 3 × 2 × 1 = 24 طريقة.",
            strategyTip: "ترتيب n من العناصر المختلفة في صف يساوي مضروب n!."
        ),
        TrainingQuestion(
            id: "tm_35",
            track: .tahsili,
            section: .math,
            topic: "التفاضل والتكامل",
            difficulty: .standard,
            prompt: "ما مساحة المنطقة المحصورة بين منحنى الدالة y = 2x ومحور x في الفترة [0, 4]؟",
            options: ["٨", "١٢", "١٦", "٣٢"],
            correctIndex: 2,
            explanation: "المساحة = ∫₀⁴ (2x) dx = [x²]₀⁴ = 4² - 0 = 16 وحدة مربعة (أو مثلث قاعدته ٤ وارتفاعه ٨: ½×٤×٨ = ١٦).",
            strategyTip: "في الدوال الخطية يمكنك حساب المساحة هندسياً بمساحة المثلث أو بالتكامل المحدود!"
        )
    ]
}
