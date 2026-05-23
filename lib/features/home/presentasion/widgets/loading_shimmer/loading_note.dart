import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/constants/constant.dart';


class LoadingNote extends StatelessWidget {
  const LoadingNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColorNeutral.neutral5,
      highlightColor: AppColorNeutral.neutral2,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.78,
        width: MediaQuery.of(context).size.width,
        child: ListView.builder(
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.21,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(16.0),
              ),
              padding: const EdgeInsets.all(10.0),
              margin: EdgeInsets.all(16),
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 15),
                          height: 50,
                          width: 50,
                          color: Colors.amber,
                        ),
                        Container(
                          height: 20,
                          width: 50,
                          color: Colors.amber,
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(
                    width: 5,
                    color: Colors.grey.shade400,
                    thickness: 1.5,
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(bottom: 15),
                                  height: 20,
                                  width: 50,
                                  color: Colors.amber,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(4.0),
                                  decoration: BoxDecoration(
                                    color: AppColorRed.red2,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Text(
                                    "0%",
                                    style: AppFont.regular14
                                        .copyWith(color: AppColorRed.red8),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8.0),
                            Container(
                              margin: EdgeInsets.only(bottom: 15),
                              height: 20,
                              width: 100,
                              color: Colors.amber,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                ClipOval(
                                  child: SizedBox(
                                    height: 20,
                                    width: 50,
                                  ),
                                ),
                                SizedBox(width: 8.0),
                                SizedBox(
                                  height: 20,
                                  width: 50,
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.all(4.0),
                              decoration: BoxDecoration(
                                color: Colors.red[100],
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: const SizedBox(
                                height: 20,
                                width: 50,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
