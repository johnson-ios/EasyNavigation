//
//  NavigationStackView.swift
//  EasyNavigation
//
//  Created by johnson on 16/12/26.
//



import SwiftUI

@MainActor
public final class EasyNavigationRegistry: ObservableObject {

    private var destinations: [
        String: (AnyHashable?) -> AnyView
    ] = [:]

    public init() {}

    // MARK: - Register Screen Without Model

    public func register<Destination: View>(
        _ screenName: String,
        @ViewBuilder destination: @escaping () -> Destination
    ) {

        destinations[screenName] = { _ in
            AnyView(destination())
        }
    }

    // MARK: - Register Screen With Model

    public func register<
        Model: Hashable,
        Destination: View
    >(
        _ screenName: String,
        model: Model.Type,
        @ViewBuilder destination: @escaping (Model) -> Destination
    ) {

        destinations[screenName] = { value in

            guard let model = value?.base as? Model else {
                return AnyView(
                    Text("Invalid model for \(screenName)")
                )
            }

            return AnyView(
                destination(model)
            )
        }
    }

    // MARK: - Resolve Destination

    public func resolve(
        _ route: EasyNavigationRoute
    ) -> AnyView {

        guard let destination = destinations[route.screenName] else {
            return AnyView(
                Text("Destination not registered: \(route.screenName)")
            )
        }

        return destination(route.model)
    }
}
