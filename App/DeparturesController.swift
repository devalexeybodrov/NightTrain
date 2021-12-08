import UIKit

final class DeparturesController: UITableViewController {
    let viewModel: DeparturesViewModel
    var onTrain: ((Train) -> Void)?

    init(viewModel: DeparturesViewModel) {
        self.viewModel = viewModel
        super.init(style: .insetGrouped)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Night Train"
        tableView.rowHeight = 87
        tableView.register(DepartureCell.self, forCellReuseIdentifier: DepartureCell.identifier)
        tableView.separatorInset.left = 96
        viewModel.onChange = { [weak self] in self?.tableView.reloadData() }
    }

    override func tableView(_: UITableView, titleForHeaderInSection _: Int) -> String? {
        "From Munich  ·  Tonight"
    }

    override func tableView(_: UITableView, titleForFooterInSection _: Int) -> String? {
        viewModel.summary
    }

    override func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        viewModel.trains.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: DepartureCell.identifier, for: indexPath)
        (cell as? DepartureCell)?.show(viewModel.row(at: indexPath.row))
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard viewModel.row(at: indexPath.row).selectable else { return }
        onTrain?(viewModel.trains[indexPath.row])
    }
}
