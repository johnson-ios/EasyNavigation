
import XCTest
@testable import EasyNavigation

final class NavigationRouterTests: XCTestCase {

    @MainActor
    func testPushNavigation() {
        let router = EasyNavigationRouter()

        router.push("Home")
        router.push("Product")

        XCTAssertEqual(router.navigationCount, 2)
        XCTAssertFalse(router.isRoot)
    }

    @MainActor
    func testPopNavigation() {
        let router = EasyNavigationRouter()

        router.push("Home")
        router.push("Product")

        router.pop()

        XCTAssertEqual(router.navigationCount, 1)
    }

    @MainActor
    func testPopToRoot() {
        let router = EasyNavigationRouter()

        router.push("Home")
        router.push("Product")
        router.push("Checkout")

        router.popToRoot()

        XCTAssertEqual(router.navigationCount, 0)
        XCTAssertTrue(router.isRoot)
    }

    @MainActor
    func testPopMultipleScreens() {
        let router = EasyNavigationRouter()

        router.push("Home")
        router.push("Product")
        router.push("Checkout")

        router.pop(2)

        XCTAssertEqual(router.navigationCount, 1)
    }

    @MainActor
    func testPopMoreThanAvailableScreens() {
        let router = EasyNavigationRouter()

        router.push("Home")
        router.pop(5)

        XCTAssertEqual(router.navigationCount, 0)
        XCTAssertTrue(router.isRoot)
    }
}
