//
//  JailbreakDetectorTests.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 11/01/26.
//

import XCTest
@testable import SecureListApp

@MainActor
final class JailbreakDetectorTests: XCTestCase {

    private var securityChecker: DeviceSecurityChecking!

    override func setUp() {
        super.setUp()
        securityChecker = JailbreakDetector()
    }
    
    func test_jailbreakDetector_returnsSafeOnSimulator() {
        let status = securityChecker.check()
        XCTAssertEqual(status, .safe)
    }
}
