//
//  AppConstants.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 20/01/26.
//


enum AppConstants {
    enum Alert {
        static let networkTitle = "No Internet Connection"
        static let networkMessage = "Please check your internet connection and try again."

        static let apiErrorTitle = "Something Went Wrong"
        static let apiErrorMessage = "We couldn’t load data at the moment. Please try again."

        static let jailbreakTitle = "Security Risk Detected"
        static let jailbreakMessage =
        "This device appears to be jailbroken. For security reasons, app wont work on this device."
        
        static let genericErrorTitle = "Something Went Wrong"
        static let genericErrorMessage = "We couldn’t complete your request at the moment. Please try again."
        
        enum Buttons {
            static let ok = "OK"
            static let retry = "Retry"
        }
    }
    
    enum Progress {
        static let loadingMessage = "Loading..."
    }
    
    enum Navigation {
        static let postListTitle = "Posts"
        static let postDetailTitle = "Post Details"
        
        enum Buttons {
            static let back = "Back"
        }
    }
}
