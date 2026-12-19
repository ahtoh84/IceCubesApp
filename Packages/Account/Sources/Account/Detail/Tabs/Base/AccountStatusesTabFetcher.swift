import Env
import Foundation
import Models
import NetworkClient
import StatusKit

@MainActor
@Observable
class AccountStatusesTabFetcher: AccountTabFetcher {
  struct Query {
    var onlyMedia = false
    var excludeReplies = true
    var excludeReblogs = true
    var displayFilter: ((Status) -> Bool)?
  }

  private let query: Query
  private var fetchedStatuses: [Status] = []

  init(accountId: String, client: MastodonClient, isCurrentUser: Bool, query: Query) {
    self.query = query
    super.init(accountId: accountId, client: client, isCurrentUser: isCurrentUser)
  }

  override func fetchNewestStatuses(pullToRefresh: Bool) async {
    do {
      statusesState = .loading
      fetchedStatuses = try await client.get(endpoint: endpoint(sinceId: nil))
      StatusDataControllerProvider.shared.updateDataControllers(
        for: fetchedStatuses, client: client)
      updateStatusesState(
        with: displayedStatuses(from: fetchedStatuses),
        hasMore: fetchedStatuses.count >= 20)
    } catch {
      statusesState = .error(error: .noData)
    }
  }

  override func fetchNextPage() async throws {
    guard let lastId = fetchedStatuses.last?.id else { return }

    let newStatuses: [Status] = try await client.get(endpoint: endpoint(sinceId: lastId))
    fetchedStatuses.append(contentsOf: newStatuses)
    StatusDataControllerProvider.shared.updateDataControllers(for: newStatuses, client: client)
    updateStatusesState(
      with: displayedStatuses(from: fetchedStatuses),
      hasMore: newStatuses.count >= 20)
  }

  private func endpoint(sinceId: String?) -> Endpoint {
    Accounts.statuses(
      id: accountId,
      sinceId: sinceId,
      tag: nil,
      onlyMedia: query.onlyMedia,
      excludeReplies: query.excludeReplies,
      excludeReblogs: query.excludeReblogs,
      pinned: nil
    )
  }

  private func displayedStatuses(from statuses: [Status]) -> [Status] {
    guard let displayFilter = query.displayFilter else { return statuses }
    return statuses.filter(displayFilter)
  }
}
