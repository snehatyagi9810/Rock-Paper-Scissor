//
//  ContentView.swift
//  Rock Paper Scissor
//
//  Created by Sneha Tyagi on 09/01/26.
//

import SwiftUI

struct ContentView: View {
    
    enum Move : String {
        case rock
        case paper
        case scissors
        
    }
    
    enum ResultType : String{
        case win
        case loose
        case draw
        case notStarted
    }
    
    @State private var computerSelection  =  Move.paper
    
    @State private var result = ResultType.notStarted
    
    @State private var score = 0
    var body: some View {
        ZStack{
            VStack{
                Text(computerSelection.rawValue)
                    .padding()
                HStack{
                    Button(Move.rock.rawValue){
                        showingResult(userInput: .rock)
                    }
                    Button(Move.paper.rawValue){
                        showingResult(userInput: .paper)
                    }
                    Button(Move.scissors.rawValue){
                        showingResult(userInput: .scissors)
                    }
                    
                }
                
                Text(result.rawValue)
                    .padding()
                
                Text(score, format: .number)
            }
        }
        
        
    }
    
    func showingResult(userInput: Move){
        computerSelection = [Move.paper, Move.scissors, Move.rock].randomElement()!
        if userInput == computerSelection {
            result = .draw
        } else {
            if userInput == .rock {
                if computerSelection == .scissors {
                    result  = .win
                } else {
                    result = .loose
                }
            } else if  userInput == .paper {
                if computerSelection == .rock {
                    result = .win
                } else {
                    result = .loose
                }
            } else if userInput  == .scissors {
                if computerSelection == .paper {
                    result = .win
                } else {
                    result = .loose
                }
            }
        }
    }
    
    func showinResult() {
        if result.rawValue == "win" {
            score += 1
        } else {
           score -= 1
            
        }
    }
  
}

#Preview {
    ContentView()
}
