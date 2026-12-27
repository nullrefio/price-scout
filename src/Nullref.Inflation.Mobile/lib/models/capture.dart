import '../utils/formatters.dart';
import 'constants.dart';

/// The fields a person can enter. Amounts are kept as canonical point-decimal
/// strings so that they are sent as typed.
class CaptureFields {
  const CaptureFields({
    this.scannedBarcode,
    this.productBarcode,
    this.price,
    this.depositAmount,
    this.currencyCode,
    this.priceType,
    this.name,
    this.nameEn,
    this.brand,
    this.quantity,
    this.unit,
    this.unitPriceLabel,
    this.detectedBarcodes,
    this.uploadMode,
    this.autoVerify = false,
  });

  /// How the photo was taken, `single`, `batch` or `upload`, so that the
  /// server can count what each way sends. Sent only with a new capture.
  final String? uploadMode;

  /// The server may record it without asking, when nothing is in doubt.
  final bool autoVerify;

  /// Every barcode decoded in the photo, as the JSON the server reads. Sent
  /// only with a new capture.
  final String? detectedBarcodes;

  /// The barcode on the shelf tag.
  final String? scannedBarcode;

  /// The barcode on the package: the product's true GTIN.
  final String? productBarcode;
  final String? price;

  /// Paid on top of [price], which never includes it. `0` says there is none,
  /// even where the photo showed one.
  final String? depositAmount;
  final String? currencyCode;
  final PriceType? priceType;
  final String? name;
  final String? nameEn;
  final String? brand;
  final String? quantity;
  final UnitType? unit;
  final String? unitPriceLabel;

  factory CaptureFields.fromJson(Map<String, dynamic> json) => CaptureFields(
    scannedBarcode: json['scannedBarcode'] as String?,
    productBarcode: json['productBarcode'] as String?,
    price: json['price'] as String?,
    depositAmount: json['depositAmount'] as String?,
    currencyCode: json['currencyCode'] as String?,
    priceType: json['priceType'] == null
        ? null
        : PriceType.fromWire(json['priceType'] as String),
    name: json['name'] as String?,
    nameEn: json['nameEn'] as String?,
    brand: json['brand'] as String?,
    quantity: json['quantity'] as String?,
    unit: json['unit'] == null
        ? null
        : UnitType.fromWire(json['unit'] as String),
    unitPriceLabel: json['unitPriceLabel'] as String?,
    detectedBarcodes: json['detectedBarcodes'] as String?,
    uploadMode: json['uploadMode'] as String?,
    autoVerify: json['autoVerify'] == 'true',
  );

  /// Set fields only, all as strings. This is both the multipart form of
  /// `POST capture` and the on-disk form of a queued capture.
  Map<String, String> toFormFields() => {
    'scannedBarcode': ?scannedBarcode,
    'productBarcode': ?productBarcode,
    'price': ?price,
    'depositAmount': ?depositAmount,
    'currencyCode': ?currencyCode,
    'priceType': ?priceType?.wire,
    'name': ?name,
    'nameEn': ?nameEn,
    'brand': ?brand,
    'quantity': ?quantity,
    'unit': ?unit?.wire,
    'unitPriceLabel': ?unitPriceLabel,
    'detectedBarcodes': ?detectedBarcodes,
    'uploadMode': ?uploadMode,
    if (autoVerify) 'autoVerify': 'true',
  };

  CaptureFields withDetected(String? detected) => CaptureFields.fromJson({
    ...toFormFields(),
    'detectedBarcodes': ?detected,
  });

  CaptureFields withUploadMode(String? mode) =>
      CaptureFields.fromJson({...toFormFields(), 'uploadMode': ?mode});

  CaptureFields withoutProductBarcode() =>
      CaptureFields.fromJson(toFormFields()..remove('productBarcode'));

