//
//  NavigationDestination.swift
//  EasyNavigation
//
//  Created by johnson on 16/12/26.
//


import SwiftUI
 

public struct EasyNavigationRoute: Hashable {

    public let screenName: String
    public let model: AnyHashable?

    public init(screenName: String) {
        self.screenName = screenName
        self.model = nil
    }

    public init<T: Hashable>(
        screenName: String,
        model: T
    ) {
        self.screenName = screenName
        self.model = AnyHashable(model)
    }

    public func containsViewName(_ substring: String) -> Bool {
        screenName.contains(substring)
    }
}
