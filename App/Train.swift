struct Train: Equatable {
    let number: String
    let destination: String
    let time: String
    let occupied: Set<Int>

    static let evening = [
        Train(number: "NT 42", destination: "Vienna", time: "19:45", occupied: [1, 3, 7]),
        Train(number: "NT 56", destination: "Prague", time: "20:10", occupied: [2, 4]),
        Train(number: "NT 28", destination: "Berlin", time: "21:05", occupied: [5, 6, 7, 8]),
        Train(number: "NT 81", destination: "Zurich", time: "22:30", occupied: Set(1 ... 8))
    ]

    var available: [Int] {
        (1 ... 8).filter { !occupied.contains($0) }
    }
}
