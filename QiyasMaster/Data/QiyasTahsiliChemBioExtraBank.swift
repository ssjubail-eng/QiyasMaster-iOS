import Foundation

extension QiyasQuestionBank {
    static let tahsiliChemistryExtraQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "tc_11",
            track: .tahsili,
            section: .chemistry,
            topic: "المحاليل والمولارية",
            difficulty: .standard,
            prompt: "ما مولارية محلول يحتوي على ٢ مول من NaCl مذابة في ٠.٥ لتر من المحلول؟",
            options: ["١ مولار", "٢ مولار", "٤ مولار", "٠.٢٥ مولار"],
            correctIndex: 2,
            explanation: "المولارية M = عدد المولات ÷ الحجم باللتر = ٢ ÷ ٠.٥ = ٤ M.",
            strategyTip: "القسمة على ٠.٥ تكافئ الضرب في ٢ دائماً!"
        ),
        TrainingQuestion(
            id: "tc_12",
            track: .tahsili,
            section: .chemistry,
            topic: "المحاليل والمولارية",
            difficulty: .standard,
            prompt: "لتحضير ٢٠٠ مل من محلول تركيزه ١ مولار انطلاقاً من محلول قياسي تركيزه ٤ مولار، ما الحجم اللازم سحبه من المحلول القياسي؟",
            options: ["٢٥ مل", "٥٠ مل", "١٠٠ مل", "٨٠ مل"],
            correctIndex: 1,
            explanation: "من قانون التخفيف M₁V₁ = M₂V₂ ← 4 × V₁ = 1 × 200 ← V₁ = 200 ÷ 4 = 50 مل.",
            strategyTip: "لا يلزم التحويل للتر في قانون التخفيف إذا كانت وحدتا الحجم متماثلتين (مل)."
        ),
        TrainingQuestion(
            id: "tc_13",
            track: .tahsili,
            section: .chemistry,
            topic: "التركيب الذري والتوزيع",
            difficulty: .standard,
            prompt: "ما التوزيع الإلكتروني الصحيح لذرة الأكسجين (العدد الذري = ٨)؟",
            options: ["1s² 2s² 2p⁴", "1s² 2s² 2p⁶", "1s² 2s⁴ 2p²", "1s² 2p⁶"],
            correctIndex: 0,
            explanation: "نوزع ٨ إلكترونات حسب مبدأ أوفباو: ٢ في 1s، ثم ٢ في 2s، ثم ٤ في 2p (المجموع ٨).",
            strategyTip: "سعة المستويات الثانوية: s=2, p=6, d=10, f=14."
        ),
        TrainingQuestion(
            id: "tc_14",
            track: .tahsili,
            section: .chemistry,
            topic: "الجدول الدوري",
            difficulty: .standard,
            prompt: "أي العناصر التالية له أعلى كهروسالبية في الجدول الدوري؟",
            options: ["الصوديوم (Na)", "الفلور (F)", "الأكسجين (O)", "الكلور (Cl)"],
            correctIndex: 1,
            explanation: "الفلور (F) هو أعلى العناصر كهروسالبية في الجدول الدوري (قرابة ٣.٩٨).",
            strategyTip: "تزداد الكهروسالبية من اليسار لليمين ومن الأسفل للأعلى، وأعلاها الفلور (F)."
        ),
        TrainingQuestion(
            id: "tc_15",
            track: .tahsili,
            section: .chemistry,
            topic: "الكيمياء العضوية",
            difficulty: .standard,
            prompt: "ما نوع التهجين لذرة الكربون في جزيء الميثان (CH₄)؟",
            options: ["sp", "sp²", "sp³", "sp³d"],
            correctIndex: 2,
            explanation: "ذرة الكربون في الميثان محاطة بـ ٤ روابط سيجما أحادية، لذا تهجينها sp³ وشكلها رباعي الأوجه المنتظم.",
            strategyTip: "روابط أحادية كلها = sp³ | رابطة ثنائية = sp² | رابطة ثلاثية = sp."
        ),
        TrainingQuestion(
            id: "tc_16",
            track: .tahsili,
            section: .chemistry,
            topic: "القوى بين الجزيئية",
            difficulty: .foundation,
            prompt: "يرجع ارتفاع درجة غليان الماء (١٠٠°م) مقارنة بـ H₂S إلى وجود:",
            options: ["روابط أيونية", "روابط هيدروجينية", "قوى تشتت فقط", "روابط فلزية"],
            correctIndex: 1,
            explanation: "يرتبط الهيدروجين بذرة الأكسجين عالية الكهروسالبية فيكوّن روابط هيدروجينية قوية بين جزيئات الماء.",
            strategyTip: "تتكون الرابطة الهيدروجينية عندما يرتبط H مع إحدى الذرات الثلاث (N, O, F)."
        ),
        TrainingQuestion(
            id: "tc_17",
            track: .tahsili,
            section: .chemistry,
            topic: "سرعة التفاعل",
            difficulty: .standard,
            prompt: "ما وظيفة المادة المحفّزة (العامل الحفاز) في التفاعل الكيميائي؟",
            options: [
                "تزيد طاقة التنشيط وتبطئ التفاعل",
                "تخفض طاقة التنشيط فتزيد سرعة التفاعل دون أن تُستهلك",
                "تغير موضع الاتزان نحو النواتج",
                "تزيد كمية النواتج النهائية"
            ],
            correctIndex: 1,
            explanation: "المحفز يوفّر مساراً بديلاً بطاقة تنشيط أقل، مما يسرّع التفاعل دون أن يغير موضع الاتزان أو يُستهلك.",
            strategyTip: "تذكّر دائماً: المحفز يسرّع الوصول للاتزان ولا يزيحه!"
        ),
        TrainingQuestion(
            id: "tc_18",
            track: .tahsili,
            section: .chemistry,
            topic: "الكيمياء العضوية",
            difficulty: .advanced,
            prompt: "ينتج الإستر والماء عند تفاعل حمض كربوكسيلي مع:",
            options: ["ألكان", "كحول", "أمين", "كيتون"],
            correctIndex: 1,
            explanation: "تفاعل الأسترة: حمض كربوكسيلي + كحول ⇌ إستر + ماء.",
            strategyTip: "الإسترات مسؤولة عن الروائح العطرية والنكهات في الفواكه والزهور."
        ),
        TrainingQuestion(
            id: "tc_19",
            track: .tahsili,
            section: .chemistry,
            topic: "الكيمياء الكهربائية",
            difficulty: .standard,
            prompt: "في الخلية الجلفانية، القطب الذي تحدث عنده عملية الأكسدة يُسمى:",
            options: ["الكاثود (المهبط)", "الأنود (المصعد)", "القنطرة الملحية", "السلك الموصل"],
            correctIndex: 1,
            explanation: "تحدث الأكسدة دائماً عند الأنود (المصعد)، ويحدث الاختزال دائماً عند الكاثود (المهبط).",
            strategyTip: "أكسدة = أنود (كلاهما يبدأ بحرف الألف!) | اختزال = كاثود."
        ),
        TrainingQuestion(
            id: "tc_20",
            track: .tahsili,
            section: .chemistry,
            topic: "الاتزان الكيميائي",
            difficulty: .advanced,
            prompt: "إذا كانت قيمة ثابت الاتزان Keq لتفاعل ما كبيرة جداً (Keq >> 1)، فهذا يعني أن:",
            options: [
                "تركيز المتفاعلات أكبر بكثير عند الاتزان",
                "تركيز النواتج أكبر بكثير عند الاتزان",
                "التفاعل لا يحدث",
                "التفاعل ماص للحرارة"
            ],
            correctIndex: 1,
            explanation: "بما أن Keq = [النواتج] ÷ [المتفاعلات]، فقيمته الكبيرة تعني تفوق البسط (النواتج) عند الاتزان.",
            strategyTip: "Keq > 1 ← النواتج مفضّلة | Keq < 1 ← المتفاعلات مفضّلة."
        ),
        TrainingQuestion(
            id: "tc_21",
            track: .tahsili,
            section: .chemistry,
            topic: "الكيمياء الحرارية",
            difficulty: .standard,
            prompt: "التفاعل الطارد للحرارة تكون فيه قيمة التغير في المحتوى الحراري (ΔH):",
            options: ["موجبة (+)", "سالبة (-)", "تساوي صفراً", "مضاعفة"],
            correctIndex: 1,
            explanation: "في التفاعل الطارد يفقد النظام حرارة للمحيط، فتكون طاقة النواتج أقل وتصبح ΔH سالبة.",
            strategyTip: "طارد = سالب ΔH | ماص = موجب ΔH."
        ),
        TrainingQuestion(
            id: "tc_22",
            track: .tahsili,
            section: .chemistry,
            topic: "الغازات",
            difficulty: .standard,
            prompt: "ما حجم ١ مول من أي غاز مثالي عند الظروف القياسية (STP)؟",
            options: ["١١.٢ لتر", "٢٢.٤ لتر", "٢٤ لتر", "١ لتر"],
            correctIndex: 1,
            explanation: "الحجم المولي لأي غاز عند STP (ضغط ١ جو، حرارة ٠°م) يساوي ٢٢.٤ لتر.",
            strategyTip: "احفظ الرقم المميز ٢٢.٤ لتر لكل ١ مول عند STP."
        ),
        TrainingQuestion(
            id: "tc_23",
            track: .tahsili,
            section: .chemistry,
            topic: "الأكسدة والاختزال",
            difficulty: .standard,
            prompt: "ما عدد التأكسد لذرة الكبريت (S) في حمض الكبريتيك H₂SO₄؟",
            options: ["+2", "+4", "+6", "-2"],
            correctIndex: 2,
            explanation: "مجموع أعداد التأكسد = ٠ ← ٢(+١) + S + ٤(-٢) = ٠ ← ٢ + S - ٨ = ٠ ← S = +6.",
            strategyTip: "عوّض H = +1 و O = -2 وساوِ المركب المتعادل بالصفر."
        ),
        TrainingQuestion(
            id: "tc_24",
            track: .tahsili,
            section: .chemistry,
            topic: "الكيمياء العضوية",
            difficulty: .foundation,
            prompt: "ما اسم الألكين الأبسط الذي يحتوي على ذرتي كربون ورابطة ثنائية (C₂H₄)؟",
            options: ["إيثان", "إيثين (إيثيلين)", "إيثاين", "ميثين"],
            correctIndex: 1,
            explanation: "المقطع (إيث-) يدل على ذرتي كربون، واللاحقة (-ين) تدل على وجود رابطة ثنائية (ألكين).",
            strategyTip: "إيثان (-ان أحادي) | إيثين (-ين ثنائي) | إيثاين (-اين ثلاثي)."
        ),
        TrainingQuestion(
            id: "tc_25",
            track: .tahsili,
            section: .chemistry,
            topic: "الأحماض والقواعد",
            difficulty: .standard,
            prompt: "عند تفاعل حمض قوي مع قاعدة قوية ينتج دائماً:",
            options: ["إستر وغاز هيدروجين", "ملح وماء", "أكسيد وماء", "أميد وماء"],
            correctIndex: 1,
            explanation: "يُسمى هذا التفاعل تفاعل التعادل وينتج عنه ملح وماء (مثل HCl + NaOH → NaCl + H₂O).",
            strategyTip: "تعادل = حمض + قاعدة ← ملح + ماء."
        )
    ]

    static let tahsiliBiologyExtraQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "tb_11",
            track: .tahsili,
            section: .biology,
            topic: "أجهزة جسم الإنسان",
            difficulty: .standard,
            prompt: "أي أجزاء الدماغ مسؤول عن اتزان الجسم وتنسيق الحركات؟",
            options: ["المخيخ", "النخاع المستطيل", "تحت المهاد", "القنطرة"],
            correctIndex: 0,
            explanation: "المخيخ يسيطر على توازن الجسم وتناسق العضلات، بينما ينظم النخاع المستطيل التنفس وضربات القلب.",
            strategyTip: "المخيخ = توازن وحركة | النخاع المستطيل = تنفس ونبض | تحت المهاد = حرارة وعطش وجوع."
        ),
        TrainingQuestion(
            id: "tb_12",
            track: .tahsili,
            section: .biology,
            topic: "الهرمونات والغدد",
            difficulty: .foundation,
            prompt: "الهرمون الذي يفرزه البنكرياس لخفض مستوى السكر (الجلوكوز) في الدم هو:",
            options: ["الجلوكاجون", "الأنسولين", "الأدرينالين", "الثيروكسين"],
            correctIndex: 1,
            explanation: "الأنسولين يخفض سكر الدم بإدخاله للخلايا وتخزينه، بينما الجلوكاجون يرفعه عند الحاجة.",
            strategyTip: "أنسولين = ينزل السكر | جلوكاجون = يرفع السكر."
        ),
        TrainingQuestion(
            id: "tb_13",
            track: .tahsili,
            section: .biology,
            topic: "المناعة",
            difficulty: .standard,
            prompt: "أي الخلايا المناعية مسؤولة عن إنتاج الأجسام المضادة؟",
            options: ["الخلايا البائية (B)", "الخلايا التائية القاتلة", "خلايا الدم الحمراء", "الصفائح الدموية"],
            correctIndex: 0,
            explanation: "الخلايا الليمفاوية البائية (B) تتحول إلى خلايا بلازمية تفرز الأجسام المضادة.",
            strategyTip: "B (بائية) = أبحاث/أجسام مضادة (B → Antibodies) | T القاتلة = تدمير الخلايا المصابة."
        ),
        TrainingQuestion(
            id: "tb_14",
            track: .tahsili,
            section: .biology,
            topic: "الوراثة وDNA",
            difficulty: .standard,
            prompt: "ما الإنزيم المسؤول عن فك التفاف شريط DNA المزدوج أثناء عملية التضاعف؟",
            options: ["بلمرة DNA", "الهيليكيز (Helicase)", "اللايجيز (Ligase)", "الأميليز"],
            correctIndex: 1,
            explanation: "إنزيم الهيليكيز يفصل شريطي DNA بكسر الروابط الهيدروجينية بين القواعد.",
            strategyTip: "هيليكيز = فك الشريط | بلمرة = إضافة النيوكليوتيدات | ربط (Ligase) = لحم القطع."
        ),
        TrainingQuestion(
            id: "tb_15",
            track: .tahsili,
            section: .biology,
            topic: "الوراثة وDNA",
            difficulty: .advanced,
            prompt: "في مندل، عند تزاوج نباتي بازلاء كلاهما هجين لطول الساق (Tt × Tt)، ما نسبة ظهور الصفة المتنحية (قصير الساق tt)؟",
            options: ["٧٥٪", "٥٠٪", "٢٥٪", "١٠٠٪"],
            correctIndex: 2,
            explanation: "النسل الناتج من Tt × Tt هو: TT (٢٥٪) ، Tt (٥٠٪) ، tt (٢٥٪). المتنحية ربع النسل = ٢٥٪.",
            strategyTip: "تزاوج هجين × هجين دائماً يعطي نسبة ٣ سائد : ١ متنحي (٢٥٪)."
        ),
        TrainingQuestion(
            id: "tb_16",
            track: .tahsili,
            section: .biology,
            topic: "النبات والهرمونات",
            difficulty: .standard,
            prompt: "ما الهرمون النباتي الغازي المسؤول عن إنضاج الثمار؟",
            options: ["الأوكسين", "الجبريلين", "الإيثيلين", "السايتوكاينين"],
            correctIndex: 2,
            explanation: "الإيثيلين هو الهرمون النباتي الغازي الوحيد ويعمل على تسريع نضج الثمار.",
            strategyTip: "الإيثيلين = الغازي وإنضاج الثمار | الأوكسين = الانتحاء واستطالة الخلايا."
        ),
        TrainingQuestion(
            id: "tb_17",
            track: .tahsili,
            section: .biology,
            topic: "البيئة والتصنيف",
            difficulty: .standard,
            prompt: "كم نسبة الطاقة التي تنتقل من مستوى غذائي إلى المستوى الأعلى منه مباشرة في الهرم البيئي؟",
            options: ["١٠٪", "٥٠٪", "٩٠٪", "١٠٠٪"],
            correctIndex: 0,
            explanation: "ينتقل نحو ١٠٪ فقط من الطاقة بين المستويات الغذائية، بينما يُفقد نحو ٩٠٪ كحرارة وعمليات حيوية.",
            strategyTip: "قاعدة الـ ١٠٪ البيئية ثابتة: اقسم الطاقة على ١٠ مع كل خطوة للأعلى."
        ),
        TrainingQuestion(
            id: "tb_18",
            track: .tahsili,
            section: .biology,
            topic: "المخلوقات الحية",
            difficulty: .foundation,
            prompt: "تُصنع جدران الخلايا في الفطريات من مادة:",
            options: ["السليلوز", "الكايتين", "الببتيدوجلايكان", "الكيراتين"],
            correctIndex: 1,
            explanation: "جدار الفطريات من الكايتين، بينما جدار النبات من السليلوز، وجدار البكتيريا من الببتيدوجلايكان.",
            strategyTip: "فطريات (كايتين) | نباتات (سليلوز) | بكتيريا حقيقية (ببتيدوجلايكان)."
        ),
        TrainingQuestion(
            id: "tb_19",
            track: .tahsili,
            section: .biology,
            topic: "أجهزة جسم الإنسان",
            difficulty: .standard,
            prompt: "تُسمى الحجرة القلبية التي تضخ الدم المؤكسج عبر الشريان الأورطي إلى جميع أنحاء الجسم:",
            options: ["الأذين الأيمن", "البطين الأيمن", "الأذين الأيسر", "البطين الأيسر"],
            correctIndex: 3,
            explanation: "البطين الأيسر هو الأقوى عضلياً لأنه يضخ الدم المؤكسج لكافة الجسم عبر الأورطي.",
            strategyTip: "البطين الأيمن يضخ للرئتين فقط، والأيسر لكامل الجسم."
        ),
        TrainingQuestion(
            id: "tb_20",
            track: .tahsili,
            section: .biology,
            topic: "المخلوقات الحية",
            difficulty: .standard,
            prompt: "كم عدد حجرات القلب في البرمائيات (مثل الضفدع)؟",
            options: ["حجرتان", "٣ حجرات", "٤ حجرات", "٥ حجرات"],
            correctIndex: 1,
            explanation: "الأسماك (حجرتان)، البرمائيات ومعظم الزواحف (٣ حجرات)، الطيور والثدييات والتمساح (٤ حجرات).",
            strategyTip: "٢ أسماك — ٣ برمائيات وزواحف (عدا التمساح ٤) — ٤ طيور وثدييات."
        ),
        TrainingQuestion(
            id: "tb_21",
            track: .tahsili,
            section: .biology,
            topic: "النبات والهرمونات",
            difficulty: .foundation,
            prompt: "النسيج النباتي المسؤول عن نقل الماء والأملاح المعدنية من الجذور إلى الأوراق هو:",
            options: ["اللحاء", "الخشب", "الكامبيوم", "البشرة"],
            correctIndex: 1,
            explanation: "الخشب ينقل الماء والأملاح من الجذور للأعلى، بينما ينقل اللحاء الغذاء المصنّع لجميع الأجزاء.",
            strategyTip: "الخشب = ماء وأملاح (أعلى) | اللحاء = غذاء/سكريات (جميع الاتجاهات)."
        ),
        TrainingQuestion(
            id: "tb_22",
            track: .tahsili,
            section: .biology,
            topic: "الوراثة وDNA",
            difficulty: .standard,
            prompt: "تُسمى عملية تحويل المعلومات الوراثية من DNA إلى شريط mRNA داخل النواة بـ:",
            options: ["الترجمة", "النسخ", "التضاعف", "العبور"],
            correctIndex: 1,
            explanation: "النسخ (Transcription) ينتج mRNA من DNA داخل النواة، ثم تحدث الترجمة في الرايبوسومات لإنتاج البروتين.",
            strategyTip: "النسخ في النواة (DNA → mRNA)، والترجمة في السيتوبلازم (mRNA → بروتين)."
        ),
        TrainingQuestion(
            id: "tb_23",
            track: .tahsili,
            section: .biology,
            topic: "أجهزة جسم الإنسان",
            difficulty: .standard,
            prompt: "ما الفيتامين الذي يُصنّع في الجلد عند التعرض لأشعة الشمس ويساعد على امتصاص الكالسيوم؟",
            options: ["فيتامين A", "فيتامين C", "فيتامين D", "فيتامين K"],
            correctIndex: 2,
            explanation: "فيتامين D ضروري لصحة العظام وامتصاص الكالسيوم، بينما فيتامين K مهم لتجلط الدم.",
            strategyTip: "D = عظام وشمس | K = تجلط الدم | C = مناعة ولثة | A = نظر."
        ),
        TrainingQuestion(
            id: "tb_24",
            track: .tahsili,
            section: .biology,
            topic: "البيئة والتصنيف",
            difficulty: .advanced,
            prompt: "أي المناطق الحيوية البرية تتميز بأكبر تنوع حيوي على سطح الأرض؟",
            options: ["التندرا", "الغابات الاستوائية المطيرة", "الصحاري", "التايجا"],
            correctIndex: 1,
            explanation: "الغابات الاستوائية المطيرة هي الأغنى بالتنوع الحيوي بسبب وفرة الأمطار ودفء المناخ طوال العام.",
            strategyTip: "الأعلى تنوعاً = الاستوائية المطيرة | الأقل والأكثر برودة = التندرا."
        ),
        TrainingQuestion(
            id: "tb_25",
            track: .tahsili,
            section: .biology,
            topic: "المخلوقات الحية",
            difficulty: .standard,
            prompt: "يتنفس الجراد ومعظم الحشرات الأرضية عبر:",
            options: ["الخياشيم", "القصيبات الهوائية", "الرئات الكتبية", "الجلد فقط"],
            correctIndex: 1,
            explanation: "الحشرات تتنفس عبر القصيبات الهوائية، والعناكب عبر الرئات الكتبية، والقشريات عبر الخياشيم.",
            strategyTip: "حشرات = قصيبات هوائية | عناكب = رئات كتبية | جراد البحر = خياشيم."
        )
    ]
}
