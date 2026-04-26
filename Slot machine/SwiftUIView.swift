//
//  SwiftUIView.swift
//  Slot machine
//
//  Created by Siddhant Yadav on 18/04/26.
//

import SwiftUI

struct Hexagonal: Shape {
    func path(in rect: CGRect) -> Path {
        
        return Path { path in
            let p1 = CGPoint(x:0,y:50)
            let p2 = CGPoint(x:0,y:rect.height-50)
            let p3 = CGPoint(x:rect.width/2,y:rect.height)
            let p4 = CGPoint(x:rect.width,y:rect.height-50)
            let p5 = CGPoint(x:rect.width,y:50)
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

#Preview {
    Hexagonal().fill(Color.red)
        .frame(width: 200, height: 250)
       
}
