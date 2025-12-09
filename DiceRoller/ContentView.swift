//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-03 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var NumberDot1 = 1
    @State private var NumberDot2 = 1
    @State private var NumberDot3 = 1

    var body: some View {
        VStack{
            Text("ทอยเต๋า")
                .font(.system(size: 40))
                .bold()
                .padding()
            
            HStack{
                VStack{
                    Image(systemName: "die.face.\(NumberDot1).fill")
                        .font(.system(size: 100))
                    
                    
                    Button(action :{
                        
                        withAnimation{
                            NumberDot1 = Int.random(in: 1...6)
                        }
                    },
                           label :{
                        Text("Roll")
                    })
                    .buttonStyle(.bordered)
                }
                VStack{
                    Image(systemName: "die.face.\(NumberDot2).fill")
                        .font(.system(size: 100))
                    
                    
                    Button(action :{
                        
                        withAnimation{
                            NumberDot2 = Int.random(in: 1...6)
                        }
                    },
                           label :{
                        Text("Roll")
                    })
                    .buttonStyle(.bordered)
                }
                VStack{
                    Image(systemName: "die.face.\(NumberDot3).fill")
                        .font(.system(size: 100))
                    
                    
                    Button(action :{
                        
                        withAnimation{
                            NumberDot3 = Int.random(in: 1...6)
                        }
                    },
                           label :{
                        Text("Roll")
                    })
                    .buttonStyle(.bordered)
                }
            }
            
            Text("\(NumberDot1 + NumberDot2 + NumberDot3)")
                .font(.system(size: 70))
            
            Button(action: {
                withAnimation{
                    NumberDot1 = 1
                    NumberDot2 = 1
                    NumberDot3 = 1
                }
            }, label: {
                Text("Reset")
                    .underline()
            })
        }
    }
}

#Preview {
    ContentView()
}
