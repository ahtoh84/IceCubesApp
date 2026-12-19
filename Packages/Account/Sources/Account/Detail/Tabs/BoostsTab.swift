import Env
import Models
import NetworkClient
import StatusKit
import SwiftUI

struct BoostsTab {
  let id = "boosts"
  let iconName = "arrow.2.squarepath"
  let accessibilityLabel: LocalizedStringKey = "accessibility.tabs.profile.picker.boosts"
  let isAvailableForCurrentUser = true
  let isAvailableForOtherUsers = true

  func createFetcher(accountId: String, client: MastodonClient, isCurrentUser: Bool)
    -> any StatusesFetcher
  {
    AccountStatusesTabFetcher(
      accountId: accountId,
      client: client,
      isCurrentUser: isCurrentUser,
      query: .init(
        excludeReplies: true,
        excludeReblogs: false,
        displayFilter: { $0.reblog != nil }
      )
    )
  }

  func makeView(
    fetcher: any StatusesFetcher, client: MastodonClient, routerPath: RouterPath, account: Account?
  ) -> some View {
    AnyStatusesListView(
      fetcher: fetcher,
      client: client,
      routerPath: routerPath
    )
  }
}

extension BoostsTab: @MainActor AccountTabProtocol {}
