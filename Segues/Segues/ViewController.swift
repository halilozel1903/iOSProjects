import UIKit

/// Passes a name to the next screen with a segue from the storyboard.
final class ViewController: UIViewController {

    @IBOutlet private var nameField: UITextField!
    @IBOutlet private var messageLabel: UILabel!

    /// Stops the segue when there is nothing to pass on.
    override func shouldPerformSegue(withIdentifier identifier: String, sender: Any?) -> Bool {
        let hasName = !(nameField.text ?? "").isEmpty
        messageLabel.text = hasName ? "" : "Enter your name first"
        return hasName
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let destination = segue.destination as? SecondViewController else { return }
        destination.name = nameField.text ?? ""
    }

    /// The button of the second screen comes back here. The exit icon in the storyboard connects them.
    @IBAction private func backToFirstScreen(_ segue: UIStoryboardSegue) {
        guard let source = segue.source as? SecondViewController else { return }
        messageLabel.text = "Welcome back, \(source.name)"
    }
}
