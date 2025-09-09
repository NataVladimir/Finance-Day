//
//  ContentView.swift
//  FinaceDay
//
//  Created by Natã Campos on 25/08/25.
//

import SwiftUI

struct UIKitHostView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        AppCoordinator().start()
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) { }
}

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
