@testable import NightTrain
import XCTest

final class DeparturesTests: XCTestCase {
    func testBusyAndOutOfRangeSeatsDoNothing() throws {
        let model = DeparturesViewModel()
        let train = try XCTUnwrap(model.trains.first)
        var calls = 0
        model.onChange = { calls += 1 }
        for seat in [1, 0, 9] {
            model.select(seat, for: train)
        }
        XCTAssertEqual(calls, 0)
        XCTAssertTrue(model.seats.isEmpty)
    }

    func testPickingAnotherSeatReplacesTheFirst() {
        let model = DeparturesViewModel()
        let train = model.trains[0]
        model.select(2, for: train)
        model.select(4, for: train)
        XCTAssertEqual(model.seats, [train.number: 4])
        XCTAssertTrue(model.row(at: 0).detail.contains("Seat 4"))
        XCTAssertFalse(model.row(at: 1).reserved)
        model.select(nil, for: train)
        XCTAssertFalse(model.row(at: 0).reserved)
    }

    func testSummaryCountsTrainsRatherThanTaps() {
        let model = DeparturesViewModel()
        model.select(2, for: model.trains[0])
        model.select(4, for: model.trains[0])
        XCTAssertEqual(model.summary, "Seat chosen on one train.")
        model.select(1, for: model.trains[1])
        XCTAssertEqual(model.summary, "Seats chosen on 2 trains.")
    }

    func testNoSeatsLeft() {
        let model = DeparturesViewModel()
        XCTAssertFalse(model.row(at: 3).selectable)
    }
}
