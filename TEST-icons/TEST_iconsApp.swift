//
//  TEST_iconsApp.swift
//  TEST-icons
//
//  Created by Holger Krupp on 03.03.25.
//

import SwiftUI

@main
struct TEST_iconsApp: App {
    var body: some Scene {
        DocumentGroup(newDocument: TEST_iconsDocument()) { file in
            ContentView(document: file.$document)
        }
    }
}
