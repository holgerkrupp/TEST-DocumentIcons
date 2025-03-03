//
//  TEST_iconsDocument.swift
//  TEST-icons
//
//  Created by Holger Krupp on 03.03.25.
//

import SwiftUI
import UniformTypeIdentifiers

extension UTType {
    static var exampleText: UTType {
        UTType(importedAs: "com.example.plain-text")
    }
}


struct TEST_iconsDocument: FileDocument {
    var text: String

    init(text: String = "Hello, world!") {
        self.text = text
    }

    static var readableContentTypes: [UTType] {
        [UTType(filenameExtension: "httprequest") ?? .json, UTType(filenameExtension: "request")!]
    }
    static var writableContentTypes: [UTType] {
        [UTType(filenameExtension: "httprequest") ?? .json]
    }
    init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents,
              let string = String(data: data, encoding: .utf8)
        else {
            throw CocoaError(.fileReadCorruptFile)
        }
        text = string
    }
    
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        let data = text.data(using: .utf8)!
        return .init(regularFileWithContents: data)
    }
}
