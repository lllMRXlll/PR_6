import '../models/car.dart';

/// Holds the in-memory collection of vehicles and exposes CRUD operations.
class CarController {
  CarController({List<Car>? initialCars})
      : _cars = List<Car>.from(initialCars ?? _generateSampleCars());

  final List<Car> _cars;

  List<Car> get allCars => List.unmodifiable(_cars);

  List<Car> carsByStatus(CarStatus status) =>
      _cars.where((car) => car.status == status).toList(growable: false);

  Car? findById(String id) {
    for (final car in _cars) {
      if (car.id == id) {
        return car;
      }
    }
    return null;
  }

  void addCar(Car car) {
    _cars.add(car);
  }

  void updateCar(String id, Car updated) {
    final index = _cars.indexWhere((car) => car.id == id);
    if (index == -1) {
      return;
    }
    _cars[index] = updated;
  }

  void removeCar(String id) {
    _cars.removeWhere((car) => car.id == id);
  }

  void toggleArchive(String id) {
    final car = findById(id);
    if (car == null) return;
    final nextStatus =
        car.status == CarStatus.archived ? CarStatus.active : CarStatus.archived;
    updateCar(id, car.copyWith(status: nextStatus));
  }

  static List<Car> _generateSampleCars() {
    return [
      Car(
        id: 'car-001',
        brand: 'Toyota',
        model: 'Camry',
        year: 2021,
        vin: '4T1K61AK4MU123456',
        mileage: 34200,
        status: CarStatus.active,
        owner: 'ООО «Альфа Логистик»',
        registrationDate: DateTime(2021, 3, 12),
        lastServiceDate: DateTime(2024, 8, 15),
        notes: 'Установлена система контроля давления шин, проведён антикор.',
      ),
      Car(
        id: 'car-002',
        brand: 'Hyundai',
        model: 'Santa Fe',
        year: 2019,
        vin: 'KMHS281CBSU765432',
        mileage: 68500,
        status: CarStatus.inService,
        owner: 'ИП Петров А.Н.',
        registrationDate: DateTime(2019, 10, 3),
        lastServiceDate: DateTime(2025, 1, 17),
        notes: 'На сервисе: замена передних стоек амортизаторов.',
      ),
      Car(
        id: 'car-003',
        brand: 'Volkswagen',
        model: 'Transporter T6',
        year: 2018,
        vin: 'WV1ZZZ7HZJH045612',
        mileage: 122400,
        status: CarStatus.active,
        owner: 'АО «Городские службы»',
        registrationDate: DateTime(2018, 5, 21),
        lastServiceDate: DateTime(2024, 12, 2),
        notes: 'Используется для доставки оборудования; установлен холодильный модуль.',
      ),
      Car(
        id: 'car-004',
        brand: 'Kia',
        model: 'Rio',
        year: 2020,
        vin: 'KNADC5123L6748392',
        mileage: 45780,
        status: CarStatus.active,
        owner: 'ООО «Сити Март»',
        registrationDate: DateTime(2020, 6, 9),
        lastServiceDate: DateTime(2024, 9, 10),
        notes: 'Плановая замена масла каждые 8 000 км. Комплект зимней резины в наличии.',
      ),
      Car(
        id: 'car-005',
        brand: 'Mercedes-Benz',
        model: 'Sprinter 316',
        year: 2017,
        vin: 'WD3PE8CD7HP652841',
        mileage: 198300,
        status: CarStatus.archived,
        owner: 'ООО «Логистик Про»',
        registrationDate: DateTime(2017, 2, 14),
        lastServiceDate: DateTime(2023, 11, 25),
        notes: 'Автомобиль списан в декабре 2024 года. Требуется капитальный ремонт двигателя.',
      ),
      Car(
        id: 'car-006',
        brand: 'Skoda',
        model: 'Octavia',
        year: 2022,
        vin: 'TMBJJ7NE5N0112234',
        mileage: 18540,
        status: CarStatus.active,
        owner: 'ООО «ТехИнжиниринг»',
        registrationDate: DateTime(2022, 4, 28),
        lastServiceDate: DateTime(2024, 10, 5),
        notes: 'На гарантии до апреля 2025 года. Проведён чип-тюнинг двигателя.',
      ),
    ];
  }
}
