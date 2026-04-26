//
//  ContentView.swift
//  Slot machine
//
//  Created by Siddhant Yadav on 14/04/26.
//

import SwiftUI

struct Hexagon: Shape {
    func path(in rect: CGRect) -> Path {
        
        return Path { path in
            let p1 = CGPoint(x:0,y:20)
            let p2 = CGPoint(x:0,y:rect.height-20)
            let p3 = CGPoint(x:rect.width/2,y:rect.height)
            let p4 = CGPoint(x:rect.width,y:rect.height-20)
            let p5 = CGPoint(x:rect.width,y:20)
            let p6 = CGPoint(x:rect.width/2,y:0)
            
            path.move(to: p6)
            
            path.addArc(tangent1End: p1, tangent2End: p2, radius: 0)
            path.addArc(tangent1End: p2, tangent2End: p3, radius: 0)
            path.addArc(tangent1End: p3, tangent2End: p4, radius: 0)
            path.addArc(tangent1End: p4, tangent2End: p5, radius: 0)
            path.addArc(tangent1End: p5, tangent2End: p6, radius: 0)

        }
    }
}

enum choice : Int,Identifiable {
    var id: Int{
        rawValue
    }
    case success, failure
}

struct ContentView: View {
    
    @State public var symbols = ["eating","happy","love"]
    @State public var numbers = [0,1,2]
    @State public var counter = 0
    @State public var showingAlert : choice?
    
    var body: some View {
        ZStack{
            Image("sunshine")
                .resizable()
                .ignoresSafeArea()
            VStack(alignment:.center,spacing: 30){
                HStack{
                    Image("fire")
                        .resizable()
                        .scaledToFit()
                        .shadow(color: .orange, radius: 5,y: 3)
                    Text("Slot machine")
                        .font(.system(size: 30))
                        .fontWeight(.black)
                        .shadow(color: .orange, radius: 1,y: 3)
                    Image("fire")
                        .resizable()
                        .scaledToFit()
                        .shadow(color: .orange, radius: 5,y: 3)
                }.frame(width: .infinity,height: 50,alignment: .center)
                HStack{
                    Text("Remaining turns : ")
                        .font(.system(size: 20))
                        .fontWeight(.black)
                        .shadow(color: .orange, radius: 1,y: 3)
                    Text("\(6-counter)")
                        .font(.system(size: 20))
                        .fontWeight(.black)
                        .shadow(color: .orange, radius: 1,y: 3)
                }
                HStack(spacing:40){
                    Hexagon()
                        .fill(.gray.opacity(0.5))
                        .shadow(color: .orange, radius: 5,x:5,y:5)
                        .frame(width: 100, height: 110)
                        .overlay(
                            Image(symbols[numbers[0]])
                                .resizable()
                                .scaledToFit()
                                .frame(height: 70)
                        )
                    Hexagon()
                        .fill(.gray.opacity(0.5))
                        .shadow(color: .orange, radius: 5,x:5,y:5)
                        .frame(width: 100, height: 110)
                        .overlay(
                            Image(symbols[numbers[1]])
                                .resizable()
                                .scaledToFit()
                                .frame(height: 70)
                        )
                }
                Hexagon()
                    .fill(Color.gray.opacity(0.5))
                    .frame(width:100, height: 110)
                    .shadow(color:.orange, radius: 5,x:5,y:5)
                    .overlay(
                        Image(symbols[numbers[2]])
                            .resizable()
                            .scaledToFit()
                            .frame(height: 70)
                    )
                HStack(spacing:40){
                    Hexagon()
                        .fill(.gray.opacity(0.5))
                        .shadow(color: .orange, radius: 5,x:5,y:5)
                        .frame(width: 100, height: 110)
                        .overlay(
                            Image(symbols[numbers[0]])
                                .resizable()
                                .scaledToFit()
                                .frame(height: 70)
                        )
                    Hexagon()
                        .fill(.gray.opacity(0.5))
                        .shadow(color: .orange, radius: 5,x:5,y:5)
                        .frame(width: 100, height: 110)
                        .overlay(
                            Image(symbols[numbers[0]])
                                .resizable()
                                .scaledToFit()
                                .frame(height: 70)
                        )
                }
                Button{
                    self.numbers[0] = Int.random(in: 0...self.symbols.count - 1)
                    self.numbers[1] = Int.random(in: 0...self.symbols.count - 1)
                    self.numbers[2] = Int.random(in: 0...self.symbols.count - 1)
                    
                    counter += 1
                    
                    if numbers[0] == numbers[1] && numbers[0] == numbers[2]{
                        self.showingAlert = .success
                        counter = 0
                    }
                    
                    if counter > 5 {
                        self.showingAlert = .failure
                        counter = 0
                        
                    }

                }label: {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color("CYellow"))
                        .overlay(
                            Text("SPIN")
                                .font(.title)
                                .fontWeight(.black)
                                .foregroundColor(.black)
                        )
                        .frame(width: 200,height: 70)
                        .shadow(radius: 5,x:5,y:5)
                }
            }
        }.alert(item: $showingAlert) { alert -> Alert in
            
            switch alert {
            case .success:
                return Alert(
                    title: Text("You won!!!"),
                    message: Text("Born with the charm"),
                    dismissButton: .cancel{
                        numbers = [0, 1, 2]
                    })
            case .failure:
                return Alert(
                    title: Text("Oopsssss!!"),
                    message: Text("Better luck next time"),
                    dismissButton: .cancel{
                        numbers = [0, 1, 2]
                    })
            }
            
        }
    }
}

#Preview {
    ContentView()
}
