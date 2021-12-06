import UIKit

final class TripCoordinator {
    private let navigation: UINavigationController
    private let model: DeparturesViewModel

    init(navigation: UINavigationController, model: DeparturesViewModel = DeparturesViewModel()) {
        self.navigation = navigation
        self.model = model
    }

    func start() {
        let departures = DeparturesController(viewModel: model)
        departures.onTrain = { [weak self] train in self?.showSeats(for: train) }
        navigation.setViewControllers([departures], animated: false)
    }

    private func showSeats(for train: Train) {
        let seats = SeatsController(train: train, selectedSeat: model.seats[train.number])
        seats.onSelect = { [weak self] number in
            guard let self = self else { return }
            self.model.select(number, for: train)
            self.navigation.popViewController(animated: true)
        }
        navigation.pushViewController(seats, animated: true)
    }
}
