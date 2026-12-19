import Env
import Foundation
import Models
import NetworkClient
import StatusKit

@MainActor
@Observable
class AccountLinkPaginatedTabFetcher: AccountTabFetcher {
  enum Kind {
    case favorites
    case bookmarks

    func endpoint(sinceId: String?) -> Endpoint {
      switch self {
      case .favorites:
        Accounts.favorites(sinceId: sinceId)
      case .bookmarks:
        Accounts.bookmarks(sinceId: sinceId)
      }
    }
  }

  private let kind: Kind
  private var nextPage: LinkHandler?

  init(accountId: String, client: MastodonClient, isCurrentUser: Bool, kind: Kind) {
    self.kind = kind
    super.init(accountId: accountId, client: client, isCurrentUser: isCurrentUser)
  }

  override func fetchNewestStatuses(pullToRefresh: Bool) async {
    do {
      statusesState = .loading
      let result: ([Status], LinkHandler?) = try await client.getWithLink(
        endpoint: kind.endpoint(sinceId: nil)
      )
      statuses = result.0
      nextPage = result.1
      StatusDataControllerProvider.shared.updateDataControllers(for: statuses, client: client)
      updateStatusesState(with: statuses, hasMore: nextPage != nil)
    } catch {
      statusesState = .error(error: .noData)
    }
  }

  override func fetchNextPage() async throws {
    guard let nextPageId = nextPage?.maxId else { return }

    let result: ([Status], LinkHandler?) = try await client.getWithLink(
      endpoint: kind.endpoint(sinceId: nextPageId)
    )
    let newStatuses = result.0
    nextPage = result.1
    statuses.append(contentsOf: newStatuses)
    StatusDataControllerProvider.shared.updateDataControllers(for: newStatuses, client: client)
    updateStatusesState(with: statuses, hasMore: nextPage != nil)
  }
}
