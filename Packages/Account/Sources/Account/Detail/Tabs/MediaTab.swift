import DesignSystem
import Env
import Models
import NetworkClient
import StatusKit
import SwiftUI

struct MediaTab {
  let id = "media"
  let iconName = "photo.on.rectangle.angled"
  let accessibilityLabel: LocalizedStringKey = "accessibility.tabs.profile.picker.media"
  let isAvailableForCurrentUser = false
  let isAvailableForOtherUsers = true

  func createFetcher(accountId: String, client: MastodonClient, isCurrentUser: Bool)
    -> any StatusesFetcher
  {
    AccountStatusesTabFetcher(
      accountId: accountId,
      client: client,
      isCurrentUser: isCurrentUser,
      query: .init(onlyMedia: true, excludeReplies: true, excludeReblogs: true)
    )
  }

  func makeView(
    fetcher: any StatusesFetcher, client: MastodonClient, routerPath: RouterPath, account: Account?
  ) -> some View {
    MediaTabView(
      fetcher: fetcher as? AccountTabFetcher, client: client, routerPath: routerPath, account: account
    )
  }
}

extension MediaTab: @MainActor AccountTabProtocol {}

private struct MediaTabView: View {
  let fetcher: AccountTabFetcher?
  let client: MastodonClient
  let routerPath: RouterPath
  let account: Account?

  @Environment(Theme.self) private var theme

  var body: some View {
    Group {
      HStack {
        Label("Media Grid", systemImage: "square.grid.2x2")
        Spacer()
        Image(systemName: "chevron.right")
      }
      .onTapGesture {
        if let account {
          routerPath.navigate(
            to: .accountMediaGridView(
              account: account,
              initialMediaStatuses: fetcher?.mediaStatuses ?? []
            )
          )
        }
      }
      #if !os(visionOS)
        .listRowBackground(theme.primaryBackgroundColor)
      #endif

      if let fetcher {
        AnyStatusesListView(
          fetcher: fetcher,
          client: client,
          routerPath: routerPath
        )
      }
    }
  }
}
