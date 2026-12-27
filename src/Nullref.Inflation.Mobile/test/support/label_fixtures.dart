import 'package:nullref_inflation/utils/tag_codes.dart';

/// Text as ML Kit returns it for the photos in `samples/labels`: one line per
/// printed line, boxes in pixels of the 3000 x 4000 photo. The positions were
/// measured on the photos.
OcrLine ocrLine(String text, double left, double top, double right, double b) {
  // Measured on a 1659-pixel-wide view of the photo.
  const scale = 3000 / 1659;
  return OcrLine(
    text,
    OcrBox(left * scale, top * scale, right * scale, b * scale),
  );
}

/// `ee-voimix-margarine-400g.jpg`: 2.30, 5.75 EUR/KG, 400 g.
List<OcrLine> margarineTag() => [
  ocrLine('VITAMIINID', 290, 548, 500, 575),
  ocrLine('MARGARIIN', 290, 585, 520, 610),
  ocrLine('VAHENDATUD RASVASISALDUSEGA', 290, 620, 970, 660),
  ocrLine('VÄHEND.RASVASISALD.', 400, 1135, 1380, 1195),
  ocrLine('MARGARIIN', 405, 1215, 870, 1280),
  ocrLine('VOIMIX', 405, 1320, 545, 1350),
  ocrLine('5.75 EUR/KG', 1140, 1300, 1390, 1330),
  ocrLine('30', 1310, 1428, 1380, 1475),
  ocrLine('400G', 405, 1480, 545, 1510),
  ocrLine('2', 1205, 1495, 1290, 1590),
  ocrLine('6438207011873', 425, 1640, 720, 1670),
  ocrLine('TERE!', 1140, 1950, 1460, 2010),
];

/// `ee-linnu-talu-eggs-6.jpg`: 2.60, 0,43 EUR/TÜKK, 6 pieces.
List<OcrLine> eggsTag() => [
  ocrLine('VABAPIDAMISE', 425, 500, 1130, 570),
  ocrLine('KANAMUNAD', 430, 610, 1030, 675),
  ocrLine('LINNU TALU', 430, 715, 705, 745),
  ocrLine('0,43 EUR/TÜKK', 1180, 718, 1512, 752),
  ocrLine('6TK / M', 440, 870, 660, 910),
  ocrLine('60', 1435, 868, 1500, 915),
  ocrLine('2', 1315, 905, 1405, 1030),
  ocrLine('4740489001544', 445, 1055, 770, 1085),
  ocrLine('PERENUNAD', 420, 1340, 800, 1390),
];

/// `ee-heinz-mustard-240g.jpg`: 3.50, 14.58 EUR/KG, 240 g. The "57" embossed
/// on the bottle above is taller than the price.
List<OcrLine> mustardTag() => [
  ocrLine('57', 870, 20, 1030, 130),
  ocrLine('SINEP', 515, 1235, 760, 1290),
  ocrLine('MAHEDAMIATSELINE', 515, 1310, 1385, 1375),
  ocrLine('HEINZ', 515, 1400, 635, 1425),
  ocrLine('14.58 EUR/KG', 1240, 1418, 1518, 1448),
  ocrLine('240G', 515, 1540, 655, 1580),
  ocrLine('50', 1425, 1565, 1485, 1600),
  ocrLine('3', 1300, 1600, 1390, 1700),
  ocrLine('0000050457403', 545, 1680, 825, 1710),
];
