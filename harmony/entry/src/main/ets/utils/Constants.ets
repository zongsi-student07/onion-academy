import { Subject, Course, Chapter, Question, UserStats } from '../model/DataModels';

export class MockData {
  static subjects: Subject[] = [
    new Subject(1, $r('app.string.math'), '📐', $r('app.color.math_color'), 24),
    new Subject(2, $r('app.string.chinese'), '📖', $r('app.color.chinese_color'), 18),
    new Subject(3, $r('app.string.english'), '🔤', $r('app.color.english_color'), 20),
    new Subject(4, $r('app.string.physics'), '⚛️', $r('app.color.physics_color'), 15),
    new Subject(5, $r('app.string.chemistry'), '🧪', $r('app.color.chemistry_color'), 12),
    new Subject(6, $r('app.string.biology'), '🧬', $r('app.color.biology_color'), 10),
  ];

  static courses: Course[] = [
    new Course(1, '函数与极限基础', '数学', '', '掌握函数概念与极限运算方法', 12, '8h 30min', 35, 6),
    new Course(2, '导数与微分精讲', '数学', '', '深入理解导数定义与求导法则', 10, '6h 15min', 0, 5),
    new Course(3, '古诗词鉴赏大全', '语文', '', '品味经典诗词，提升文学素养', 15, '10h', 60, 8),
    new Course(4, '英语语法系统课', '英语', '', '从零构建完整英语语法体系', 20, '14h', 20, 10),
    new Course(5, '牛顿力学专题', '物理', '', '系统学习经典力学三大定律', 8, '5h 45min', 0, 4),
    new Course(6, '有机化学入门', '化学', '', '探索碳化合物的奇妙世界', 10, '7h 20min', 0, 5),
  ];

  static chapters: Chapter[] = [
    new Chapter(1, '1.1 函数的概念与性质', '45:00', true, 'video_1_1'),
    new Chapter(2, '1.2 极限的定义与计算', '50:00', true, 'video_1_2'),
    new Chapter(3, '1.3 极限运算法则', '42:00', false, 'video_1_3'),
    new Chapter(4, '1.4 两个重要极限', '38:00', false, 'video_1_4'),
    new Chapter(5, '1.5 函数的连续性', '40:00', false, 'video_1_5'),
    new Chapter(6, '章节综合练习', '30:00', false, 'exercise_1'),
  ];

  static questions: Question[] = [
    new Question(1, '函数 f(x) = x² 在 x = 2 处的导数是？',
      ['2', '4', '1', '0'], 1,
      '根据导数公式，f\'(x) = 2x，代入 x = 2 得 f\'(2) = 4'),
    new Question(2, 'lim(x→0) sin(x)/x 的值为？',
      ['0', '1', '∞', '不存在'], 1,
      '这是第一个重要极限，lim(x→0) sin(x)/x = 1'),
    new Question(3, '下列哪个不是基本初等函数？',
      ['幂函数', '指数函数', '分段函数', '对数函数'], 2,
      '基本初等函数包括幂函数、指数函数、对数函数、三角函数和反三角函数，分段函数不是基本初等函数'),
    new Question(4, '函数连续的条件不包括以下哪项？',
      ['极限存在', '函数值存在', '极限等于函数值', '导数存在'], 3,
      '函数在某点连续只需要满足：极限存在、函数值存在、极限等于函数值，不需要导数存在'),
  ];

  static userStats: UserStats = new UserStats('42h 30min', 3, 48, 7);
}
