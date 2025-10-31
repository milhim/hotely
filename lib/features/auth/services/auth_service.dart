import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/models/device_info_model.dart';
import 'package:hotely/core/services/api_service.dart';
import 'package:hotely/core/services/device_info_service.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/utils/api_constants.dart';
import 'package:hotely/core/utils/constants.dart';
import 'package:hotely/core/utils/logger.dart';
import 'package:hotely/features/auth/models/user_model.dart';

class AuthService {
  AuthService._internal();

  static final AuthService _instance = AuthService._internal();

  factory AuthService() => _instance;

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final ApiService _apiService = ApiService();

  User? get currentUser => _firebaseAuth.currentUser;

  Future<UserModel?> signInWithGoogle() async {
    //Get user data and cache it
    UserModel userModel = await _trySignInWithGoogle();
    //Get Device Info and cache it
    DeviceInfoModel? deviceInfo = await _getDeviceInfo();

    await _registerDevice(deviceInfo!);

    return userModel;
  }

  Future<DeviceInfoModel?> _getDeviceInfo() async {
    final deviceInfo = await DeviceInfoService.getDeviceInfo();
    if (deviceInfo != null) {
      await SharedPref.instance.setObject(K_DEVICE_INFO_KEY, deviceInfo.toJson());
    } else {
      throw AuthException(message: "Cannot Get Device Info, try again later!");
    }
    return deviceInfo;
  }

  Future<UserModel> _trySignInWithGoogle() async {
    final GoogleSignInAccount? gUser = await _googleSignIn.signIn(); //start sign in

    final GoogleSignInAuthentication gAuth = await gUser!.authentication; //get details

    final credentials = GoogleAuthProvider.credential(
      accessToken: gAuth.accessToken,
      idToken: gAuth.idToken,
    );

    final user = await _firebaseAuth.signInWithCredential(credentials);
    if (user.user == null) {
      throw AuthException(message: "Firebase login failed");
    }

    UserModel userModel = UserModel.fromFirebaseUser(user.user!);
    //cache user data
    await SharedPref.instance.setObject(K_USER_MODEL_KEY, userModel.toJson());
    return userModel;
  }

  Future<void> _registerDevice(DeviceInfoModel deviceInfo) async {
    final Map<String, dynamic> body = {
      "action": K_DEVICE_REGISTER_ACTION,
      "deviceRegister": deviceInfo.toJson(),
    };

    // Call API
    final response = await _apiService.post<Map<String, dynamic>>(
      data: body,
      fromJson: (json) {
        return json;
      },
    );
    String? visitorToken = response["visitorToken"];
    if (visitorToken == null) {
      throw AuthException(message: "Could not register the device, try again later!");
    }
    await SharedPref.instance.setString(K_VISITOR_TOKEN_KEY, response["visitorToken"]);
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
  }
}
