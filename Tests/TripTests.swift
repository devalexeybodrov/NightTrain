@testable import NightTrain
import XCTest

final class TripTests: XCTestCase {
    private let navigation = UINavigationController()
    private let model = DeparturesViewModel()
    private lazy var coordinator = TripCoordinator(navigation: navigation, model: model)

    private func tap(_ index: Int) throws {
        let screen = try XCTUnwrap(navigation.topViewController as? UITableViewController)
        screen.loadViewIfNeeded()
        screen.tableView(screen.tableView, didSelectRowAt: IndexPath(row: index, section: 0))
    }

    func testChoosingASeatBringsMeBack() throws {
        coordinator.start()
        try tap(0)
        XCTAssertTrue(navigation.topViewController is SeatsController)
        try tap(0)
        XCTAssertEqual(model.seats["NT 42"], 2)
        XCTAssertTrue(navigation.topViewController is DeparturesController)
    }

    func testBackKeepsThePreviousSeat() throws {
        coordinator.start()
        model.select(4, for: model.trains[0])
        try tap(0)
        navigation.popViewController(animated: false)
        XCTAssertEqual(model.seats["NT 42"], 4)
    }

    func testNoSeatPickerForAFullTrain() throws {
        coordinator.start()
        try tap(3)
        XCTAssertEqual(navigation.viewControllers.count, 1)
    }

    func testNavigationDoesNotKeepCoordinatorAlive() {
        weak var weakCoordinator: TripCoordinator?
        autoreleasepool {
            let flow = TripCoordinator(navigation: navigation)
            weakCoordinator = flow
            flow.start()
        }
        XCTAssertNil(weakCoordinator)
    }
}
