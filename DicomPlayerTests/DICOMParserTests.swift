import XCTest
@testable import Dicom_Player

/// Zelfde gevallen als DicomParserTest.kt in dicom-viewer-android.
final class DICOMParserTests: XCTestCase {

    // MARK: - Testbestanden opbouwen

    private func u16(_ v: Int) -> Data { Data([UInt8(v & 0xFF), UInt8((v >> 8) & 0xFF)]) }

    private func tag(_ group: Int, _ element: Int, _ vr: String, _ waarde: Data, impliciet: Bool = false) -> Data {
        var d = u16(group) + u16(element)
        if impliciet {
            d += u16(waarde.count) + u16(0)
        } else if vr == "OW" {
            d += Data(vr.utf8) + u16(0) + u16(waarde.count) + u16(0)
        } else {
            d += Data(vr.utf8) + u16(waarde.count)
        }
        return d + waarde
    }

    private func tag(_ group: Int, _ element: Int, _ vr: String, _ tekst: String, impliciet: Bool = false) -> Data {
        tag(group, element, vr, Data((tekst.count % 2 == 0 ? tekst : tekst + " ").utf8), impliciet: impliciet)
    }

    private func bestand(impliciet: Bool = false, _ inhoud: Data) -> Data {
        Data(count: 128) + Data("DICM".utf8)
            + tag(0x0002, 0x0010, "UI", impliciet ? "1.2.840.10008.1.2" : "1.2.840.10008.1.2.1")
            + inhoud
    }

    private func voorbeeld(impliciet: Bool) -> Data {
        bestand(impliciet: impliciet,
                tag(0x0008, 0x0060, "CS", "CT", impliciet: impliciet)
                + tag(0x0008, 0x103E, "LO", "Thorax", impliciet: impliciet)
                + tag(0x0010, 0x0010, "PN", "Test^Persoon", impliciet: impliciet)
                + tag(0x0020, 0x000E, "UI", "1.2.3.4", impliciet: impliciet)
                + tag(0x0020, 0x0013, "IS", "7", impliciet: impliciet))
    }

    private func afmetingen(_ rijen: Int, _ kolommen: Int) -> Data {
        tag(0x0028, 0x0010, "US", u16(rijen)) + tag(0x0028, 0x0011, "US", u16(kolommen))
    }

    private func leesHeader(_ data: Data) -> DICOMHeader? {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("parsertest.dcm")
        defer { try? FileManager.default.removeItem(at: url) }
        XCTAssertNoThrow(try data.write(to: url))
        return DICOMParser.parseHeader(url: url)
    }

    // MARK: - Tests

    func testLeestHeaderMetExplicieteEnImplicieteVR() throws {
        for impliciet in [false, true] {
            let h = try XCTUnwrap(leesHeader(voorbeeld(impliciet: impliciet)))
            XCTAssertEqual(h.modality, "CT")
            XCTAssertEqual(h.seriesDescription, "Thorax")
            XCTAssertEqual(h.patientName, "Test Persoon")
            XCTAssertEqual(h.seriesUID, "1.2.3.4")
            XCTAssertEqual(h.instanceNumber, 7)
        }
    }

    func testWeigertBestandenDieGeenDicomZijn() {
        for data in [Data(), Data(count: 132), Data(count: 500)] {
            XCTAssertNil(leesHeader(data))
            XCTAssertThrowsError(try DICOMParser.parse(data: data)) {
                guard case DICOMError.notDICOM = $0 else { return XCTFail("\($0)") }
            }
        }
    }

    func testMeldtOntbrekendeAfmetingenEnPixeldata() {
        XCTAssertThrowsError(try DICOMParser.parse(data: voorbeeld(impliciet: false))) {
            guard case DICOMError.badDimensions = $0 else { return XCTFail("\($0)") }
        }
        XCTAssertThrowsError(try DICOMParser.parse(data: bestand(afmetingen(4, 4)))) {
            guard case DICOMError.missingPixelData = $0 else { return XCTFail("\($0)") }
        }
    }

    /// Een half gedownload bestand mag de app niet laten crashen.
    func testAfgekaptBestandGeeftGeenCrash() {
        let heel = bestand(afmetingen(2, 2) + tag(0x7FE0, 0x0010, "OW", Data(count: 8)))
        for n in 0...heel.count {
            _ = leesHeader(Data(heel.prefix(n)))
            _ = try? DICOMParser.parse(data: Data(heel.prefix(n)))
        }
    }

    func testLeestRuwBeeldMetMeerdereFrames() throws {
        let pixels = Data((0..<16).map { UInt8($0) }) // 2 frames van 2x2, 16 bits
        let beeld = try DICOMParser.parse(data: bestand(
            tag(0x0028, 0x0008, "IS", "2") + afmetingen(2, 2) + tag(0x7FE0, 0x0010, "OW", pixels)))
        XCTAssertEqual(beeld.frames.count, 2)
        XCTAssertEqual(beeld.rawFrames.map { Data($0) }, [Data(pixels.prefix(8)), Data(pixels.suffix(8))])
        XCTAssertEqual(beeld.frames.first?.width, 2)
        XCTAssertEqual(beeld.render(center: 4, width: 8).count, 2)
    }

    func testPixelafstand() throws {
        let twee = try XCTUnwrap(PixelSpacing.lees("0.5\\0.25 ", opDetector: false))
        XCTAssertEqual([twee.rij, twee.kolom], [0.5, 0.25])
        XCTAssertFalse(twee.opDetector)
        let een = try XCTUnwrap(PixelSpacing.lees("0.5", opDetector: true))
        XCTAssertEqual([een.rij, een.kolom], [0.5, 0.5])
        XCTAssertNil(PixelSpacing.lees("0\\1", opDetector: false))
        XCTAssertNil(PixelSpacing.lees("", opDetector: false))
    }

    func testMeegeleverdeVoorbeeldenOpenen() throws {
        for naam in ["cag_voor_ingreep", "cag_tijdens_ingreep", "cag_na_ingreep"] {
            let url = try XCTUnwrap(Bundle.main.url(forResource: naam, withExtension: "dcm"), naam)
            XCTAssertFalse(try DICOMParser.parse(url: url).frames.isEmpty, naam)
        }
    }
}