  /// The JSON body of `PUT capture/{captureId}`, with amounts as numbers.
  Map<String, dynamic> toUpdateJson() => {
    'scannedBarcode': scannedBarcode,
    'productBarcode': productBarcode,
    'price': price == null ? null : num.parse(price!),
    'depositAmount': depositAmount == null ? null : num.parse(depositAmount!),
    'currencyCode': currencyCode,
    'priceType': priceType?.wire,
    'name': name,
    'nameEn': nameEn,
    'brand': brand,
    'quantity': quantity == null ? null : num.parse(quantity!),
    'unit': unit?.wire,
    'unitPriceLabel': unitPriceLabel == null
        ? null
        : num.parse(unitPriceLabel!),
  };
}

/// Where a price tag lies in a photo of several, as fractions of its width and
/// height from the top left.
class PhotoBox {
  const PhotoBox(this.x, this.y, this.width, this.height);

  final double x;
  final double y;
  final double width;
  final double height;

  static PhotoBox? fromJson(Object? json) {
    if (json is! Map<String, dynamic>) return null;
    double at(String key) => (json[key] as num?)?.toDouble() ?? 0;
    return PhotoBox(at('x'), at('y'), at('width'), at('height'));
  }
}

/// The API's capture model.
class Capture {
  const Capture({
    required this.captureId,
    required this.clientCaptureId,
    this.photoClientCaptureId,
    this.photoBox,
    required this.status,
    required this.storeId,
    required this.storeName,
    required this.observedAt,
    this.storeCountryCode,
    this.tagBarcodeSource,
    this.productBarcodeSource,
    this.barcodesMatch = false,
    this.scannedBarcode,
    this.productBarcode,
    this.price,
    this.depositAmount,
    this.currencyCode,
    this.priceType = PriceType.unknown,
    this.name,
    this.nameEn,
    this.nameEnIsMachine = false,
    this.nameLanguage,
    this.brand,
    this.quantity,
    this.unit = UnitType.unknown,
    this.unitPriceLabel,
    this.reviewReasons = const [],
    this.verifiedAutomatically = false,
    this.productId,
    this.fieldChecks = const {},
    this.productGtin,
    this.tagBarcodeIsProductCode = false,
    this.tag,
    this.suggestions = const [],
  });

  final String captureId;
  final String clientCaptureId;

  /// For a capture cut from another's photo, that capture's client id.
  final String? photoClientCaptureId;

  /// For a tag cut from a photo of several, where it lies in that photo; null
  /// for a photo of one.
  final PhotoBox? photoBox;
  final CaptureStatus status;
  final String storeId;
  final String storeName;
  final String? storeCountryCode;

  /// `Decoded` or `PrintedDigits`; null when typed or unknown.
  final String? tagBarcodeSource;
  final String? productBarcodeSource;

  /// The tag and the package carry the same product code.
  final bool barcodesMatch;

  final DateTime observedAt;
  final String? scannedBarcode;
  final String? productBarcode;
  final num? price;
  final num? depositAmount;
  final String? currencyCode;
  final PriceType priceType;
  final String? name;
  final String? nameEn;
  final bool nameEnIsMachine;

  /// The two-letter code of the language [name] is in, when known.
  final String? nameLanguage;
  final String? brand;
  final num? quantity;
  final UnitType unit;
  final num? unitPriceLabel;
  final List<String> reviewReasons;

  /// Recorded without the contributor looking at it.
  final bool verifiedAutomatically;
  final String? productId;

  /// Per field, `confident` or `check`; a field with no signal is absent.
  final Map<String, String> fieldChecks;

  /// The verified product code, 14 digits, when the server has established one.
  final String? productGtin;

  /// The store's chain is verified to print the product's barcode on its tags.
  final bool tagBarcodeIsProductCode;

  /// What the label printed beyond the fields, when it printed anything.
  final CaptureTag? tag;

  /// Catalog products a capture without a code might be.
  final List<ProductSuggestion> suggestions;

