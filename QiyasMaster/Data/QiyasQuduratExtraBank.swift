import Foundation

extension QiyasQuestionBank {
    static let quduratQuantExtraQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "qq_16",
            track: .qudurat,
            section: .quant,
            topic: "الجذور والأسس",
            difficulty: .standard,
            prompt: "ما قيمة المقدار: √(٥٠) + √(١٨)؟",
            options: ["٨√٢", "١٦√٢", "√٦٨", "٦√٢"],
            correctIndex: 0,
            explanation: "√٥٠ = √(٢٥×٢) = ٥√٢، و √١٨ = √(٩×٢) = ٣√٢. المجموع = ٥√٢ + ٣√٢ = ٨√٢.",
            strategyTip: "بسّط كل جذر بإخراج أكبر مربع كامل (٤، ٩، ١٦، ٢٥، ٣٦) قبل الجمع."
        ),
        TrainingQuestion(
            id: "qq_17",
            track: .qudurat,
            section: .quant,
            topic: "الجذور والأسس",
            difficulty: .advanced,
            prompt: "إذا كان ٢^(س+٣) = ١٦، فما قيمة س؟",
            options: ["١", "٢", "٣", "٤"],
            correctIndex: 0,
            explanation: "بما أن ١٦ = ٢⁴، فإن الأسس تتساوى: س + ٣ = ٤ ← س = ١.",
            strategyTip: "احفظ قوى العدد ٢ حتى ٢¹⁰ = ١٠٢٤، وقوى ٣ حتى ٣⁵ = ٢٤٣."
        ),
        TrainingQuestion(
            id: "qq_18",
            track: .qudurat,
            section: .quant,
            topic: "المقارنات الكمية",
            difficulty: .standard,
            comparisonA: "٣/٤ + ١/٨",
            comparisonB: "٧/٨",
            prompt: "قارن بين القيمتين التاليتين:",
            options: [
                "القيمة الأولى أكبر من الثانية",
                "القيمة الثانية أكبر من الأولى",
                "القيمتان متساويتان",
                "المعطيات غير كافية"
            ],
            correctIndex: 2,
            explanation: "٣/٤ = ٦/٨. إذن ٦/٨ + ١/٨ = ٧/٨. القيمتان متساويتان.",
            strategyTip: "وحّد المقامات سريعاً بالمضاعف المشترك الأصغر (هنا ٨)."
        ),
        TrainingQuestion(
            id: "qq_19",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            prompt: "مستطيل طوله ضعف عرضه، ومحيطه ٣٦ سم. ما مساحته؟",
            options: ["٥٤ سم²", "٧٢ سم²", "٦٤ سم²", "٨١ سم²"],
            correctIndex: 1,
            explanation: "نصف المحيط (الطول + العرض) = ٣٦ ÷ ٢ = ١٨ سم. النسبة ٢:١ ← ٣ أجزاء = ١٨ ← العرض = ٦ سم والطول = ١٢ سم. المساحة = ٦ × ١٢ = ٧٢ سم².",
            strategyTip: "في مسائل المستطيل ابدأ دائماً بـ (نصف المحيط = الطول + العرض)."
        ),
        TrainingQuestion(
            id: "qq_20",
            track: .qudurat,
            section: .quant,
            topic: "النسب والتناسب",
            difficulty: .standard,
            prompt: "أخرج رجل زكاة ماله البالغة ٢.٥٪ فكانت ١٥٠٠ ريال. فكم كان إجمالي ماله؟",
            options: ["٤٠٠٠٠ ريال", "٥٠٠٠٠ ريال", "٦٠٠٠٠ ريال", "٧٥٠٠٠ ريال"],
            correctIndex: 2,
            explanation: "الزكاة ٢.٥٪ تعني ١/٤٠ من المال. إذن إجمالي المال = ١٥٠٠ × ٤٠ = ٦٠٠٠٠ ريال.",
            strategyTip: "لإيجاد رأس المال من مقدار الزكاة اضرب مقدار الزكاة في ٤٠ مباشرة."
        ),
        TrainingQuestion(
            id: "qq_21",
            track: .qudurat,
            section: .quant,
            topic: "العد والاحتمالات",
            difficulty: .advanced,
            prompt: "بكم طريقة يمكن اختيار رئيس ونائب رئيس من بين ٥ طلاب؟",
            options: ["١٠ طرق", "١٥ طريقة", "٢٠ طريقة", "٢٥ طريقة"],
            correctIndex: 2,
            explanation: "بما أن الترتيب مهم (رئيس ونائب)، نستخدم التباديل: ٥ × ٤ = ٢٠ طريقة.",
            strategyTip: "إذا اختلفت المناصب أو الترتيب فاضرب الخيارات (تباديل)، وإذا تشابهت فاقسم على مضروب العدد (توافيق)."
        ),
        TrainingQuestion(
            id: "qq_22",
            track: .qudurat,
            section: .quant,
            topic: "المسائل الحركية",
            difficulty: .standard,
            prompt: "انطلقت سيارتان في اتجاهين متعاكسين من نفس النقطة، سرعة الأولى ٧٠ كم/س والثانية ٥٠ كم/س. كم المسافة بينهما بعد ٣ ساعات؟",
            options: ["٦٠ كم", "٢١٠ كم", "٣٦٠ كم", "٣٠٠ كم"],
            correctIndex: 2,
            explanation: "في الاتجاهين المتعاكسين نجمع السرعتين: ٧٠ + ٥٠ = ١٢٠ كم/س. المسافة = ١٢٠ × ٣ = ٣٦٠ كم.",
            strategyTip: "اتجاهان متعاكسان = جمع السرعتين | نفس الاتجاه = طرح السرعتين."
        ),
        TrainingQuestion(
            id: "qq_23",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .advanced,
            prompt: "في الساعة الثالثة والنصف تماماً، ما قياس الزاوية الصغرى بين عقرب الساعات وعقرب الدقائق؟",
            options: ["٧٥°", "٩٠°", "١٠٥°", "٦٠°"],
            correctIndex: 0,
            explanation: "القانون: | (الساعات × ٣٠) - (الدقائق × ٥.٥) | = | (٣ × ٣٠) - (٣٠ × ٥.٥) | = | ٩٠ - ١٦٥ | = ٧٥°.",
            strategyTip: "احفظ قانون عقارب الساعة: الزاوية = |٣٠س - ٥.٥د|، وإذا نتج أكثر من ١٨٠° اطرحه من ٣٦٠°."
        ),
        TrainingQuestion(
            id: "qq_24",
            track: .qudurat,
            section: .quant,
            topic: "الجبر والمعادلات",
            difficulty: .standard,
            prompt: "عدد إذا أضفنا إليه ربعه كان الناتج ٥٠، فما هو العدد؟",
            options: ["٣٥", "٤٠", "٤٥", "٣٦"],
            correctIndex: 1,
            explanation: "العدد + ربعه = ٥/٤ العدد = ٥٠ ← العدد = (٥٠ × ٤) ÷ ٥ = ٤٠.",
            strategyTip: "أو جرّب الخيارات التي تقبل القسمة على ٤: (٤٠ + ربعها ١٠ = ٥٠) وهو الأسرع."
        ),
        TrainingQuestion(
            id: "qq_25",
            track: .qudurat,
            section: .quant,
            topic: "الإحصاء والاحتمالات",
            difficulty: .standard,
            prompt: "ما الوسيط لمجموعة القيم التالية: (١٨، ٧، ٢٥، ١٢، ٩، ٣٠، ١٥)؟",
            options: ["١٢", "١٥", "١٨", "١٦"],
            correctIndex: 1,
            explanation: "نرتب القيم تصاعدياً أولاً: (٧، ٩، ١٢، ١٥، ١٨، ٢٥، ٣٠). القيمة الوسطى هي الرابعة = ١٥.",
            strategyTip: "لا تنسَ الترتيب التصاعدي أو التنازلي قبل استخراج الوسيط!"
        ),
        TrainingQuestion(
            id: "qq_26",
            track: .qudurat,
            section: .quant,
            topic: "المقارنات الكمية",
            difficulty: .advanced,
            comparisonA: "عدد الدقائق في ٤ ساعات ونصف",
            comparisonB: "٢٦٠ دقيقة",
            prompt: "قارن بين القيمتين التاليتين:",
            options: [
                "القيمة الأولى أكبر من الثانية",
                "القيمة الثانية أكبر من الأولى",
                "القيمتان متساويتان",
                "المعطيات غير كافية"
            ],
            correctIndex: 0,
            explanation: "٤.٥ × ٦٠ = ٢٤٠ + ٣٠ = ٢٧٠ دقيقة، وهي أكبر من ٢٦٠ دقيقة.",
            strategyTip: "حوّل كلا الطرفين لنفس الوحدة دائماً قبل المقارنة."
        ),
        TrainingQuestion(
            id: "qq_27",
            track: .qudurat,
            section: .quant,
            topic: "الأنماط والأعداد",
            difficulty: .standard,
            prompt: "ما خانة الآحاد للعدد ٧⁹؟",
            options: ["١", "٣", "٧", "٩"],
            correctIndex: 2,
            explanation: "آحاد قوى ٧ تتكرر كل ٤ مرات: (٧¹→٧، ٧²→٩، ٧³→٣، ٧⁴→١). نقسم الأس ٩ ÷ ٤ = ٢ والباقي ١ ← الآحاد مثل ٧¹ وهو ٧.",
            strategyTip: "لآحاد الأسس الكبيرة: اقسم الأس على ٤ واستخدم الباقي (وإذا كان الباقي ٠ فالأس المكافئ ٤)."
        ),
        TrainingQuestion(
            id: "qq_28",
            track: .qudurat,
            section: .quant,
            topic: "الكسور والنسب",
            difficulty: .foundation,
            prompt: "قرأ طالب ٢/٥ من صفحات كتاب وبقي له ٦٠ صفحة، فكم عدد صفحات الكتاب كاملة؟",
            options: ["٩٠ صفحة", "١٠٠ صفحة", "١٢٠ صفحة", "١٥٠ صفحة"],
            correctIndex: 1,
            explanation: "المتبقي يمثل ٣/٥ من الكتاب = ٦٠ صفحة ← ١/٥ = ٢٠ صفحة ← الكتاب كامل = ٥ × ٢٠ = ١٠٠ صفحة.",
            strategyTip: "مثّل الكسر بمستطيل مقسم لـ ٥ أجزاء؛ ٣ أجزاء تساوي ٦٠، إذن الجزء بـ ٢٠."
        ),
        TrainingQuestion(
            id: "qq_29",
            track: .qudurat,
            section: .quant,
            topic: "الهندسة والزوايا",
            difficulty: .standard,
            prompt: "إذا كان مجموع الزاويتين المتكاملتين ١٨٠°، والنسبة بينهما ١ : ٤، فما قياس الزاوية الكبرى؟",
            options: ["٣٦°", "١٢٠°", "١٤٤°", "١٥٠°"],
            correctIndex: 2,
            explanation: "مجموع الأجزاء = ١ + ٤ = ٥ أجزاء. الجزء = ١٨٠ ÷ ٥ = ٣٦°. الكبرى = ٤ × ٣٦ = ١٤٤°.",
            strategyTip: "المتكاملتان مجموعهما ١٨٠°، والمتتامتان مجموعهما ٩٠°."
        ),
        TrainingQuestion(
            id: "qq_30",
            track: .qudurat,
            section: .quant,
            topic: "الأعمار",
            difficulty: .standard,
            prompt: "عمر فهد الآن ١٤ سنة وعمر والده ٤٤ سنة. بعد كم سنة يصبح عمر الأب ضعف عمر فهد؟",
            options: ["١٢ سنة", "١٤ سنة", "١٦ سنة", "١٨ سنة"],
            correctIndex: 2,
            explanation: "بعد س سنة: ٤٤ + س = ٢(١٤ + س) ← ٤٤ + س = ٢٨ + ٢س ← س = ٤٤ - ٢٨ = ١٦ سنة. (يصبحان ٣٠ و٦٠).",
            strategyTip: "طريقة أسرع: الفرق بين عمريهما ثابت دائماً = ٤٤ - ١٤ = ٣٠ سنة. عندما يكون الأب ضعف الابن يكون عمر الابن مساوياً للفرق (٣٠)، أي بعد ٣٠ - ١٤ = ١٦ سنة!"
        )
    ]

    static let quduratVerbalExtraQuestions: [TrainingQuestion] = [
        TrainingQuestion(
            id: "qv_15",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .standard,
            prompt: "رئة : تنفس",
            options: ["قلب : نبض", "معدة : هضم", "عين : أذن", "قلم : ورق"],
            correctIndex: 1,
            explanation: "العلاقة (العضو : وظيفته الحيوية الأساسية)، فالرئة وظيفتها التنفس والمعدة وظيفتها الهضم.",
            strategyTip: "انتبه لتطابق طبيعة الوظيفة الداخلية الأساسية للعضو."
        ),
        TrainingQuestion(
            id: "qv_16",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .advanced,
            prompt: "كرم : بخل",
            options: ["شجاعة : إقدام", "جود : سخاء", "صدق : كذب", "ليل : ظلام"],
            correctIndex: 2,
            explanation: "العلاقة (تضاد بين صفتين)، فالكرم عكس البخل والصدق عكس الكذب.",
            strategyTip: "تأكد ألا تنخدع بخيار الترادف (جود : سخاء) عندما تكون العلاقة في رأس السؤال تضاداً."
        ),
        TrainingQuestion(
            id: "qv_17",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .standard,
            prompt: "غصن : شجرة",
            options: ["فصل : مدرسة", "كتاب : مكتبة", "سقف : باب", "جندي : سلاح"],
            correctIndex: 0,
            explanation: "العلاقة (جزء : كل متصل به)، فالغصن جزء من الشجرة والفصل جزء من المدرسة.",
            strategyTip: "فرق بين (جزء متصل بالكل) مثل غصن:شجرة و(موجود في مكان) مثل كتاب:مكتبة."
        ),
        TrainingQuestion(
            id: "qv_18",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .standard,
            prompt: "اجتهاد : نجاح",
            options: ["إهمال : فشل", "نوم : ليل", "سفر : طائرة", "دواء : مرض"],
            correctIndex: 0,
            explanation: "العلاقة (سبب : نتيجة مباشرة)، فالاجتهاد يؤدي للنجاح والإهمال يؤدي للفشل.",
            strategyTip: "اسأل: هل الأول يسبب الثاني؟ نعم، وطبق نفس السؤال على الخيارات."
        ),
        TrainingQuestion(
            id: "qv_19",
            track: .qudurat,
            section: .verbal,
            topic: "إكمال الجمل",
            difficulty: .standard,
            prompt: "العقل السليم لا يقيس الأمور بـ ........ الظواهر، بل يتعمق في ........ الحقائق.",
            options: ["بريق - جوهر", "حجم - إخفاء", "جمال - إهمال", "سرعة - نسيان"],
            correctIndex: 0,
            explanation: "المقابلة البلاغية هنا بين (بريق الظواهر) السطحي و(جوهر الحقائق) العميق.",
            strategyTip: "ابحث عن الثنائيات المتقابلة في المعنى: الظاهر ↔ الجوهر."
        ),
        TrainingQuestion(
            id: "qv_20",
            track: .qudurat,
            section: .verbal,
            topic: "إكمال الجمل",
            difficulty: .foundation,
            prompt: "الصديق الحقيقي هو من ........ عند الشدة ولا يتخلى عنك وقت ........ .",
            options: ["يساندك - الضيق", "يتركك - الفرح", "يعاتبك - النجاح", "يتجاهلك - الأزمات"],
            correctIndex: 0,
            explanation: "معنى الصداقة الحقيقية يكتمل بالمساندة عند الشدة والثبات وقت الضيق.",
            strategyTip: "الكلمات ذات الدلالة الإيجابية المتناسقة تحسم الفراغين فوراً."
        ),
        TrainingQuestion(
            id: "qv_21",
            track: .qudurat,
            section: .verbal,
            topic: "الخطأ السياقي",
            difficulty: .standard,
            prompt: "حدد الكلمة الخطأ سياقياً:\n«القائد الحكيم يستمع لمشورة فريقه، لأن الاستبداد بالرأي يقوي القرارات ويمنع الأخطاء».",
            options: ["الحكيم", "مشورة", "يقوي", "يمنع"],
            correctIndex: 2,
            explanation: "الاستبداد بالرأي يُضعف القرارات ولا يقويها، كما أنه يتعارض مع الشطر الأول الذي يمدح المشورة.",
            strategyTip: "انظر للجملة الأولى لترى الموقف الإيجابي ثم اكتشف الكلمة التي تقلب المعنى في الثانية."
        ),
        TrainingQuestion(
            id: "qv_22",
            track: .qudurat,
            section: .verbal,
            topic: "الخطأ السياقي",
            difficulty: .advanced,
            prompt: "حدد الكلمة الخطأ سياقياً:\n«تُعدّ الهمة العالية سبباً للفتور، فبها يتغلب المرء على العقبات ويبلغ القمم».",
            options: ["العالية", "للفتور", "العقبات", "القمم"],
            correctIndex: 1,
            explanation: "الهمة العالية سبب للنشاط والإنجاز والنجاح، وليس للفتور (الكسل والضعف).",
            strategyTip: "تأكد من معاني المفردات اللغوية؛ كلمة (الفتور) تعني الخمول والتراخي."
        ),
        TrainingQuestion(
            id: "qv_23",
            track: .qudurat,
            section: .verbal,
            topic: "استيعاب المقروء",
            difficulty: .standard,
            passage: "يمثل النوم العميق مرحلة حيوية لإعادة بناء خلايا الجسم وتنظيم الذاكرة؛ إذ يقوم الدماغ خلالها بترسيخ المعلومات المكتسبة نهاراً والتخلص من السموم الأيضية. وقد أظهرت الدراسات أن الحرمان المزمن من النوم يضعف التركيز ويرفع احتمالية التوتر.",
            prompt: "ما أنسب عنوان للنص السابق؟",
            options: [
                "أهمية النوم العميق لصحة الدماغ والجسم",
                "أنواع الأغذية المفيدة قبل النوم",
                "تاريخ دراسة الأحلام",
                "طرق زيادة ساعات العمل الليلي"
            ],
            correctIndex: 0,
            explanation: "النص يدور بالكامل حول فوائد النوم العميق للدماغ والجسم وآثار الحرمان منه.",
            strategyTip: "العنوان الأنسب يجب أن يكون شاملاً لجميع أفكار النص لا لجزئية صغيرة فقط."
        ),
        TrainingQuestion(
            id: "qv_24",
            track: .qudurat,
            section: .verbal,
            topic: "استيعاب المقروء",
            difficulty: .standard,
            passage: "يمثل النوم العميق مرحلة حيوية لإعادة بناء خلايا الجسم وتنظيم الذاكرة؛ إذ يقوم الدماغ خلالها بترسيخ المعلومات المكتسبة نهاراً والتخلص من السموم الأيضية. وقد أظهرت الدراسات أن الحرمان المزمن من النوم يضعف التركيز ويرفع احتمالية التوتر.",
            prompt: "معنى كلمة «ترسيخ» في سياق النص هو:",
            options: ["تثبيت", "تشتيت", "تأجيل", "إلغاء"],
            correctIndex: 0,
            explanation: "ترسيخ المعلومات أي تثبيتها وتقويتها في الذاكرة.",
            strategyTip: "عوّض كل خيار مكان الكلمة داخل الجملة لتتأكد من استقامة المعنى."
        ),
        TrainingQuestion(
            id: "qv_25",
            track: .qudurat,
            section: .verbal,
            topic: "المفردة الشاذة",
            difficulty: .standard,
            prompt: "اختر الكلمة الشاذة:",
            options: ["نحاس", "حديد", "فضة", "خشب"],
            correctIndex: 3,
            explanation: "النحاس والحديد والفضة معادن موصلة للكهرباء، أما الخشب فمادة غير معدنية عازلة.",
            strategyTip: "ابحث عن الفئة العلمية أو اللغوية الجامعة لثلاث كلمات."
        ),
        TrainingQuestion(
            id: "qv_26",
            track: .qudurat,
            section: .verbal,
            topic: "المفردة الشاذة",
            difficulty: .advanced,
            prompt: "اختر الكلمة المختلفة:",
            options: ["تفاح", "برتقال", "موز", "بطاطس"],
            correctIndex: 3,
            explanation: "التفاح والبرتقال والموز من الفواكه، بينما البطاطس من الخضروات (الدرنات).",
            strategyTip: "انتبه للتصنيف النباتي والغذائي السريع."
        ),
        TrainingQuestion(
            id: "qv_27",
            track: .qudurat,
            section: .verbal,
            topic: "التناظر اللفظي",
            difficulty: .standard,
            prompt: "منارة : مسجد",
            options: ["شراع : سفينة", "ورقة : قلم", "نافذة : شمس", "ملح : سكر"],
            correctIndex: 0,
            explanation: "العلاقة (جزء بارز ومميز للشيء): المنارة جزء مميز للمسجد كما أن الشراع جزء مميز للسفينة.",
            strategyTip: "تأكد من تشابه الوظيفة والشكل البنيوي في العلاقة."
        ),
        TrainingQuestion(
            id: "qv_28",
            track: .qudurat,
            section: .verbal,
            topic: "الربط المنطقي",
            difficulty: .standard,
            prompt: "«كل المبدعين مثابرون، وخالد مبدع». ما النتيجة المنطقية الصحيحة؟",
            options: [
                "خالد مثابر",
                "كل المثابرين مثل خالد",
                "خالد غير مثابر",
                "لا علاقة بين الإبداع والمثابرة"
            ],
            correctIndex: 0,
            explanation: "بما أن خالداً ينتمي إلى فئة المبدعين وجميعهم مثابرون، فحتماً خالد مثابر.",
            strategyTip: "لا تعكس القاعدة الكلية؛ (كل أ هو ب) لا تعني بالضرورة أن (كل ب هو أ)."
        ),
        TrainingQuestion(
            id: "qv_29",
            track: .qudurat,
            section: .verbal,
            topic: "إكمال الجمل",
            difficulty: .standard,
            prompt: "الوقت كالسيف إن لم تقطعه ........، فاحرص على ........ في الأعمال النافعة.",
            options: ["قطعك - استثماره", "سبقك - إضاعته", "تجاهلك - تأجيله", "أعانك - إهماله"],
            correctIndex: 0,
            explanation: "المثل العربي الشهير: الوقت كالسيف إن لم تقطعه قطعك، ويكتمل باستثماره في الأعمال النافعة.",
            strategyTip: "الأمثال والحكم العربية المأثورة تتكرر بصياغات قريبة في قياس."
        ),
        TrainingQuestion(
            id: "qv_30",
            track: .qudurat,
            section: .verbal,
            topic: "الخطأ السياقي",
            difficulty: .standard,
            prompt: "حدد الكلمة الخطأ سياقياً:\n«إنّ الاعتدال في الإنفاق يحفظ المال، بينما الإسراف فيه يضمن الوفرة والاستقرار المالي».",
            options: ["الاعتدال", "يحفظ", "يضمن", "المالي"],
            correctIndex: 2,
            explanation: "الإسراف يهدد الاستقرار المالي ويبدد المال، لا يضمن الوفرة.",
            strategyTip: "قارن أثر الاعتدال (يحفظ) بأثر الإسراف (يبدد/يهدد عكس يضمن)."
        )
    ]
}
