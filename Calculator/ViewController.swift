//
//  ViewController.swift
//  Calculator
//
//  Created by Muhammad Rehan Yousaf on 19/04/2026.
//

import UIKit

class ViewController: UIViewController {

    var firstNumber: Double = 0
    var secondNumber: Double = 0
    var currentOperation: String = ""
    var isTypingNumber = false
    
    @IBOutlet weak var displayLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func numberPressed(_ sender: UIButton) {
        
        let number = sender.tag
        
        if isTypingNumber {
            displayLabel.text = displayLabel.text! + "\(number)"
        } else {
            displayLabel.text = "\(number)"
            isTypingNumber = true
        }
    }
    
    @IBAction func operatorPressed(_ sender: UIButton) {
        
        
        
        
        firstNumber = Double(displayLabel.text ?? "0") ?? 0
            isTypingNumber = false
            
            switch sender.tag {
                
            case 1:
                currentOperation = "+"
                
            case 2:
                currentOperation = "-"
                
            case 3:
                currentOperation = "*"
                
            case 4:
                currentOperation = "/"
                
            default:
                break
            }
    }
    
    
    @IBAction func equalPressed(_ sender: UIButton) {
        
        secondNumber = Double(displayLabel.text!) ?? 0
        
        var result: Double = 0
        
        switch currentOperation {
            
        case "+":
            result = firstNumber + secondNumber
            
        case "-":
            result = firstNumber - secondNumber
            
        case "*":
            result = firstNumber * secondNumber
            
        case "/":
            result = firstNumber / secondNumber
            
        default:
            break
        }
        
        displayLabel.text = String(format: "%.2f", result)
        isTypingNumber = false
    }
    
    
    @IBAction func clearPressed(_ sender: UIButton) {
        
        displayLabel.text = "0"
        firstNumber = 0
        secondNumber = 0
        currentOperation = ""
        isTypingNumber = false
    }
    
    @IBAction func decimalPressed(_ sender: UIButton) {
        
        if !(displayLabel.text!.contains(".")) {
            displayLabel.text = displayLabel.text! + "."
        }
    }

}

