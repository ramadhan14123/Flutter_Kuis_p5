import 'package:flutter/material.dart';
import '../../models/tugas_2/student.dart';
import '../../widgets/tugas_2/student_card.dart';
import '../../widgets/modern_app_bar.dart';
import '../../utils/responsive_helper.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({Key? key}) : super(key: key);

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  final List<Student> students = [
    Student(
      id: 1,
      name: 'Mochamad Ramadhan Alfikri',
      nim: '20210001',
      program: 'Teknik Informatika',
      photoPath: 'assets/images/student1.JPG',
      email: 'ramadhanalfikri.general@gmail.com',
      phone: '+62 812-3456-7890',
    ),
    Student(
      id: 2,
      name: 'Ainul Trulala',
      nim: '20210002',
      program: 'Sistem Informasi',
      photoPath: 'assets/images/student2.JPG',
      email: 'ainul.trulala@gmail.com',
      phone: '+62 812-3456-7891',
    ),
    Student(
      id: 3,
      name: 'Agus Tampan Pemberani',
      nim: '20210003',
      program: 'Teknik Komputer',
      photoPath: 'assets/images/student3.JPG',
      email: 'agus.tampan@gmail.com',
      phone: '+62 812-3456-7892',
    ),
    Student(
      id: 4,
      name: 'Syafiq D. | D nya Dedy',
      nim: '20210004',
      program: 'Rekayasa Perangkat Lunak',
      photoPath: 'assets/images/student4.JPG',
      email: 'syafiq.d@gmail.com',
      phone: '+62 812-3456-7893',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final spacing = ResponsiveHelper.getSpacing(context);
    final isMobile = ResponsiveHelper.isMobile(context);
    final crossAxisCount = isMobile ? 2 : (ResponsiveHelper.isTablet(context) ? 3 : 4);

    return Scaffold(
      appBar: ModernAppBar(
        title: 'Tugas 2 - Profil Mahasiswa',
      ),
      body: Padding(
        padding: EdgeInsets.all(spacing),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.7,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
          ),
          itemCount: students.length,
          itemBuilder: (context, index) {
            return StudentCard(student: students[index]);
          },
        ),
      ),
    );
  }
}
