import UIKit

final class DepartureCell: UITableViewCell {
    static let identifier = "Departure"
    private let time = UILabel()
    private let destination = UILabel()
    private let status = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        time.font = .monospacedDigitSystemFont(ofSize: 17, weight: .bold)
        time.textAlignment = .center
        time.layer.cornerRadius = 9
        time.clipsToBounds = true
        destination.font = .systemFont(ofSize: 19, weight: .semibold)
        status.font = .systemFont(ofSize: 14)
        status.textColor = .secondaryLabel
        let text = UIStackView(arrangedSubviews: [destination, status])
        text.axis = .vertical
        text.spacing = 5
        let row = UIStackView(arrangedSubviews: [time, text])
        row.alignment = .center
        row.spacing = 14
        row.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(row)
        NSLayoutConstraint.activate([
            row.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 14),
            row.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4),
            row.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            time.widthAnchor.constraint(equalToConstant: 68),
            time.heightAnchor.constraint(equalToConstant: 42)
        ])
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        nil
    }

    func show(_ row: DeparturesViewModel.Row) {
        time.text = row.time
        destination.text = row.title
        status.text = row.detail
        time.backgroundColor = row.selectable ? UIColor(red: 0.13, green: 0.16, blue: 0.32, alpha: 1) : .systemGray5
        time.textColor = row.selectable ? .white : .secondaryLabel
        destination.textColor = row.selectable ? .label : .secondaryLabel
        accessoryType = row.reserved ? .checkmark : (row.selectable ? .disclosureIndicator : .none)
        selectionStyle = row.selectable ? .default : .none
    }
}
