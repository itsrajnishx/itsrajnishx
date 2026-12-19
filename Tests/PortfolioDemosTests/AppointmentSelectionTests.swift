import XCTest
import PortfolioDemos

final class AppointmentSelectionTests: XCTestCase {
    private let wed = ClinicDay(id: "13", label: "Wed 13 Jan", slots: ["09:00", "10:00"])

    func testValidSlotBuildsADatedSummary() {
        var draft = AppointmentSelection(day: wed)
        XCTAssertNil(draft.summary)
        draft.selectTime("10:00")
        XCTAssertEqual(draft.summary, "Wed 13 Jan at 10:00")
    }

    func testMatchingTimeOnDifferentDayStillNeedsConfirmation() {
        var draft = AppointmentSelection(day: wed)
        draft.selectTime("10:00")
        draft.selectDay(.init(id: "14", label: "Thu 14 Jan", slots: ["10:00"]))
        XCTAssertNil(draft.time)
        XCTAssertNil(draft.summary)
        draft.selectTime("10:00")
        XCTAssertEqual(draft.summary, "Thu 14 Jan at 10:00")
    }

    func testRefreshPreservesAnAvailableSlot() {
        var draft = AppointmentSelection(day: wed)
        draft.selectTime("09:00")
        draft.selectDay(.init(id: wed.id, label: wed.label, slots: ["09:00"]))
        XCTAssertEqual(draft.time, "09:00")
    }

    func testRefreshClearsASlotThatDisappears() {
        var draft = AppointmentSelection(day: wed)
        draft.selectTime("10:00")
        draft.selectDay(.init(id: wed.id, label: wed.label, slots: ["09:00"]))
        XCTAssertNil(draft.summary)
    }

    func testUnavailableTimeCannotProduceASummary() {
        var draft = AppointmentSelection(day: wed)
        draft.selectTime("09:00")
        draft.selectTime("17:00")
        XCTAssertNil(draft.time)
        draft.selectDay(.init(id: "15", label: "Fri 15 Jan", slots: []))
        draft.selectTime("09:00")
        XCTAssertNil(draft.summary)
    }
}
