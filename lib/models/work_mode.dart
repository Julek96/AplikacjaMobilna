class WorkMode {
  final String id;
  final String name;
  final String description;
  final int focusMinutes;
  final int breakMinutes;
  final String icon;

  const WorkMode({required this.id, required this.name, required this.description, required this.focusMinutes, required this.breakMinutes, required this.icon});

}

const workModes = <WorkMode>[
  WorkMode(id: 'pomodoro', name: 'Pomodoro', description: '25 minutes of work + 5 minutes break', focusMinutes: 25, breakMinutes: 5, icon: '🍅'),
  WorkMode(id: 'deep_focus', name: 'Deep Focus', description: '50 minutes of work + 10 minutes break', focusMinutes: 50, breakMinutes: 10, icon: '🧠'),
  WorkMode(id: 'flow', name: 'Flow Mode', description: '90 minutes of work + 15 minutes break', focusMinutes: 90, breakMinutes: 15, icon: '🌊'),
  WorkMode(id: 'sprint', name: 'Sprint', description: '15 minutes of work + 3 minutes break', focusMinutes: 15, breakMinutes: 3, icon: '⚡')
];