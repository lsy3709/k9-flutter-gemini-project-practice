class AppConstants {
  // Android Emulator에서 PC localhost 접근
  // static const String baseUrl = 'http://10.0.2.2:8080/api/ai';

// iOS Simulator 또는 Chrome에서 테스트할 때는 아래로 바꾼다.
// static const String baseUrl = 'http://localhost:8080/api/ai';

// 실제 폰에서 테스트할 때는 PC의 같은 Wi-Fi IP를 사용한다.
static const String baseUrl = 'http://10.100.201.87:8080/api/ai';
}