import Env
import Models
import NetworkClient
import StatusKit
import SwiftUI

struct RepliesTab {
  let id = "replies"
  let iconName = "bubble.left.and.bubble.right"
  let accessibilityLabel: LocalizedStringKey = "accessibility.tabs.profile.picker.posts-and-replies"
  let isAvailableForCurrentUser = true
  let isAvailableForOtherUsers = true

  func createFetcher(accountId: String, client: MastodonClient, isCurrentUser: Bool)
    -> any StatusesFetcher
  {
    AccountStatusesTabFetcher(
      accountId: accountId,
      client: client,
      isCurrentUser: isCurrentUser,
      query: .init(excludeReplies: false, excludeReblogs: true)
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

extension RepliesTab: @MainActor AccountTabProtocol {}
