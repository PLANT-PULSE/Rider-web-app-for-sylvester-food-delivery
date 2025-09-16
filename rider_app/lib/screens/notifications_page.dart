import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final List<_NotificationItem> notifications = [
    _NotificationItem(
      icon: Icons.notifications,
      iconColor: Colors.blue,
      title: 'New Order Request',
      subtitle: 'Order #3247 for \$10.25, 2.1km away',
      time: 'Now',
      dismissible: false,
    ),
    _NotificationItem(
      icon: Icons.attach_money,
      iconColor: Colors.green,
      title: 'Payment Received',
      subtitle: '\$12.80 for Order #3232 has been deposited',
      time: '45 minutes ago',
      dismissible: true,
    ),
    _NotificationItem(
      icon: Icons.star,
      iconColor: Colors.amber,
      title: 'New Rating',
      subtitle: 'Lisa Anderson gave you 5 stars for Order #3232',
      time: '3 hours ago',
      dismissible: true,
    ),
    _NotificationItem(
      icon: Icons.flash_on,
      iconColor: Colors.red,
      title: 'Peak Hours',
      subtitle: 'High demand expected between 6-9 PM today',
      time: '5 hours ago',
      dismissible: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Dismissible(
            key: Key(item.title),
            direction: item.dismissible ? DismissDirection.endToStart : DismissDirection.none,
            onDismissed: (direction) {
              setState(() {
                notifications.removeAt(index);
              });
            },
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Card(
              child: ListTile(
                leading: Icon(item.icon, color: item.iconColor),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(item.time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
                subtitle: Text(item.subtitle),
                trailing: item.dismissible
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          setState(() {
                            notifications.removeAt(index);
                          });
                        },
                      )
                    : null,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NotificationItem {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;
  final bool dismissible;

  _NotificationItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.dismissible,
  });
}
