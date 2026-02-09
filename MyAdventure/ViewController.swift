//
//  ViewController.swift
//  MyAdventure
//
//  Created by Britt.Reid on 2026-02-08.
//

import UIKit

class ViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var option1Button: UIButton!
    @IBOutlet weak var option2Button: UIButton!
    @IBOutlet weak var option3Button: UIButton!
    
    // MARK: - Properties
    var currentNode: AdventureNode?
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        startAdventure()
    }
    
    // MARK: - Methods
    func startAdventure() {
        currentNode = AdventureStory.shared.start
        updateUI()
    }
    
    func updateUI() {
        guard let node = currentNode else { return }
        
        descriptionLabel.text = node.description
        
        let buttons = [option1Button, option2Button, option3Button]
        
        for (index, button) in buttons.enumerated() {
            if index < node.choices.count {
                button?.setTitle(node.choices[index], for: .normal)
                button?.isHidden = false
            } else {
                button?.isHidden = true
            }
        }
    }
    
    func goToNode(index: Int) {
        guard let node = currentNode else { return }
        if index < node.nextNodes.count, let nextNode = node.nextNodes[index] {
            currentNode = nextNode
            updateUI()
        } else {
            // No node = ending
            currentNode = nil
            descriptionLabel.text = "The adventure ends here. Restart to try again."
            option1Button.setTitle("Restart", for: .normal)
            option2Button.isHidden = true
            option3Button.isHidden = true
        }
    }
    
    // MARK: - Actions
    @IBAction func option1Tapped(_ sender: UIButton) {
        if currentNode == nil {
            startAdventure()
        } else {
            goToNode(index: 0)
        }
    }
    
    @IBAction func option2Tapped(_ sender: UIButton) {
        goToNode(index: 1)
    }
    
    @IBAction func option3Tapped(_ sender: UIButton) {
        goToNode(index: 2)
    }
}
