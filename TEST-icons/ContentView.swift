//
//  ContentView.swift
//  TEST-icons
//
//  Created by Holger Krupp on 03.03.25.
//

import SwiftUI

struct ContentView: View {
    @Binding var document: TEST_iconsDocument

    var body: some View {
        TextEditor(text: $document.text)
    }
}

#Preview {
    ContentView(document: .constant(TEST_iconsDocument()))
}
