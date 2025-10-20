class RequestModel {
  RequestModel({
    required this.id,
    required this.location,
    required this.date,
    required this.time,
    required this.status,
    required this.totalPrice,
    required this.services,
  });

  final String id;
  final String location;
  final String date;
  final String time;
  final String status;
  final String totalPrice;
  final List<String> services;
}

List<RequestModel> requests = [
  RequestModel(
    id: '#102568',
    location:
        '5869 شارع ابي معالي النقاش حي العليا الرياض- المملكة العربية السعودية',
    date: '10 Aug',
    time: '10:55 AM',
    status: 'في انتظار التسعير',
    totalPrice: '1000 SAR',
    services: ['Service 1', 'Service 2', 'Service 3'],
  ),
  RequestModel(
    id: '#102568',
    location:
        '5869 شارع ابي معالي النقاش حي العليا الرياض- المملكة العربية السعودية',
    date: '10 Aug',
    time: '10:55 AM',
    status: 'في انتظار التسعير',
    totalPrice: '1000 SAR',
    services: ['Service 1', 'Service 2', 'Service 3'],
  ),
  RequestModel(
    id: '#102568',
    location:
        '5869 شارع ابي معالي النقاش حي العليا الرياض- المملكة العربية السعودية',
    date: '10 Aug',
    time: '10:55 AM',
    status: 'تمت العملية بنجاح',
    totalPrice: '1000 SAR',
    services: ['Service 1', 'Service 2', 'Service 3'],
  ),
  RequestModel(
    id: '#102568',
    location:
        '5869 شارع ابي معالي النقاش حي العليا الرياض- المملكة العربية السعودية',
    date: '10 Aug',
    time: '10:55 AM',
    status: 'في انتظار التسعير',
    totalPrice: '1000 SAR',
    services: ['Service 1', 'Service 2', 'Service 3'],
  ),
  RequestModel(
    id: '#102568',
    location:
        '5869 شارع ابي معالي النقاش حي العليا الرياض- المملكة العربية السعودية',
    date: '10 Aug',
    time: '10:55 AM',
    status: 'تم الالغاء',
    totalPrice: '1000 SAR',
    services: ['Service 1', 'Service 2', 'Service 3'],
  ),
  RequestModel(
    id: '#102568',
    location:
        '5869 شارع ابي معالي النقاش حي العليا الرياض- المملكة العربية السعودية',
    date: '10 Aug',
    time: '10:55 AM',
    status: 'تم الالغاء',
    totalPrice: '1000 SAR',
    services: ['Service 1', 'Service 2', 'Service 3'],
  ),
];
