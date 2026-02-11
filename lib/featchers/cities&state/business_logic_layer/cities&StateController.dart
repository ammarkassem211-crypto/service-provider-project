import 'package:get/get.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/StateModel.dart' show StateModel;
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';
import 'package:service_provider/featchers/cities&state/data_layer/servese/services.dart';

class CitiesStateController extends GetxController {
  final Services servicesApi = Services();

  final RxList<StateModel> states = <StateModel>[].obs;
  final RxList<CityModel> cities = <CityModel>[].obs;

  final Rx<StateModel?> selectedState = Rx<StateModel?>(null);
  final Rx<CityModel?> selectedCity = Rx<CityModel?>(null);

  Future<void> loadStates() async {
    try {
      final result = await servicesApi.fetchState();
      states.assignAll(result);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> loadCitiesByState(int stateId) async {
    try {
      cities.clear();
      selectedCity.value = null;

      final result =
          await servicesApi.fetchCities(state_id: stateId);

      cities.assignAll(result);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void onStateSelected(StateModel? state) {
    if (state == null) return;

    selectedState.value = state;
    loadCitiesByState(state.id);
  }

  void onCitySelected(CityModel? city) {
    selectedCity.value = city;
  }

  @override
  void onInit() {
    super.onInit();
    loadStates();
  }
}
