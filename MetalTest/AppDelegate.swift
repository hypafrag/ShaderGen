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
			try createShaders()
		} catch let error {
			NSLog("\(error)")
		}
	}

	func applicationWillTerminate(_ aNotification: Notification) {
		// Insert code here to tear down your application
	}


}

