import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CompanyCard extends StatelessWidget {
  final String companyName;
  final String towType;
  final String coverage;
  final double price;
  final double rating;
  final String imagePath;
  final VoidCallback onTap;

  const CompanyCard({
    super.key,
    required this.companyName,
    required this.towType,
    required this.coverage,
    required this.price,
    required this.rating,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 170,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              /// الكارد نفسه
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding:
                      const EdgeInsets.fromLTRB(200, 10, 10, 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.12),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            companyName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            towType,
                            style: const TextStyle(
                              color: AppColors.textSub,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  size: 14,
                                  color: AppColors.primary),
                              const SizedBox(width: 4),
                              Text(
                                rating.toString(),
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12),
                              ),
                              const SizedBox(width: 12),
                              const Icon(Icons.location_on,
                                  size: 14,
                                  color: Colors.white70),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  coverage,
                                  overflow:
                                  TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12),
                                ),
                              ),
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              ),

              /// صورة العربية
              Positioned(
                left: -10,
                bottom: 0,
                top: 0,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Image.asset(
                    imagePath,
                    width: 190,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
