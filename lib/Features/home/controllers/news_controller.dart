import 'package:get/get.dart';
import '../models/news_model.dart';
import '../../../core/connection/dio_remote.dart';

class NewsController extends GetxController {
  var newsList = <NewsModel>[].obs;
  var filteredList = <NewsModel>[].obs;
  var isLoading = false.obs;

  var minMagnitude = 0.0.obs;
  var maxMagnitude = 9.5.obs; // Fixed upper limit

  @override
  void onInit() {
    super.onInit();
    fetchNews();
  }

  Future<void> fetchNews() async {
    try {
      isLoading.value = true;

      final response = await DioSingleton().dioInstance.get('/api/aware/news/');
      final List data = response.data;

      newsList.value = data.map((e) => NewsModel.fromJson(e)).toList();

      // Set min and max (respecting upper bound of 9.5)
      final mags = newsList.map((e) => e.mag).toList();
      final min = mags.reduce((a, b) => a < b ? a : b);
      final max = mags.reduce((a, b) => a > b ? a : b);
      minMagnitude.value = min;
      maxMagnitude.value = max > 9.5 ? 9.5 : max;

      filterNews();
    } catch (e) {
      print('Error fetching news: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void updateRange(double min, double max) {
    minMagnitude.value = min;
    maxMagnitude.value = max;
    filterNews();
  }

  void filterNews() {
    filteredList.value = newsList.where((news) {
      return news.mag >= minMagnitude.value && news.mag <= maxMagnitude.value;
    }).toList();
  }
}
