/* 洋葱学园 OnionAcademy · 网页预览版数据
 * 原始数据来自 HarmonyOS 原型 harmony/entry/src/main/ets/utils/Constants.ets。
 * 为了网页演示效果，给每门课程补充了章节列表、适合人群；其余内容保持一致。
 * 改版时优先修改这个文件，保存后刷新页面即可看到效果。
 */
window.ONION_DATA = {
  subjects: [
    { id: 1, name: '数学', icon: '📐', color: '#FF6B35', courseCount: 24 },
    { id: 2, name: '语文', icon: '📖', color: '#1D4ED8', courseCount: 18 },
    { id: 3, name: '英语', icon: '🔤', color: '#7C3AED', courseCount: 20 },
    { id: 4, name: '物理', icon: '⚛️', color: '#059669', courseCount: 15 },
    { id: 5, name: '化学', icon: '🧪', color: '#D97706', courseCount: 12 },
    { id: 6, name: '生物', icon: '🧬', color: '#DC2626', courseCount: 10 }
  ],

  courses: [
    {
      id: 1,
      title: '函数与极限基础',
      subject: '数学',
      subjectId: 1,
      description: '掌握函数概念与极限运算方法',
      videoCount: 12,
      duration: '8h 30min',
      progress: 35,
      chapterCount: 6,
      audience: '初高中学生、备考学生、数学爱好者'
    },
    {
      id: 2,
      title: '导数与微分精讲',
      subject: '数学',
      subjectId: 1,
      description: '深入理解导数定义与求导法则',
      videoCount: 10,
      duration: '6h 15min',
      progress: 0,
      chapterCount: 6,
      audience: '高中生、大学生、数学爱好者'
    },
    {
      id: 3,
      title: '古诗词鉴赏大全',
      subject: '语文',
      subjectId: 2,
      description: '品味经典诗词，提升文学素养',
      videoCount: 15,
      duration: '10h',
      progress: 60,
      chapterCount: 6,
      audience: '初高中学生、古诗文爱好者'
    },
    {
      id: 4,
      title: '英语语法系统课',
      subject: '英语',
      subjectId: 3,
      description: '从零构建完整英语语法体系',
      videoCount: 20,
      duration: '14h',
      progress: 20,
      chapterCount: 6,
      audience: '初高中学生、英语学习者'
    },
    {
      id: 5,
      title: '牛顿力学专题',
      subject: '物理',
      subjectId: 4,
      description: '系统学习经典力学三大定律',
      videoCount: 8,
      duration: '5h 45min',
      progress: 0,
      chapterCount: 6,
      audience: '初高中学生、物理竞赛入门者'
    },
    {
      id: 6,
      title: '有机化学入门',
      subject: '化学',
      subjectId: 5,
      description: '探索碳化合物的奇妙世界',
      videoCount: 10,
      duration: '7h 20min',
      progress: 0,
      chapterCount: 6,
      audience: '高中生、化学爱好者'
    }
  ],

  chapters: {
    1: [
      { title: '1.1 函数的概念与性质', duration: '45:00', completed: true },
      { title: '1.2 极限的定义与计算', duration: '50:00', completed: true },
      { title: '1.3 极限运算法则', duration: '42:00', completed: false },
      { title: '1.4 两个重要极限', duration: '38:00', completed: false },
      { title: '1.5 函数的连续性', duration: '40:00', completed: false },
      { title: '章节综合练习', duration: '30:00', completed: false }
    ],
    2: [
      { title: '2.1 导数的定义与几何意义', duration: '38:00', completed: false },
      { title: '2.2 基本求导公式', duration: '42:00', completed: false },
      { title: '2.3 复合函数求导法则', duration: '40:00', completed: false },
      { title: '2.4 隐函数与参数方程求导', duration: '36:00', completed: false },
      { title: '2.5 高阶导数与微分', duration: '33:00', completed: false },
      { title: '章节综合练习', duration: '28:00', completed: false }
    ],
    3: [
      { title: '3.1 诗经与楚辞', duration: '48:00', completed: true },
      { title: '3.2 唐诗的气象', duration: '52:00', completed: true },
      { title: '3.3 宋词的婉约与豪放', duration: '46:00', completed: true },
      { title: '3.4 元曲与明清诗歌', duration: '40:00', completed: false },
      { title: '3.5 意象与手法', duration: '44:00', completed: false },
      { title: '章节综合练习', duration: '32:00', completed: false }
    ],
    4: [
      { title: '4.1 名词、代词与冠词', duration: '46:00', completed: true },
      { title: '4.2 时态与语态', duration: '50:00', completed: false },
      { title: '4.3 非谓语动词', duration: '42:00', completed: false },
      { title: '4.4 定语从句', duration: '38:00', completed: false },
      { title: '4.5 状语从句与虚拟语气', duration: '44:00', completed: false },
      { title: '章节综合练习', duration: '30:00', completed: false }
    ],
    5: [
      { title: '5.1 运动的描述', duration: '40:00', completed: false },
      { title: '5.2 牛顿第一定律', duration: '36:00', completed: false },
      { title: '5.3 牛顿第二定律', duration: '44:00', completed: false },
      { title: '5.4 牛顿第三定律', duration: '38:00', completed: false },
      { title: '5.5 受力分析与综合应用', duration: '42:00', completed: false },
      { title: '章节综合练习', duration: '26:00', completed: false }
    ],
    6: [
      { title: '6.1 有机物的分类与命名', duration: '42:00', completed: false },
      { title: '6.2 烷烃与卤代烃', duration: '38:00', completed: false },
      { title: '6.3 烯烃与炔烃', duration: '40:00', completed: false },
      { title: '6.4 醇、酚、醚', duration: '36:00', completed: false },
      { title: '6.5 醛、酮、羧酸', duration: '44:00', completed: false },
      { title: '章节综合练习', duration: '30:00', completed: false }
    ]
  },

  questions: [
    {
      id: 1,
      content: '函数 f(x) = x² 在 x = 2 处的导数是？',
      options: ['2', '4', '1', '0'],
      correctIndex: 1,
      explanation: "根据导数公式，f'(x) = 2x，代入 x = 2 得 f'(2) = 4"
    },
    {
      id: 2,
      content: 'lim(x→0) sin(x)/x 的值为？',
      options: ['0', '1', '∞', '不存在'],
      correctIndex: 1,
      explanation: '这是第一个重要极限，lim(x→0) sin(x)/x = 1'
    },
    {
      id: 3,
      content: '下列哪个不是基本初等函数？',
      options: ['幂函数', '指数函数', '分段函数', '对数函数'],
      correctIndex: 2,
      explanation: '基本初等函数包括幂函数、指数函数、对数函数、三角函数和反三角函数，分段函数不是基本初等函数'
    },
    {
      id: 4,
      content: '函数连续的条件不包括以下哪项？',
      options: ['极限存在', '函数值存在', '极限等于函数值', '导数存在'],
      correctIndex: 3,
      explanation: '函数在某点连续只需要满足：极限存在、函数值存在、极限等于函数值，不需要导数存在'
    }
  ],

  userStats: {
    name: '努力学习的小明',
    totalStudyTime: '42h 30min',
    completedCourses: 3,
    completedLessons: 48,
    streakDays: 7
  }
};