  factory Capture.fromJson(Map<String, dynamic> json) => Capture(
    captureId: json['captureId'].toString(),
    clientCaptureId: json['clientCaptureId'].toString(),
    photoClientCaptureId: json['photoClientCaptureId'] as String?,
    photoBox: PhotoBox.fromJson(json['photoBox']),
    status: CaptureStatus.fromWire(json['status'] as String?),
    storeId: json['storeId'].toString(),
    storeName: (json['storeName'] as String?) ?? '',
    observedAt: parseApiDate(json['observedAt'] as String),
    storeCountryCode: json['storeCountryCode'] as String?,
    tagBarcodeSource: json['tagBarcodeSource'] as String?,
    productBarcodeSource: json['productBarcodeSource'] as String?,
    barcodesMatch: json['barcodesMatch'] == true,
    scannedBarcode: json['scannedBarcode'] as String?,
    productBarcode: json['productBarcode'] as String?,
    price: json['price'] as num?,
    depositAmount: json['depositAmount'] as num?,
    currencyCode: json['currencyCode'] as String?,
    priceType: PriceType.fromWire(json['priceType'] as String?),
    name: json['name'] as String?,
    nameEn: json['nameEn'] as String?,
    nameEnIsMachine: (json['nameEnIsMachine'] as bool?) ?? false,
    nameLanguage: json['nameLanguage'] as String?,
    brand: json['brand'] as String?,
    quantity: json['quantity'] as num?,
    unit: UnitType.fromWire(json['unit'] as String?),
    unitPriceLabel: json['unitPriceLabel'] as num?,
    reviewReasons: ((json['reviewReasons'] as List?) ?? const [])
        .map((e) => e as String)
        .toList(),
    verifiedAutomatically: json['verifiedAutomatically'] as bool? ?? false,
    productId: json['productId']?.toString(),
    productGtin: json['productGtin'] as String?,
    tagBarcodeIsProductCode:
        (json['tagBarcodeIsProductCode'] as bool?) ?? false,
    tag: json['tag'] == null
        ? null
        : CaptureTag.fromJson(json['tag'] as Map<String, dynamic>),
    suggestions: [
      for (final item in (json['suggestions'] as List?) ?? const [])
        ProductSuggestion.fromJson(item as Map<String, dynamic>),
    ],
    fieldChecks: {
      for (final entry
          in ((json['fieldChecks'] as Map?) ?? const <String, dynamic>{})
              .entries)
        entry.key as String: entry.value as String,
    },
  );
}

/// What a shelf tag or advertisement printed beyond the entered fields.
class CaptureTag {
  const CaptureTag({
    this.candidateGtin,
    this.priceBadge,
    this.validUntil,
    this.dealQuantity,
    this.dealTotal,
    this.regularPrice,
    this.priceDate,
  });

  /// The struck-through price of a sale tag.
  final num? regularPrice;

  /// A date the tag prints about the price. Whether the price starts or ends
  /// then is not known.
  final DateTime? priceDate;

  /// A code derived from the tag and not confirmed.
  final String? candidateGtin;
  final String? priceBadge;
  final String? validUntil;
  final int? dealQuantity;
  final num? dealTotal;

  factory CaptureTag.fromJson(Map<String, dynamic> json) => CaptureTag(
    candidateGtin: json['candidateGtin'] as String?,
    priceBadge: json['priceBadge'] as String?,
    validUntil: json['validUntil'] as String?,
    dealQuantity: json['dealQuantity'] as int?,
    dealTotal: json['dealTotal'] as num?,
    regularPrice: json['regularPrice'] as num?,
    priceDate: DateTime.tryParse((json['priceDate'] as String?) ?? ''),
  );
}

/// A catalog product offered for a capture without a code.
class ProductSuggestion {
  const ProductSuggestion({required this.gtin, required this.name});

  final String gtin;
  final String name;

  factory ProductSuggestion.fromJson(Map<String, dynamic> json) =>
      ProductSuggestion(
        gtin: json['gtin'] as String,
        name: (json['name'] as String?) ?? '',
      );
}

class ShelfItem {
  const ShelfItem({required this.capture, this.tagImage});

  final Capture capture;

  /// The tag cut from the shelf photo, for this phone to keep.
  final List<int>? tagImage;
}
