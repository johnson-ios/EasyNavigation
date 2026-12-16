//
//  File.swift
//  EasyNavigation
//
//  Created by johnson on 16/12/26.
//
 


import SwiftUI
import Combine

@MainActor
public final class EasyNavigationRouter: ObservableObject {

    @Published public var path: [EasyNavigationRoute] = []

    public init() {}

    // MARK: - Push Without Model

    public func push(_ screenName: String) {
        path.append(
            EasyNavigationRoute(screenName: screenName)
        )
    }

    // MARK: - Push With Generic Model

    public func push<T: Hashable>(
        _ screenName: String,
        model: T
    ) {
        path.append(
            EasyNavigationRoute(
                screenName: screenName,
                model: model
            )
        )
    }

    // MARK: - Pop

    public func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    // MARK: - Pop Multiple

    public func pop(_ count: Int) {
        guard count > 0 else { return }

        path.removeLast(min(count, path.count))
    }

    // MARK: - Pop To Root

    public func popToRoot() {
        path.removeAll()
    }

    // MARK: - Pop To Named Screen

    public func popTo(_ screenName: String) {
        guard let index = path.lastIndex(where: {
            $0.screenName == screenName
        }) else { return }

        path = Array(path.prefix(index + 1))
    }

    // MARK: - Replace Complete Stack

    public func replaceAll(_ screenName: String) {
        path = [
            EasyNavigationRoute(screenName: screenName)
        ]
    }

    // MARK: - Replace With Model

    public func replaceAll<T: Hashable>(
        _ screenName: String,
        model: T
    ) {
        path = [
            EasyNavigationRoute(
                screenName: screenName,
                model: model
            )
        ]
    }

    public var isRoot: Bool {
        path.isEmpty
    }

    public var navigationCount: Int {
        path.count
    }
}
