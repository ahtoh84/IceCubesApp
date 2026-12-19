import Env
import Models
import NetworkClient
import StatusKit
import SwiftUI

struct FavoritesTab {
  let id = "favorites"
  let iconName = "star"
  let accessibilityLabel: LocalizedStringKey = "accessibility.tabs.profile.picker.favorites"
  let isAvailableForCurrentUser = true
  let isAvailableForOtherUsers = false

  func createFetcher(accountId: String, client: MastodonClient, isCurrentUser: Bool)
    -> any StatusesFetcher
  {
    AccountLinkPaginatedTabFetcher(
      accountId: accountId,
      client: client,
      isCurrentUser: isCurrentUser,
      kind: .favorites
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

extension FavoritesTab: @MainActor AccountTabProtocol {}
