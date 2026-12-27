import 'package:flutter_nfc_kit/flutter_nfc_kit.dart';

/// What one read of an NFC tag returned, as text for the debug pop-up.
class NfcReadResult {
  const NfcReadResult(this.text);
  final String text;
}

/// Why a read produced nothing (no NFC, switched off, timed out, cancelled).
class NfcReadFailure implements Exception {
  const NfcReadFailure(this.message);
  final String message;
  @override
  String toString() => message;
}

String _hex(List<int> bytes) => bytes
    .map((b) => b.toRadixString(16).padLeft(2, '0'))
    .join(' ')
    .toUpperCase();

List<int> _unhex(String s) {
  final clean = s.replaceAll(RegExp(r'[^0-9a-fA-F]'), '');
  return [
    for (var i = 0; i + 1 < clean.length; i += 2)
      int.parse(clean.substring(i, i + 2), radix: 16),
  ];
}

String _ascii(List<int> bytes) =>
    String.fromCharCodes(bytes.map((b) => b >= 32 && b < 127 ? b : 46));

/// Debug-only: reads whatever an Android phone can get from a tag in NFC range
/// (ISO 14443 A/B, FeliCa, ISO 15693). It cannot read UHF RFID or the
/// infrared a Pricer label uses; only a label with an NFC chip answers.
class NfcReader {
  const NfcReader();

  Future<bool> available() async =>
      await FlutterNfcKit.nfcAvailability == NFCAvailability.available;

  /// Cancels a read in progress.
  Future<void> cancel() async {
    try {
      await FlutterNfcKit.finish();
    } catch (_) {}
  }

  Future<NfcReadResult> read() async {
    final availability = await FlutterNfcKit.nfcAvailability;
    if (availability == NFCAvailability.not_supported) {
      throw const NfcReadFailure('This phone has no NFC reader.');
    }
    if (availability == NFCAvailability.disabled) {
      throw const NfcReadFailure(
        'NFC is switched off. Turn it on in the phone settings and try again.',
      );
    }
    final out = StringBuffer();
    try {
      final NFCTag tag;
      try {
        tag = await FlutterNfcKit.poll(
          timeout: const Duration(seconds: 30),
          readIso14443A: true,
          readIso14443B: true,
          readIso18092: true,
          readIso15693: true,
        );
      } catch (e) {
        throw NfcReadFailure('No tag was read: $e');
      }
      out
        ..writeln('TAG')
        ..writeln('ID: ${tag.id}')
        ..writeln('Type: ${tag.type.name}')
        ..writeln('Standard: ${tag.standard}');
      void field(String name, Object? value) {
        if (value != null && '$value'.isNotEmpty) out.writeln('$name: $value');
      }

      field('ATQA', tag.atqa);
      field('SAK', tag.sak);
      field('Historical bytes', tag.historicalBytes);
      field('Protocol info', tag.protocolInfo);
      field('Application data', tag.applicationData);
      field('Higher layer response', tag.hiLayerResponse);
      field('Manufacturer', tag.manufacturer);
      field('System code', tag.systemCode);
      field('DSF ID', tag.dsfId);
      out
        ..writeln()
        ..writeln('NDEF')
        ..writeln('Available: ${tag.ndefAvailable}');
      field('NDEF type', tag.ndefType);
      field('Writable', tag.ndefWritable);
      field('Capacity (bytes)', tag.ndefCapacity);
      if (tag.ndefAvailable == true) {
        try {
          final raw = await FlutterNfcKit.readNDEFRawRecords(cached: false);
          final decoded = await FlutterNfcKit.readNDEFRecords(cached: false);
          out.writeln('Records: ${raw.length}');
          for (var i = 0; i < raw.length; i++) {
            final r = raw[i];
            out
              ..writeln('Record ${i + 1}')
              ..writeln('  TNF: ${r.typeNameFormat.name}')
              ..writeln('  Type: ${r.type} (${_ascii(_unhex(r.type))})')
              ..writeln('  Id: ${r.identifier}')
              ..writeln('  Payload hex: ${_hex(_unhex(r.payload))}')
              ..writeln('  Payload text: ${_ascii(_unhex(r.payload))}');
            if (i < decoded.length) out.writeln('  Decoded: ${decoded[i]}');
          }
        } catch (e) {
          out.writeln('NDEF read failed: $e');
        }
      }
      out
        ..writeln()
        ..writeln('RAW BYTES');
      await _dumpRaw(tag, out);
      return NfcReadResult(out.toString().trimRight());
    } finally {
      await cancel();
    }
  }

  Future<void> _dumpRaw(NFCTag tag, StringBuffer out) async {
    switch (tag.type) {
      case NFCTagType.iso15693:
        var any = false;
        for (var block = 0; block < 64; block++) {
          try {
            // flags 0x02 (high data rate), READ SINGLE BLOCK 0x20.
            final r = await FlutterNfcKit.transceive(
              '0220${block.toRadixString(16).padLeft(2, '0')}',
            );
            out.writeln('Block $block: ${_hex(_unhex(r))}');
            any = true;
          } catch (e) {
            out.writeln('Block $block: stopped ($e)');
            break;
          }
        }
        if (!any) out.writeln('Nothing could be read.');
      case NFCTagType.iso7816:
      case NFCTagType.mifare_classic:
      case NFCTagType.mifare_desfire:
      case NFCTagType.mifare_plus:
      case NFCTagType.iso18092:
      case NFCTagType.webusb:
      case NFCTagType.unknown:
      case NFCTagType.mifare_ultralight:
        if (tag.type != NFCTagType.mifare_ultralight &&
            tag.type != NFCTagType.unknown) {
          out.writeln(
            'No raw dump for ${tag.type.name} (needs keys or a chip-specific command).',
          );
          return;
        }
        // READ (0x30) four pages (16 bytes) at a time from an NTAG/Ultralight style chip.
        var any = false;
        for (var page = 0; page < 160; page += 4) {
          try {
            final r = await FlutterNfcKit.transceive(
              '30${page.toRadixString(16).padLeft(2, '0')}',
            );
            final bytes = _unhex(r);
            out.writeln(
              'Pages $page-${page + 3}: ${_hex(bytes)}  |${_ascii(bytes)}|',
            );
            any = true;
          } catch (e) {
            out.writeln('Page $page: stopped ($e)');
            break;
          }
        }
        if (!any) out.writeln('Nothing could be read.');
    }
  }
}
