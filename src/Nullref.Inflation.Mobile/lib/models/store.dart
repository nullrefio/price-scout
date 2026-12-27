class Store {
  const Store({
    required this.storeId,
    required this.name,
    required this.city,
    required this.countryCode,
    this.chain,
    this.state,
    this.region,
    this.address,
    this.postalCode,
    this.distanceMetres,
    this.shelfCodeScope,
    this.tagBarcodeIsProductCode,
    this.codeLookupScope,
    this.scanCount = 0,
  });

  final String storeId;
  final String name;
  final String? chain;
  final String city;
  final String? state;
  final String? region;
  final String? address;
  final String? postalCode;
  final String countryCode;
  final double? distanceMetres;

  /// Where a shelf-tag code means one product. The server computes it; the
  /// phone never does.
  final String? shelfCodeScope;

  /// The chain's shelf tags print the product's own barcode. The server says
  /// so, and checks it again for every capture. Null when it did not say.
  final bool? tagBarcodeIsProductCode;

  /// Set when the phone may look the item numbers on this store's tags up on
  /// the shop's site.
  final String? codeLookupScope;

  /// Scans the server has had for this store, counted daily. Orders the stores
  /// asked about on opening; never shown.
  final int scanCount;

  /// The address on one line, or null when the store has no street address:
  /// `Street 1, City, State 12345` where the postcode follows the state (the US
  /// and Canada), `Street 1, 12345 City` elsewhere, and `Street 1, City, AB1 2CD`
  /// where it comes last (Britain and Ireland). A missing part is left out.
  String? get addressLine {
    final street = address?.trim();
    if (street == null || street.isEmpty) return null;
    String? clean(String? value) =>
        value == null || value.trim().isEmpty ? null : value.trim();
    final area = clean(state) ?? clean(region);
    final postcode = clean(postalCode);
    final place = city.trim().isEmpty ? null : city.trim();
    final List<String?> parts;
    switch (countryCode.toUpperCase()) {
      case 'US' || 'CA':
        parts = [
          street,
          place,
          [area, postcode].whereType<String>().join(' '),
        ];
      case 'GB' || 'IE':
        parts = [street, place, area, postcode];
      default:
        parts = [
          street,
          [postcode, place].whereType<String>().join(' '),
          area,
        ];
    }
    return parts.where((p) => p != null && p.isNotEmpty).join(', ');
  }

  factory Store.fromJson(Map<String, dynamic> json) => Store(
    storeId: json['storeId'].toString(),
    name: json['name'] as String,
    chain: json['chain'] as String?,
    city: (json['city'] as String?) ?? '',
    state: json['state'] as String?,
    region: json['region'] as String?,
    address: json['address'] as String?,
    postalCode: json['postalCode'] as String?,
    countryCode: (json['countryCode'] as String?) ?? '',
    distanceMetres: (json['distanceMetres'] as num?)?.toDouble(),
    shelfCodeScope: json['shelfCodeScope'] as String?,
    tagBarcodeIsProductCode: json['tagBarcodeIsProductCode'] as bool?,
    codeLookupScope: json['codeLookupScope'] as String?,
    scanCount: (json['scanCount'] as num?)?.toInt() ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'storeId': storeId,
    'name': name,
    'chain': chain,
    'city': city,
    'state': state,
    'region': region,
    'address': address,
    'postalCode': postalCode,
    'countryCode': countryCode,
    'shelfCodeScope': shelfCodeScope,
    'tagBarcodeIsProductCode': tagBarcodeIsProductCode,
    'codeLookupScope': codeLookupScope,
    'scanCount': scanCount,
  };
}

/// A store the user described that the server may not have yet. The fields are
/// the body of `POST store`.
class StoreDraft {
  const StoreDraft({
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.countryCode,
    required this.city,
    this.chain,
    this.state,
    this.region,
  });

  final String name;
  final String? chain;
  final double latitude;
  final double longitude;
  final String countryCode;
  final String? state;
  final String? region;
  final String city;

  factory StoreDraft.fromJson(Map<String, dynamic> json) => StoreDraft(
    name: json['name'] as String,
    chain: json['chain'] as String?,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    countryCode: json['countryCode'] as String,
    state: json['state'] as String?,
    region: json['region'] as String?,
    city: json['city'] as String,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'chain': chain,
    'latitude': latitude,
    'longitude': longitude,
    'countryCode': countryCode,
    'state': state,
    'region': region,
    'city': city,
  };
}

/// The store of a capture: one the server knows ([storeId]), or one still to be
/// created there from [draft].
class StoreRef {
  const StoreRef({
    required this.name,
    required this.city,
    required this.countryCode,
    this.storeId,
    this.draft,
    this.shelfCodeScope,
    this.tagBarcodeIsProductCode,
    this.codeLookupScope,
  }) : assert(storeId != null || draft != null);

  StoreRef.fromStore(Store store)
    : this(
        storeId: store.storeId,
        name: store.name,
        city: store.city,
        countryCode: store.countryCode,
        shelfCodeScope: store.shelfCodeScope,
        tagBarcodeIsProductCode: store.tagBarcodeIsProductCode,
        codeLookupScope: store.codeLookupScope,
      );

  StoreRef.fromDraft(StoreDraft draft)
    : this(
        draft: draft,
        name: draft.name,
        city: draft.city,
        countryCode: draft.countryCode,
      );

  final String? storeId;
  final StoreDraft? draft;
  final String name;
  final String city;
  final String countryCode;

  /// Null for a store still to be created, and for one the server gave none.
  final String? shelfCodeScope;

  /// Null for a store still to be created, and when the server did not say.
  final bool? tagBarcodeIsProductCode;

  final String? codeLookupScope;

  factory StoreRef.fromJson(Map<String, dynamic> json) => StoreRef(
    storeId: json['storeId'] as String?,
    draft: json['draft'] == null
        ? null
        : StoreDraft.fromJson(json['draft'] as Map<String, dynamic>),
    name: json['name'] as String,
    city: json['city'] as String,
    countryCode: json['countryCode'] as String,
    shelfCodeScope: json['shelfCodeScope'] as String?,
    tagBarcodeIsProductCode: json['tagBarcodeIsProductCode'] as bool?,
    codeLookupScope: json['codeLookupScope'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'storeId': storeId,
    'draft': draft?.toJson(),
    'name': name,
    'city': city,
    'countryCode': countryCode,
    'shelfCodeScope': shelfCodeScope,
    'tagBarcodeIsProductCode': tagBarcodeIsProductCode,
    'codeLookupScope': codeLookupScope,
  };
}
