//
//  AdventureModel.swift
//  MyAdventure
//
//  Created by Britt.Reid on 2026-02-08.
//

import Foundation

struct AdventureNode {
    let description: String
    let choices: [String]
    let nextNodes: [AdventureNode?]
    
    // Is this node an ending?
    var isEnding: Bool {
        return nextNodes.allSatisfy { $0 == nil }
    }
}

struct AdventureStory {
    
    static let shared = AdventureStory()
    
    let start: AdventureNode
    
    private init() {
        
        // Layer 3 - Endings
        let treasureEnding = AdventureNode(description: "You found the hidden treasure! Congratulations!", choices: [], nextNodes: [])
        let lostEnding = AdventureNode(description: "You got lost in the forest forever. Game over.", choices: [], nextNodes: [])
        let monsterEnding = AdventureNode(description: "A wild monster defeated you! Game over.", choices: [], nextNodes: [])
        
        // Layer 2
        let riverNode = AdventureNode(
            description: "You reach a river. Do you swim across, build a raft, or go back?",
            choices: ["Swim", "Build a raft", "Go back"],
            nextNodes: [monsterEnding, treasureEnding, nil]
        )
        
        let caveNode = AdventureNode(
            description: "You enter a dark cave. Do you light a torch, go deeper blindly, or leave?",
            choices: ["Light torch", "Go deeper blindly", "Leave"],
            nextNodes: [treasureEnding, monsterEnding, nil]
        )
        
        let mountainNode = AdventureNode(
            description: "You start climbing the mountain. Do you take the safe path, the risky path, or rest?",
            choices: ["Safe path", "Risky path", "Rest"],
            nextNodes: [treasureEnding, monsterEnding, nil]
        )
        
        // Layer 1 - Start
        start = AdventureNode(
            description: "You are in a mysterious forest. Which path do you take?",
            choices: ["River path", "Cave path", "Mountain path"],
            nextNodes: [riverNode, caveNode, mountainNode]
        )
    }
}
