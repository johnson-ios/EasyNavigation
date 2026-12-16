//
//  File.swift
//  EasyNavigation
//
//  Created by johnson on 16/12/26.
//


import SwiftUI

@available(iOS 16.0, macOS 13.0, watchOS 9.0, tvOS 16.0, *)
public struct EasyNavigationStack<Root: View>: View {

    @StateObject private var router: EasyNavigationRouter
    @StateObject private var registry: EasyNavigationRegistry

    private let root: Root

    public init(
        @ViewBuilder root: () -> Root,
        destinations: (EasyNavigationRegistry) -> Void
    ) {

        let newRouter = EasyNavigationRouter()
        let newRegistry = EasyNavigationRegistry()

        self.root = root()

        _router = StateObject(
            wrappedValue: newRouter
        )

        _registry = StateObject(
            wrappedValue: newRegistry
        )

        destinations(newRegistry)
    }

    public var body: some View {

        NavigationStack(path: $router.path) {

            root
                .navigationDestination(
                    for: EasyNavigationRoute.self
                ) { route in

                    registry.resolve(route)
                }
        }
        .environmentObject(router)
    }
}
