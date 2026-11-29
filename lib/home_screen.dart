import 'package:flutter/material.dart';
import 'package:route_session1/category.dart';
import 'package:route_session1/category_widget.dart';
import 'package:route_session1/login_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'home_screen';
  List<Category> categoriesList = [];
  void addCategories() {
    for (int i = 0; i <= 100; ++i) {
      categoriesList.add(Category(title: 'Category num $i'));
    }
  }

  HomeScreen({super.key}) {
    addCategories();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(8),
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                // Navigator.pop(context);
                Navigator.popUntil(
                  context,
                  (route) => route.settings.name == LoginScreen.routeName,
                );
              },
              child: Text('Back'),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  //childAspectRatio: 1/1
                  // mainAxisExtent: 15,
                  // crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return CategoryWidget(title: categoriesList[index].title);
                },
              ),
            ),
          ],
        ),
        //
        //
        // ListView.builder(
        //   // TODO sparator بيفصل بين كل ويدجت والتانيه بحاجه معينه تكست مثلا او كونتينر وهكذا بقى
        //   itemBuilder: (context, index) {
        //     return CategoryWidget(title: categoriesList[index].title);
        //   },
        // ),

        // SingleChildScrollView(
        //   child: Column(
        //     crossAxisAlignment: CrossAxisAlignment.stretch,

        //     //children: categoriesList.map(mapToCategory).toList(), // TODO استخدمنا الفانكشن بدون اقواس لاني ببعت هنا ريفرنس على الفانكشن يعني بنابصي الفانكشن كابرميتر
        //     children: categoriesList
        //         .map(
        //           (Category category) => CategoryWidget(title: category.title),
        //         )
        //         .toList(), // we use anoyouns fun , arrow function or lamda expression

        //TODO
        //
        //   TitleWidget(
        //     title: "Available Hotels",
        //     radius: 16,
        //     paddingVertical: 16,
        //   ),
        //   Row(
        //     children: [
        //       CategoryWidget(),
        //       SizedBox(width: 8),
        //       CategoryWidget(),
        //     ],
        //   ),
        //   Row(
        //     children: [
        //       CategoryWidget(),
        //       SizedBox(width: 8),
        //       CategoryWidget(),
        //     ],
        //   ),
        //   Row(
        //     children: [
        //       CategoryWidget(),
        //       SizedBox(width: 8),
        //       CategoryWidget(),
        //     ],
        //   ),
        //  ],
      ),
    );
  }

  CategoryWidget mapToCategory(Category category) {
    return CategoryWidget(title: category.title);
  }
}

/*


 ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  // side:BorderSide()
                ),
                backgroundColor: Color.fromARGB(255, 2, 36, 3),
              ),
              onPressed: () {},
              child: Text(
                'Avilable Hotels',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

 */
/*   Expanded(
                  flex: 1,
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    width: 195,
                    height: 231,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage('images/cat.jpg'),
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                
                
                 */
