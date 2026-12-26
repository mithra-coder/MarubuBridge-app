import 'package:flutter/material.dart';
import '../domain/artisan.dart';
import 'artisan_profile_screen.dart';
import 'widgets/artisan_card.dart';

class ArtisanDiscoveryScreen extends StatefulWidget {
  const ArtisanDiscoveryScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  @override
  State<ArtisanDiscoveryScreen> createState() => _ArtisanDiscoveryScreenState();
}

class _ArtisanDiscoveryScreenState extends State<ArtisanDiscoveryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCraft = 'All';
  String _selectedLocation = 'All Locations';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Artisan> get _filteredArtisans {
    final query = _searchController.text.trim().toLowerCase();

    return kArtisans.where((artisan) {
      final matchesCraft =
          _selectedCraft == 'All' || artisan.craftCategory == _selectedCraft;
      final matchesLocation = _selectedLocation == 'All Locations' ||
          artisan.state == _selectedLocation;
      final matchesQuery = query.isEmpty ||
          artisan.name.toLowerCase().contains(query) ||
          artisan.craft.toLowerCase().contains(query) ||
          artisan.locationLabel.toLowerCase().contains(query) ||
          artisan.specialties.any((s) => s.toLowerCase().contains(query));

      return matchesCraft && matchesLocation && matchesQuery;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedCraft = 'All';
      _selectedLocation = 'All Locations';
    });
  }

  void _openArtisanProfile(Artisan artisan) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ArtisanProfileScreen(
          artisan: artisan,
          isBookmarked: widget.bookmarkedIds.contains(artisan.id),
          onToggleBookmark: () => widget.onToggleBookmark(artisan.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _filteredArtisans;
    final hasActiveFilters = _searchController.text.isNotEmpty ||
        _selectedCraft != 'All' ||
        _selectedLocation != 'All Locations';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Discover Master Artisans',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Filter by craft discipline, region, or technique.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              // Search bar
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search by name, craft, city, or specialty...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close_rounded),
                        )
                      : null,
                  filled: true,
                  fillColor: theme.colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Location filter dropdown + result count
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedLocation,
                      decoration: InputDecoration(
                        labelText: 'Location',
                        prefixIcon: const Icon(Icons.location_on_outlined),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      items: kLocationStates
                          .map(
                            (state) => DropdownMenuItem<String>(
                              value: state,
                              child: Text(state),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedLocation = value);
                        }
                      },
                    ),
                  ),
                  if (hasActiveFilters) ...[
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: _resetFilters,
                      child: const Text('Reset'),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),

              // Craft filter chips
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: kCraftCategories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = kCraftCategories[index];
                    final selected = category == _selectedCraft;
                    return FilterChip(
                      label: Text(category),
                      selected: selected,
                      onSelected: (_) =>
                          setState(() => _selectedCraft = category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${results.length} ${results.length == 1 ? 'artisan' : 'artisans'} found',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No artisans match your filters',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        TextButton(
                          onPressed: _resetFilters,
                          child: const Text('Clear all filters'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final artisan = results[index];
                    return ArtisanCard(
                      artisan: artisan,
                      isBookmarked: widget.bookmarkedIds.contains(artisan.id),
                      onToggleBookmark: () =>
                          widget.onToggleBookmark(artisan.id),
                      onTap: () => _openArtisanProfile(artisan),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
