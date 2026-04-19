import 'package:flutter/material.dart';
import 'package:test_app/shared/cubit/cubit.dart';
import 'package:test_app/Modules/news_app/WebView/web_view.dart';




Widget defaultButton({
  double width = double.infinity,
  Color background = Colors.blue,
  bool isUpperCase = true,
  double radius = 3.0,
  required Function() function,
  required String text,
}) =>
    Container(
      width: width,
      height: 50.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          radius,
        ),
        color: background,
      ),
      child: MaterialButton(
        onPressed: function,
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      
    );


Widget defaultFormField({
  required TextEditingController controller,
  required TextInputType keyboardType,
  required String? Function(String?) validator,
  required String label,
  IconData? prefixIcon,
  IconData? suffix,
  Function()? suffixPressed,
  Function(String)? onSubmit,
  Function(String)? onChange,
  Function()? onTap,
  bool obscureText = false,
}) => TextFormField(
  controller: controller,
  keyboardType: keyboardType,
  validator: validator,
  obscureText: obscureText,
  onTap: onTap,
  decoration: InputDecoration(
    labelText: label,
    prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
    suffixIcon: suffix !=null
    ? IconButton(onPressed: suffixPressed, icon: Icon(suffix))
    :null,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
  ),
  onChanged: onChange,
  onFieldSubmitted: onSubmit,
);

Widget buildItemTask(Map model, context) => Dismissible(
  key: Key(model['id'].toString()),
  child: Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      children: [
        CircleAvatar(
          radius: 50.0,
          backgroundColor: Colors.blue,
          child: Text(
            '${model['time']}',
            style: TextStyle(color: Colors.white, fontSize: 20.0),
          ),
        ),
        SizedBox(width: 20.0),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${model['title']}',
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.0),
              Text('${model['date']}', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        SizedBox(width: 20.0),
        IconButton(
          onPressed: () {
            AppCubit.get(
              context,
            ).updateDatabase(status: 'done', id: model['id']);
          },
          icon: Icon(Icons.check_box, color: Colors.green),
        ),
        IconButton(
          onPressed: () {
            AppCubit.get(
              context,
            ).updateDatabase(status: 'archive', id: model['id']);
          },
          icon: Icon(Icons.archive, color: Colors.black45),
        ),
      ],
    ),
  ),
  onDismissed: (direction) {
    AppCubit.get(context).deleteFromDatabase(id: model['id']);
  },
  background: Container(
    color: Colors.red,
    child: Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.only(right: 20.0),
        child: Icon(Icons.delete, color: Colors.white),
      ),
    ),
  ),
  secondaryBackground: Container(
    color: Colors.red,
    child: Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 20.0),
        child: Icon(Icons.delete, color: Colors.white),
      ),
    ),
  ),
);

Widget itemArticleBuilder(article, context) => InkWell(
  onTap: () {
    final url = article['url'];
    if (url != null && url is String && url.isNotEmpty) {
      navigateto(context, WebViewScreen(url: url));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid or missing article URL')),
      );
    }
  },
  child: Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      children: [
        Container(
          width: 120.0,
          height: 120.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            image: DecorationImage(
              image: NetworkImage('${article['urlToImage']}'),
              fit: BoxFit.cover,
            ),
          ),
        ),

        SizedBox(width: 20.0),
        Expanded(
          child: Container(
            height: 120.0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Text(
                    '${article['title']}',
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Spacer(),
                Text(
                  '${article['publishedAt']}',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  ),
);

void navigateto(BuildContext context, Widget screen) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
}

void navigatetonotreturn(BuildContext context, Widget screen) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => screen),
  );
}
