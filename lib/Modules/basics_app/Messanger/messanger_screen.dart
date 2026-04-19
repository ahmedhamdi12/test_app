import 'package:flutter/material.dart';

class MessangerScreen extends StatelessWidget {
  const MessangerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 20.0),
        title: Row(
          children: [
            CircleAvatar(
              radius: 20.0,
              backgroundImage: NetworkImage(
                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
              ),
            ),
            SizedBox(width: 15.0),
            Text(
              'chats',
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        actions: [
          CircleAvatar(
            radius: 15.0,
            backgroundColor: Colors.blue,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.camera_alt),
              padding: EdgeInsets.all(5.0),
              color: Colors.white,
              iconSize: 15.0,
            ),
          ),
          SizedBox(width: 5.0),
          CircleAvatar(
            radius: 15.0,
            backgroundColor: Colors.blue,
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.edit),
              padding: EdgeInsets.all(5.0),
              color: Colors.white,
              iconSize: 15.0,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                color: Colors.grey[300],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Icon(Icons.search),
                    SizedBox(width: 15.0),
                    Text('search'),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.0),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  Column(
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: NetworkImage(
                              'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: 3.0,
                              end: 3.0,
                            ),

                            child: CircleAvatar(
                              radius: 8.0,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 5.0),
                      Container(
                        width: 60.0,
                        child: Text(
                          'mohamed ahmed',
                          style: TextStyle(fontSize: 14.0),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.0),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0,),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Stack(
                          alignment: AlignmentDirectional.bottomEnd,
                          children: [
                            CircleAvatar(
                              radius: 30.0,
                              backgroundImage: NetworkImage(
                                'https://images.hellomagazine.com/horizon/landscape/59927a93ca6b-kate-middleton-t.jpg?tx=c_limit,w_960',
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                bottom: 3.0,
                                end: 3.0,
                              ),
                            
                              child: CircleAvatar(
                                radius: 8.0,
                                backgroundColor: Colors.green,
                              ),
                            ),
                          ],
                        ),
                            
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'mohamed ahmed',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.0),
                              Container(
                                width: 200.0,
                                child: Text(
                                  'hello my name is mohamed ahmed how are you ?',
                                  style: TextStyle(fontSize: 14.0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5.0),
                        Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            vertical: 5.0,
                            horizontal: 5.0,
                          ),
                          child: CircleAvatar(
                            radius: 3.0,
                            backgroundColor: Colors.blue,
                          ),
                        ),
                            
                        SizedBox(width: 2.0),
                        Text('03:00 am'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




