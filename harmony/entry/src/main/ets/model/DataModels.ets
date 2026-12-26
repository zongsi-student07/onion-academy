export class Subject {
  id: number;
  name: string;
  icon: ResourceStr;
  color: ResourceColor;
  courseCount: number;

  constructor(id: number, name: string, icon: ResourceStr, color: ResourceColor, courseCount: number) {
    this.id = id;
    this.name = name;
    this.icon = icon;
    this.color = color;
    this.courseCount = courseCount;
  }
}

export class Course {
  id: number;
  title: string;
  subject: string;
  thumbnail: ResourceStr;
  description: string;
  videoCount: number;
  duration: string;
  progress: number;
  chapterCount: number;

  constructor(id: number, title: string, subject: string, thumbnail: ResourceStr,
    description: string, videoCount: number, duration: string, progress: number, chapterCount: number) {
    this.id = id;
    this.title = title;
    this.subject = subject;
    this.thumbnail = thumbnail;
    this.description = description;
    this.videoCount = videoCount;
    this.duration = duration;
    this.progress = progress;
    this.chapterCount = chapterCount;
  }
}

export class Chapter {
  id: number;
  title: string;
  duration: string;
  isCompleted: boolean;
  videoUrl: string;

  constructor(id: number, title: string, duration: string, isCompleted: boolean, videoUrl: string) {
    this.id = id;
    this.title = title;
    this.duration = duration;
    this.isCompleted = isCompleted;
    this.videoUrl = videoUrl;
  }
}

export class Question {
  id: number;
  content: string;
  options: string[];
  correctIndex: number;
  explanation: string;

  constructor(id: number, content: string, options: string[], correctIndex: number, explanation: string) {
    this.id = id;
    this.content = content;
    this.options = options;
    this.correctIndex = correctIndex;
    this.explanation = explanation;
  }
}

export class UserStats {
  totalStudyTime: string;
  completedCourses: number;
  completedLessons: number;
  streakDays: number;

  constructor(totalStudyTime: string, completedCourses: number, completedLessons: number, streakDays: number) {
    this.totalStudyTime = totalStudyTime;
    this.completedCourses = completedCourses;
    this.completedLessons = completedLessons;
    this.streakDays = streakDays;
  }
}
