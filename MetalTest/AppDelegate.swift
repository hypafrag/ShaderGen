//
//  AppDelegate.swift
//  MetalTest
//
//  Created by Dmitry Dyachenko on 10/03/2019.
//  Copyright © 2019 coons.club. All rights reserved.
//

import Cocoa

@NSApplicationMain
class AppDelegate: NSObject, NSApplicationDelegate {

	func applicationDidFinishLaunching(_ aNotification: Notification) {
		do {
			let glsl = TestShader(generator: SGGLSLShaderGen())
			let code = try glsl.generate()
			do {
				try code.write(to: URL(fileURLWithPath: "/Users/hypafrag/Desktop/vs.glsl"), atomically: true, encoding: .utf8)
			} catch let error {
				NSLog("\(error)")
			}
			NSLog(code)
		} catch let error {
			NSLog("\(error)")
		}
	}

	func applicationWillTerminate(_ aNotification: Notification) {
		// Insert code here to tear down your application
	}


}

