"use strict";

/* =====================================
   LINGO QUEST
   GRAMMAR LEARNING DATABASE
   Version 1.5.0
===================================== */

window.LQ_GRAMMAR = {

  version: "1.5.0",

  categories: [

    {
      id: "foundations",
      title: "پایه زبان انگلیسی",
      level: "A1",

      branches: [

        {
          id: "alphabet",
          title: "حروف الفبای انگلیسی",
          lesson: {
            explanation: "زبان انگلیسی ۲۶ حرف دارد. هر حرف شکل بزرگ و کوچک دارد. حروف صدادار اصلی عبارت‌اند از A, E, I, O, U.",
            rules: [
              "حروف بزرگ در ابتدای جمله استفاده می‌شوند.",
              "نام اشخاص و مکان‌ها با حرف بزرگ آغاز می‌شود.",
              "حروف کوچک در بیشتر کلمات استفاده می‌شوند."
            ],
            examples: [
              { en: "Apple", fa: "سیب" },
              { en: "London", fa: "لندن" },
              { en: "My name is Ali.", fa: "نام من علی است." }
            ]
          },
          questions: [
            {
              q: "How many letters are there in the English alphabet?",
              options: ["24", "25", "26", "28"],
              answer: 2,
              explanation: "الفبای انگلیسی ۲۶ حرف دارد."
            },
            {
              q: "Which one is a vowel?",
              options: ["B", "T", "E", "K"],
              answer: 2,
              explanation: "حرف E یکی از پنج حرف صدادار اصلی است."
            }
          ]
        },

        {
          id: "pronouns",
          title: "ضمیرهای شخصی",
          lesson: {
            explanation: "ضمیر شخصی به جای اسم شخص یا چیز استفاده می‌شود تا از تکرار اسم جلوگیری کند.",
            rules: [
              "I برای من",
              "You برای تو یا شما",
              "He برای مرد",
              "She برای زن",
              "It برای شیء یا حیوان در کاربردهای معمول",
              "We برای ما",
              "They برای آنها"
            ],
            examples: [
              { en: "Ali is a student. He is clever.", fa: "علی دانش‌آموز است. او باهوش است." },
              { en: "Sara is happy. She is smiling.", fa: "سارا خوشحال است. او لبخند می‌زند." },
              { en: "They are friends.", fa: "آنها دوست هستند." }
            ]
          },
          questions: [
            {
              q: "Sara is my sister. ___ is kind.",
              options: ["He", "She", "It", "They"],
              answer: 1,
              explanation: "برای Sara از ضمیر She استفاده می‌کنیم."
            },
            {
              q: "Ali and Reza are students. ___ are students.",
              options: ["He", "We", "They", "It"],
              answer: 2,
              explanation: "برای دو یا چند نفر از They استفاده می‌شود."
            }
          ]
        },

        {
          id: "be-verb",
          title: "فعل Be در زمان حال",
          lesson: {
            explanation: "فعل Be در زمان حال به سه شکل am، is و are ظاهر می‌شود.",
            rules: [
              "I am",
              "He / She / It is",
              "You / We / They are",
              "منفی با افزودن not ساخته می‌شود.",
              "برای سؤال، فعل Be به ابتدای جمله می‌آید."
            ],
            examples: [
              { en: "I am a student.", fa: "من دانش‌آموز هستم." },
              { en: "She is not tired.", fa: "او خسته نیست." },
              { en: "Are they ready?", fa: "آیا آنها آماده‌اند؟" }
            ]
          },
          questions: [
            {
              q: "She ___ my teacher.",
              options: ["am", "are", "is", "be"],
              answer: 2,
              explanation: "برای She از is استفاده می‌کنیم."
            },
            {
              q: "___ you ready?",
              options: ["Am", "Is", "Are", "Be"],
              answer: 2,
              explanation: "برای You از Are استفاده می‌شود."
            }
          ]
        },

        {
          id: "articles",
          title: "حروف تعریف A و An و The",
          lesson: {
            explanation: "A و An برای اسم مفرد قابل شمارش و معمولاً نامشخص استفاده می‌شوند. The برای اسم مشخص به کار می‌رود.",
            rules: [
              "A پیش از صدای همخوان می‌آید.",
              "An پیش از صدای واکه می‌آید.",
              "The برای اسم مشخص یا شناخته‌شده استفاده می‌شود.",
              "انتخاب A یا An بر اساس صداست، نه صرفاً حرف اول."
            ],
            examples: [
              { en: "A book", fa: "یک کتاب" },
              { en: "An apple", fa: "یک سیب" },
              { en: "The sun", fa: "خورشید" },
              { en: "An hour", fa: "یک ساعت؛ چون h تلفظ نمی‌شود." }
            ]
          },
          questions: [
            {
              q: "I have ___ umbrella.",
              options: ["a", "an", "the", "no article"],
              answer: 1,
              explanation: "Umbrella با صدای واکه شروع می‌شود."
            },
            {
              q: "She is ___ doctor.",
              options: ["a", "an", "the", "are"],
              answer: 0,
              explanation: "Doctor با صدای همخوان شروع می‌شود."
            }
          ]
        },

        {
          id: "plural-nouns",
          title: "اسم‌های جمع",
          lesson: {
            explanation: "برای تبدیل بسیاری از اسم‌های مفرد به جمع، s یا es اضافه می‌کنیم؛ اما بعضی اسم‌ها شکل بی‌قاعده دارند.",
            rules: [
              "Book → Books",
              "Bus → Buses",
              "Box → Boxes",
              "Child → Children",
              "Man → Men",
              "بعضی اسم‌ها در مفرد و جمع یکسان‌اند؛ مانند Sheep."
            ],
            examples: [
              { en: "Two books", fa: "دو کتاب" },
              { en: "Three children", fa: "سه کودک" },
              { en: "Many buses", fa: "اتوبوس‌های زیاد" }
            ]
          },
          questions: [
            {
              q: "What is the plural of child?",
              options: ["Childs", "Childes", "Children", "Childrens"],
              answer: 2,
              explanation: "Children جمع بی‌قاعده Child است."
            },
            {
              q: "There are three ___.",
              options: ["box", "boxs", "boxes", "boxies"],
              answer: 2,
              explanation: "برای Box در این حالت es اضافه می‌شود."
            }
          ]
        }

      ]
    }

  ]

};

/* =====================================
   DATA VALIDATION
===================================== */

window.LQ_GRAMMAR.getAllBranches = function () {
  return this.categories.flatMap(category =>
    category.branches
  );
};

window.LQ_GRAMMAR.getBranch = function (id) {
  return this.getAllBranches().find(
    branch => branch.id === id
  ) || null;
};

window.LQ_GRAMMAR.getCategory = function (id) {
  return this.categories.find(
    category => category.id === id
  ) || null;
};

window.LQ_GRAMMAR.validate = function () {
  const branches = this.getAllBranches();

  return {
    categories: this.categories.length,
    branches: branches.length,
    questions: branches.reduce(
      (total, branch) =>
        total + branch.questions.length,
      0
    ),
    valid: branches.every(branch =>
      branch.id &&
      branch.title &&
      branch.lesson &&
      branch.questions.length > 0
    )
  };
};
