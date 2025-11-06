import 'package:inilabs/app_export.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final controller = Get.find<LoginController>();
  final userName = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    userName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
        ),
        actions: [
          IconButton(
            icon: Icon(
              context.isDark ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: () => Get.find<ThemeService>().switchTheme(),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
            child: Column(
              spacing: 18,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextFormField(
                  controller: userName,
                  decoration: const InputDecoration(
                    labelText: 'GitHub userName',
                  ),
                  validator: TextFieldValidator.required(context, "Please enter userName"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    if(_formKey.currentState!.validate()){
                      final username = userName.text.trim();
                      controller.loginUser(username);
                    }
                  },
                  child: Obx((){
                    if(controller.isLoading.value){
                      return Center(child: CircularProgressIndicator(),);
                    }

                    return const Text('Login With UserName');
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
