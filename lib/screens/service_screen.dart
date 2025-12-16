import 'package:flutter/material.dart';
import 'package:my_app/widgets/custom_button.dart';
import 'package:my_app/widgets/custom_input_field.dart';
// import 'package:my_app/widgets/custom_floating_input_field.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  final List<Map<String, String>> services = [
    {
      "title": "Plumbing",
      "description": "Fix leaks, pipes, and more",
      "image": "https://picsum.photos/300/200?1",
    },
    {
      "title": "Electrician",
      "description": "Electrical repairs and wiring",
      "image": "https://picsum.photos/300/200?2",
    },
    {
      "title": "Cleaning",
      "description": "Home and office cleaning",
      "image": "https://picsum.photos/300/200?3",
    },
    {
      "title": "Carpentry",
      "description": "Woodwork and furniture",
      "image": "https://picsum.photos/300/200?4",
    },
    {
      "title": "Painting",
      "description": "Interior and exterior painting",
      "image": "https://picsum.photos/300/200?5",
    },
    {
      "title": "Gardening",
      "description": "Lawn care and landscaping",
      "image": "https://picsum.photos/300/200?6",
    },
  ];

  String searchQuery = '';
  int currentPage = 0;
  int itemsPerPage = 3;

  final List<int> itemsPerPageOptions = [3, 5, 10, 50, -1]; // -1 = All

  @override
  Widget build(BuildContext context) {
    final filteredServices =
        services
            .where(
              (service) => (service['title'] ?? '').toLowerCase().contains(
                searchQuery.toLowerCase(),
              ),
            )
            .toList();

    // Calculate paginated items
    final totalItems = filteredServices.length;
    final isAllSelected = itemsPerPage == -1;
    final totalPages = isAllSelected ? 1 : (totalItems / itemsPerPage).ceil();

    final paginatedServices =
        isAllSelected
            ? filteredServices
            : filteredServices
                .skip(currentPage * itemsPerPage)
                .take(itemsPerPage)
                .toList();

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          // Search bar
          CustomInputField(
            placeholderText: 'Enter your search query...',
            prefixIcon: Icons.search,
            isFullWidth: true,
            obscureText: false,
            onChanged: (value) {
              setState(() {
                searchQuery = value;
                currentPage = 0;
              });
            },
          ),

          // CustomFloatingInputField(
          //   labelText: 'Enter your search query...',
          //   prefixIcon: Icons.search,
          //   isFullWidth: true,
          //   obscureText: false,
          //   onChanged: (value) {
          //     setState(() {
          //       searchQuery = value;
          //       currentPage = 0;
          //     });
          //   },
          // ),
          const SizedBox(height: 10),

          // Page size selector
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text("Show: "),
              DropdownButton<int>(
                value: itemsPerPage,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      itemsPerPage = value;
                      currentPage = 0;
                    });
                  }
                },
                items:
                    itemsPerPageOptions.map((count) {
                      return DropdownMenuItem<int>(
                        value: count,
                        child: Text(count == -1 ? 'All' : count.toString()),
                      );
                    }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Grid view
          Expanded(
            child: GridView.builder(
              itemCount: paginatedServices.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.90,
              ),
              itemBuilder: (context, index) {
                final service = paginatedServices[index];
                final title = service['title'] ?? 'No Title';
                final description = service['description'] ?? 'No Description';
                final imageUrl = service['image'] ?? '';

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image.network(
                          imageUrl,
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (context, error, stackTrace) => const SizedBox(
                                height: 100,
                                child: Icon(Icons.broken_image),
                              ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          description,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          // Pagination controls
          if (!isAllSelected && totalPages > 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  onPressed:
                      currentPage > 0
                          ? () => setState(() => currentPage--)
                          : null,
                  label: "Previous",
                  isFullWidth: false,
                ),
                const SizedBox(width: 10),
                Text("Page ${currentPage + 1} of $totalPages"),
                const SizedBox(width: 10),
                CustomButton(
                  onPressed:
                      currentPage < totalPages - 1
                          ? () => setState(() => currentPage++)
                          : null,
                  label: "Next",
                  isFullWidth: false,
                  color: Colors.black,
                  textColor: Colors.white,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
