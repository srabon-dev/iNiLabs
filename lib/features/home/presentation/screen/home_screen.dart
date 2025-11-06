import '../../../../app_export.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<bool> isGrid = ValueNotifier(false);
  final controller = Get.find<HomeController>();

  @override
  void initState() {
    controller.getRepo(Get.arguments);
    super.initState();
  }

  @override
  void dispose() {
    isGrid.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            icon: Icon(context.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: () => Get.find<ThemeService>().switchTheme(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          controller.getRepo(Get.arguments);
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ValueListenableBuilder(
                valueListenable: isGrid,
                builder: (_, grid, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Text(grid ? "Grid View" : "List View"),
                      ),
                      IconButton(
                        onPressed: () {
                          isGrid.value = !isGrid.value;
                        },
                        icon: Icon(grid ? Icons.grid_4x4 : Icons.list),
                      ),
                    ],
                  );
                },
              ),
            ),
            Obx(() {
              final repos = controller.repositories.toList();
              if (controller.isLoading.value) {
                return SliverToBoxAdapter(
                  child: const Center(child: CircularProgressIndicator()),
                );
              } else if (repos.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(child: Text("Repo Not Found")),
                );
              }

              return ValueListenableBuilder(
                valueListenable: isGrid,
                builder: (_, grid, _) {
                  if (grid) {
                    return SliverPadding(
                      padding: const EdgeInsets.all(8),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => _item(item: repos[index]),
                          childCount: repos.length,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              childAspectRatio: 1,
                            ),
                      ),
                    );
                  }
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _itemList(item: repos[index]),
                      childCount: repos.length,
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _item({required GithubResponseModel item}) {
    return Container(
      margin: const EdgeInsets.all(12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.isDark
            ? AppColors.white.withValues(alpha: 0.6)
            : AppColors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        item.name ?? "Unknown",
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: context.isDark ? AppColors.black : AppColors.white,
        ),
      ),
    );
  }

  Widget _itemList({required GithubResponseModel item}) {
    return Container(
      margin: const EdgeInsets.all(12),
      width: context.screenWidth,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.isDark
            ? AppColors.white.withValues(alpha: 0.6)
            : AppColors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        item.name ?? "Unknown",
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: context.isDark ? AppColors.black : AppColors.white,
        ),
      ),
    );
  }
}
