import Models
import NetworkClient
import Testing

@testable import Env

@MainActor
struct StatusDataControllerProviderTests {
  @Test
  func reusesControllerWhileItIsAlive() {
    let provider = StatusDataControllerProvider()
    let client = MastodonClient(server: "mastodon.social")
    let status = Status.placeholder()

    let first = provider.dataController(for: status, client: client)
    let second = provider.dataController(for: status, client: client)

    #expect(first === second)
    #expect(provider.cachedControllerCount == 1)
  }

  @Test
  func releasesUnusedControllers() {
    let provider = StatusDataControllerProvider()
    let client = MastodonClient(server: "mastodon.social")
    weak var released: StatusDataController?

    do {
      let status = Status.placeholder()
      let controller = provider.dataController(for: status, client: client)
      released = controller
      #expect(released != nil)
    }

    #expect(released == nil)
  }

  @Test
  func clearRemovesCachedControllers() {
    let provider = StatusDataControllerProvider()
    let client = MastodonClient(server: "mastodon.social")
    let status = Status.placeholder()
    let controller = provider.dataController(for: status, client: client)

    provider.clear()

    #expect(provider.cachedControllerCount == 0)
    let replacement = provider.dataController(for: status, client: client)
    #expect(replacement !== controller)
  }
}
