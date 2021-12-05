import UIKit

final class SeatsController: UITableViewController {
    private let train: Train
    private let selectedSeat: Int?
    var onSelect: ((Int?) -> Void)?

    init(train: Train, selectedSeat: Int?) {
        self.train = train
        self.selectedSeat = selectedSeat
        super.init(style: .insetGrouped)
        title = train.destination
        navigationItem.largeTitleDisplayMode = .never
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        nil
    }

    override func tableView(_: UITableView, titleForHeaderInSection _: Int) -> String? {
        "\(train.number)  ·  \(train.time)  ·  Choose a seat"
    }

    override func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        train.available.count + (selectedSeat == nil ? 0 : 1)
    }

    override func tableView(_: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .value1, reuseIdentifier: nil)
        guard indexPath.row < train.available.count else {
            cell.textLabel?.text = "Clear selection"
            cell.textLabel?.textColor = .systemRed
            return cell
        }
        let number = train.available[indexPath.row]
        cell.textLabel?.text = "Seat \(number)"
        cell.detailTextLabel?.text = number.isMultiple(of: 2) ? "Aisle" : "Window"
        cell.accessoryType = number == selectedSeat ? .checkmark : .none
        return cell
    }

    override func tableView(_: UITableView, didSelectRowAt indexPath: IndexPath) {
        let seats = train.available
        onSelect?(indexPath.row < seats.count ? seats[indexPath.row] : nil)
    }
}
