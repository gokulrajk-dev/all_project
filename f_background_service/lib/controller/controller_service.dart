import 'package:f_background_service/service/foreground_service/foreground_service.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class counter_controller extends GetxController{
  var counter=0.obs;
  var user_number =0.obs;

  @override
  void onInit() {
    get_counter();
    get_counter_from_foreground();
    super.onInit();
  }

  void get_counter() async{
    SharedPreferences perf = await SharedPreferences.getInstance();
    counter.value= perf.getInt('counter')?? 0;
    user_number.value=perf.getInt('user_number')??0;
  }

  void set_counter() async{
    SharedPreferences perf = await SharedPreferences.getInstance();
    await perf.setInt('user_number', user_number.value);
  }


  void get_counter_from_foreground(){
    Foreground_Service.service.on("update").listen((data) {
      counter.value = data!["count"];
    });
    Foreground_Service.service.on("timers").listen((data) {
      user_number.value = data!["timere"];
    });

  }


}