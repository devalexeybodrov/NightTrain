final class DeparturesViewModel {
    struct Row {
        let time: String
        let title: String
        let detail: String
        let selectable: Bool
        let reserved: Bool
    }

    let trains: [Train]
    private(set) var seats: [String: Int] = [:]
    var onChange: (() -> Void)?

    init(trains: [Train] = Train.evening) {
        self.trains = trains
    }

    func row(at index: Int) -> Row {
        let train = trains[index]
        let seat = seats[train.number]
        let count = train.available.count
        let status = seat.map { "Seat \($0)" } ?? (count > 0 ? "\(count) free" : "Full")
        return Row(time: train.time, title: train.destination, detail: "\(train.number)  ·  \(status)",
                   selectable: count > 0, reserved: seat != nil)
    }

    func select(_ seat: Int?, for train: Train) {
        guard trains.contains(train) else { return }
        if let seat = seat, !train.available.contains(seat) {
            return
        }
        seats[train.number] = seat
        onChange?()
    }
}
