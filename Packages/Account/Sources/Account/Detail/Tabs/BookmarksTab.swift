import Env
import Models
import NetworkClient
import StatusKit
import SwiftUI

struct BookmarksTab {
  let id = "bookmarks"
  let iconName = "bookmark"
  let accessibilityLabel: LocalizedStringKey = "accessibility.tabs.profile.picker.bookmarks"
  let isAvailableForCurrentUser = true
  let isAvailableForOtherUsers = false

  func createFetcher(accountId: String, client: MastodonClient, isCurrentUser: Bool)
    -> any StatusesFetcher
  {
    AccountLinkPaginatedTabFetcher(
      accountId: accountId,
      client: client,
      isCurrentUser: isCurrentUser,
      kind: .bookmarks
    )
  }

  @ViewBuilder func makeView(
    fetcher: any StatusesFetcher, client: MastodonClient, routerPath: RouterPath, account: Account?
  ) -> some View {
    AnyStatusesListView(
      fetcher: fetcher,
      client: client,
      routerPath: routerPath
    )
  }
}

extension BookmarksTab: @MainActor AccountTabProtocol {}
