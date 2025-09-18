
import UIKit

class ViewController: UIViewController {
    
    var timer: Timer?
    var totalSeconds: Int = 0
    
    @IBOutlet weak var minuteLabel: UILabel!
    
    @IBOutlet weak var secondsLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateLabels()
    }
    
    @IBAction func startButton(_ sender: UIButton) {
        if timer == nil{
            timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
        }
    }
    
    @IBAction func stopButton(_ sender: UIButton) {
        timer?.invalidate()
        timer = nil
    }
    
    @IBAction func resetButton(_ sender: UIButton) {
        stopButton(sender)
        totalSeconds = 0
        updateLabels()
    }
    
    @objc func updateTimer() {
        totalSeconds += 1
        updateLabels()
    }
    
    func updateLabels() {
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        
        minuteLabel.text = String(format: "%02d", minutes)
        secondsLabel.text = String(format: "%02d", seconds)
    }
}
