class NoticeFormScreen extends StatefulWidget {
  final int userId;

  const NoticeFormScreen({
    super.key,
    required this.userId,
  });

  @override
  State<NoticeFormScreen> createState() =>
      _NoticeFormScreenState();
}
