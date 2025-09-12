//
//  ViewController.swift
//  Counter
//
//  Created by Евгений Любанский on 11.09.2025.
//

import UIKit

class ViewController: UIViewController {
    
    var counter = 0
    
    @IBOutlet weak var changeHistory: UITextView!
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var counterButton: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        counterLabel.text = "0"
        counterButton.tintColor = .red
        
        // Do any additional setup after loading the view.
    }
    
    func getCurrenttime() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter.string(from: Date())
    }
    
    @IBAction func counterButon(_ sender: UIButton) {
        counter += 1
        counterLabel.text = "\(counter)"
        changeHistory.text += "\n[\(getCurrenttime())]: значение изменено на +1"

    }
    
    @IBAction func counterButtonMinus(_ sender: UIButton) {
        if counter > 0
        {
            counter -= 1
            changeHistory.text += "\n[\(getCurrenttime())]: значение изменено на -1"
        } else {
            changeHistory.text += "\n[\(getCurrenttime())]: попытка уменьшить значение счётчика ниже 0"
        }
        
        counterLabel.text = "\(counter)"
        
    }
    
    @IBAction func resetCounter(_ sender: UIButton) {
        counter = 0
        counterLabel.text = "\(counter)"
        changeHistory.text += "\n[\(getCurrenttime())]: значение сброшено"

    }
}
