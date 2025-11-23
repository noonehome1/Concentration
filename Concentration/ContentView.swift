//
//  ContentView.swift
//  Concentration
//
//  Created by Paul Wagstaff on 2025-11-22.
//

import SwiftUI
import AVFAudio

struct ContentView: View {
    // Static Messages
    private static var notAMatchMessage: String = "❌ Not a Match, Try Again"
    private static var youGuessedThemAllMessage: String = "You Guessed Them All!"
    @State private static var youFoundAMatchMessage: String = "✅ You Found a Match!"
    @State private static var defaultMessage: String = ""
    
    // Game State
    @State private var totalGuesses: Int = 0
    @State private var gameMessage: String = ""
    @State private var tiles = ["🚀","🌶️", "🦅","🐢","🦋","🌮","🍕","🦄"]
    @State private var emojiShowing: [Bool] = Array(repeating: false, count: 16)
    @State private var guesses: [Int] = []
    @State private var buttonColor: Color = .mint
    @State private var showButton: Bool = false
    @State private var disableButtons: Bool = false

    // Sound Support
    @State private var audioPlayer: AVAudioPlayer!
    
    private var tileBack: String = "⚪️"
    
    
    fileprivate func checkForMatch() {
        if (tiles[guesses[0]] == tiles[guesses[1]]) {
            playSound(soundName: "correct")
            gameMessage = ContentView.youFoundAMatchMessage
            buttonColor = .mint
        } else {
            playSound(soundName: "wrong")
            gameMessage = ContentView.notAMatchMessage
            buttonColor = .red
        }
        showButton = true
        playSound(soundName: "ta-da")
        if !emojiShowing.contains(false) {
            gameMessage = Self.youGuessedThemAllMessage
        }
    }
    
    fileprivate func buttonTapped(_ index: Int) {
        playSound(soundName: "tile-flip")
        if (!emojiShowing[index]) {
            emojiShowing[index] = true
            totalGuesses += 1
            guesses.append(index)
            print("Guesses: \(guesses)")
            print("emojisShowing: \(emojiShowing)")
            if guesses.count == 2 {
                disableButtons = true
                checkForMatch()
            }
        }
    }
    
    var body: some View {
        VStack {
            Text("Total Guesses: \(totalGuesses)")
                .font(.largeTitle)
                .fontWeight(.black)
                .padding(.bottom)
            
            Spacer()
            
            VStack {
                HStack {
                    Button(emojiShowing[0] ? tiles[0] : tileBack) {
                        let index: Int = 0
                        buttonTapped(index)
                    }
                    Button(emojiShowing[1] ? tiles[1] : tileBack) {
                        let index: Int = 1
                        buttonTapped(index)
                    }
                    Button(emojiShowing[2] ? tiles[2] : tileBack) {
                        let index: Int = 2
                        buttonTapped(index)
                    }
                    Button(emojiShowing[3] ? tiles[3] : tileBack) {
                        let index: Int = 3
                        buttonTapped(index)
                    }
                }

                HStack {
                    Button(emojiShowing[4] ? tiles[4] : tileBack) {
                        let index: Int = 4
                        buttonTapped(index)
                    }
                    Button(emojiShowing[5] ? tiles[5] : tileBack) {
                        let index: Int = 5
                        buttonTapped(index)
                    }
                    Button(emojiShowing[6] ? tiles[6] : tileBack) {
                        let index: Int = 6
                        buttonTapped(index)
                    }
                    Button(emojiShowing[7] ? tiles[7] : tileBack) {
                        let index: Int = 7
                        buttonTapped(index)
                    }
                }
                
                HStack {
                    Button(emojiShowing[8] ? tiles[8] : tileBack) {
                        let index: Int = 8
                        buttonTapped(index)
                    }
                    Button(emojiShowing[9] ? tiles[9] : tileBack) {
                        let index: Int = 9
                        buttonTapped(index)
                    }
                    Button(emojiShowing[10] ? tiles[10] : tileBack) {
                        let index: Int = 10
                        buttonTapped(index)
                    }
                    Button(emojiShowing[11] ? tiles[11] : tileBack) {
                        let index: Int = 11
                        buttonTapped(index)
                    }
                }

                HStack {
                    Button(emojiShowing[12] ? tiles[12] : tileBack) {
                        let index: Int = 12
                        buttonTapped(index)
                    }
                    Button(emojiShowing[13] ? tiles[13] : tileBack) {
                        let index: Int = 13
                        buttonTapped(index)
                    }
                    Button(emojiShowing[14] ? tiles[14] : tileBack) {
                        let index: Int = 14
                        buttonTapped(index)
                    }
                    Button(emojiShowing[15] ? tiles[15] : tileBack) {
                        let index: Int = 15
                        buttonTapped(index)
                    }
                }
            }
            .font(.largeTitle)
            .buttonStyle(.borderedProminent)
            // TODO: Turn this back on to be compliant with the directions
            //            .tint(.white)
            .controlSize(.large)
            .disabled(disableButtons)
            
            Spacer()
            
            Text(gameMessage)
                .font(.largeTitle)
                .multilineTextAlignment(.center)
                .frame(height: 80)
                .minimumScaleFactor(0.5)
            if (showButton) && emojiShowing.contains(false){
                Button("Another Try?") {
                    if !(tiles[guesses[0]] == tiles[guesses[1]]) {
                        emojiShowing[guesses[0]] = false
                        emojiShowing[guesses[1]] = false
                    }
                    guesses.removeAll()
                    gameMessage = Self.defaultMessage
                    disableButtons = false
                    showButton = false
                }
                .font(.title)
                .buttonStyle(.glassProminent)
                .tint(buttonColor)
                .frame(height: 80)
            } else if showButton && !emojiShowing.contains(false) {
                Button("Play Again?") {
                    emojiShowing = Array(repeating: false, count: 16)
                    tiles.shuffle()
                    guesses.removeAll()
                    gameMessage = Self.defaultMessage
                    totalGuesses = 0
                    disableButtons = false
                    showButton = false
                }
                .font(.title)
                .buttonStyle(.glassProminent)
                .tint(.orange)
                .frame(height: 80)
            }
            if guesses.count == 2 {} else {
                Rectangle()
                    .fill(.clear)
                    .frame(height: 80)
            }
        }
        .onAppear() {
            tiles = tiles + tiles
            tiles.shuffle()
            print(tiles.joined(separator: ", "))
        }
    }
    
    func playSound(soundName: String) {
        if (audioPlayer != nil && audioPlayer.isPlaying) {
            audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("😡 Could not read file named \(soundName)")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        } catch {
            print("😡 ERROR: \(error.localizedDescription) creating audioPlayer")
        }
    }
}

#Preview {
    ContentView()
}
