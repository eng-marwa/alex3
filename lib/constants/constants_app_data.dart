import 'package:alex3/model/course.dart';
import 'package:alex3/model/employee.dart';

final List<Employee> employees = [
  Employee(
    name: 'Alice Johnson',
    position: 'Software Engineer',
    department: 'Development',
    email: 'alice.johnson@example.com',
    imageUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
  ),
  Employee(
    name: 'Bob Smith',
    position: 'Product Manager',
    department: 'Product',
    phoneNumber: '555-0102',
  ),
  Employee(
    name: 'Carol Lee',
    position: 'UX Designer',
    department: 'Design',
    email: 'carol.lee@example.com',
    phoneNumber: '555-0103',
  ),
  Employee(
    name: 'David Kim',
    position: 'QA Engineer',
    department: 'Quality Assurance',
    imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
  ),
  Employee(
    name: 'Eva Brown',
    position: 'HR Specialist',
    department: 'Human Resources',
    email: 'eva.brown@example.com',
    phoneNumber: '555-0105',
    imageUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
  ),
  Employee(
    name: 'Frank Green',
    position: 'DevOps Engineer',
    department: 'Operations',
    email: 'frank.green@example.com',
    phoneNumber: '555-0106',
    imageUrl: 'https://randomuser.me/api/portraits/men/15.jpg',
  ),
  Employee(
    name: 'Grace Miller',
    position: 'Marketing Lead',
    department: 'Marketing',
  ),
  Employee(
    name: 'Henry Wilson',
    position: 'Data Scientist',
    department: 'Analytics',
    email: 'henry.wilson@example.com',
  ),
  Employee(
    name: 'Ivy Chen',
    position: 'Support Engineer',
    department: 'Support',
    email: 'ivy.chen@example.com',
    phoneNumber: '555-0109',
    imageUrl: 'https://randomuser.me/api/portraits/women/21.jpg',
  ),
  Employee(
    name: 'Jack White',
    position: 'Finance Analyst',
    department: 'Finance',
    email: 'jack.white@example.com',
    phoneNumber: '555-0110',
    imageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
  ),
];

final List<Course> courses = [
  Course(
    name: 'Flutter Basics',
    description: 'Introduction to Flutter framework.',
    price: 49.99,
    duration: 10,
  ),
  Course(
    name: 'Advanced Dart',
    description: 'Deep dive into Dart programming.',
    price: 59.99,
    duration: 12,
  ),
  Course(
    name: 'Java Fundamentals',
    description: 'Core Java concepts and syntax.',
    price: 39.99,
    duration: 8,
  ),
  Course(
    name: 'Kotlin for Android',
    description: 'Building Android apps with Kotlin.',
    price: 69.99,
    duration: 15,
  ),
  Course(
    name: 'Python for Data Science',
    description: 'Data analysis using Python.',
    price: 79.99,
    duration: 20,
  ),
  Course(
    name: 'Machine Learning',
    description: 'Intro to ML algorithms.',
    price: 99.99,
    duration: 25,
  ),
  Course(
    name: 'Web Development',
    description: 'Full stack web development.',
    price: 89.99,
    duration: 18,
  ),
  Course(
    name: 'React Native',
    description: 'Cross-platform mobile apps.',
    price: 74.99,
    duration: 14,
  ),
  Course(
    name: 'Database Design',
    description: 'Relational database concepts.',
    price: 44.99,
    duration: 9,
  ),
  Course(
    name: 'Cloud Computing',
    description: 'Cloud services and deployment.',
    price: 109.99,
    duration: 22,
  ),
];
