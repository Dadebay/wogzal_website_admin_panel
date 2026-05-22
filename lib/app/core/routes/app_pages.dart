import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/middleware/auth_middleware.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/features/admin/admin_shell.dart';
import 'package:sanly_sahypa/app/features/auth/login_view.dart';
import 'package:sanly_sahypa/app/features/website/website_view.dart';
import 'package:sanly_sahypa/app/features/website/pages/schedule_view.dart';
import 'package:sanly_sahypa/app/features/website/pages/passenger_travel_view.dart';
import 'package:sanly_sahypa/app/features/website/pages/logistics_view.dart';
import 'package:sanly_sahypa/app/features/website/pages/services_view.dart';
import 'package:sanly_sahypa/app/features/website/pages/news_view.dart';
import 'package:sanly_sahypa/app/features/ticket/ticket_results_view.dart';
import 'package:sanly_sahypa/app/features/ticket/ticket_booking_view.dart';
import 'package:sanly_sahypa/app/features/ticket/ticket_done_view.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.website,
      page: () => const WebsiteView(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRoutes.admin,
      page: () => const AdminShell(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.schedule,
      page: () => const ScheduleView(),
    ),
    GetPage(
      name: AppRoutes.passengerTravel,
      page: () => const PassengerTravelView(),
    ),
    GetPage(
      name: AppRoutes.logistics,
      page: () => const LogisticsView(),
    ),
    GetPage(
      name: AppRoutes.services,
      page: () => const ServicesView(),
    ),
    GetPage(
      name: AppRoutes.news,
      page: () => const NewsView(),
    ),
    GetPage(
      name: AppRoutes.ticketResults,
      page: () => const TicketResultsView(),
    ),
    GetPage(
      name: AppRoutes.ticketBooking,
      page: () => const TicketBookingView(),
    ),
    GetPage(
      name: AppRoutes.ticketDone,
      page: () => const TicketDoneView(),
    ),
  ];
}
