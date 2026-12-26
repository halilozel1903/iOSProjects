import UIKit

final class SecondViewController: UIViewController {

    /// Set before the view is loaded, so it goes into the label in `viewDidLoad`.
    var name = ""

    @IBOutlet private var nameLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        nameLabel.text = "Hello, \(name)!"
    }
}
