import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/store.dart';
import '../services/api_client.dart';
import '../services/inflation_api.dart';
import '../services/location_service.dart';
import '../services/store_cache.dart';
import '../widgets/state_views.dart';

class AddStoreScreen extends StatefulWidget {
  const AddStoreScreen({super.key, required this.position});

  final GeoPoint position;

  @override
  State<AddStoreScreen> createState() => _AddStoreScreenState();
}

class _AddStoreScreenState extends State<AddStoreScreen> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _chain = TextEditingController();
  final TextEditingController _city = TextEditingController();
  final TextEditingController _state = TextEditingController();
  final TextEditingController _region = TextEditingController();
  final TextEditingController _country = TextEditingController();

  bool _describing = true;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _prefill();
  }

  Future<void> _prefill() async {
    final place = await context.read<LocationService>().describe(
      widget.position,
    );
    if (!mounted) return;
    setState(() {
      _city.text = place?.city ?? '';
      _state.text = place?.state ?? '';
      _region.text = place?.region ?? '';
      _country.text = place?.countryCode ?? '';
      _describing = false;
    });
  }

  @override
  void dispose() {
    for (final c in [_name, _chain, _city, _state, _region, _country]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final api = context.read<InflationApi>();
    final cache = context.read<StoreCache>();
    final messenger = ScaffoldMessenger.of(context);
    final sentLater = context.l10n.storeSentLater;
    String? optional(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    final draft = StoreDraft(
      name: _name.text.trim(),
      chain: optional(_chain),
      latitude: widget.position.latitude,
      longitude: widget.position.longitude,
      countryCode: _country.text.trim().toUpperCase(),
      state: optional(_state),
      region: optional(_region),
      city: _city.text.trim(),
    );
    setState(() {
      _saving = true;
      _error = null;
    });
    StoreRef result;
    try {
      final store = await api.createStore(draft);
      try {
        await cache.remember(draft.latitude, draft.longitude, [store]);
      } catch (_) {
        // The store exists; only the offline copy is missing.
      }
      result = StoreRef.fromStore(store);
    } on ApiException catch (e) {
      // A refusal needs a correction. Anything else can wait for the upload,
      // which creates the store first.
      if (e.status == 422 || e.status == 400) {
        if (mounted) {
          setState(() {
            _saving = false;
            _error = e.message;
          });
        }
        return;
      }
      result = StoreRef.fromDraft(draft);
      messenger.showSnackBar(SnackBar(content: Text(sentLater)));
    }
    if (mounted) context.pop(result);
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    bool required = false,
    Key? key,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextFormField(
      key: key,
      controller: controller,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(labelText: label),
      validator: (value) => required && (value ?? '').trim().isEmpty
          ? context.l10n.storeRequired
          : null,
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.storeAddTitle)),
    body: _describing
        ? LoadingView(label: context.l10n.storeReadingAddress)
        : SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _field(
                    _name,
                    context.l10n.storeName,
                    required: true,
                    key: const Key('storeName'),
                  ),
                  _field(_chain, context.l10n.storeChain),
                  _field(
                    _city,
                    context.l10n.storeCity,
                    required: true,
                    key: const Key('city'),
                  ),
                  _field(_state, context.l10n.storeState),
                  _field(_region, context.l10n.storeRegion),
                  TextFormField(
                    key: const Key('country'),
                    controller: _country,
                    textCapitalization: TextCapitalization.characters,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: context.l10n.storeCountry,
                      helperText: context.l10n.storeCountryHelp,
                    ),
                    validator: (value) =>
                        RegExp(r'^[A-Za-z]{2}$').hasMatch((value ?? '').trim())
                        ? null
                        : context.l10n.storeCountryError,
                  ),
                  const SizedBox(height: 16),
                  if (_error != null) InlineAlert(message: _error!),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    child: Text(context.l10n.storeAddButton),
                  ),
                ],
              ),
            ),
          ),
  );
}
