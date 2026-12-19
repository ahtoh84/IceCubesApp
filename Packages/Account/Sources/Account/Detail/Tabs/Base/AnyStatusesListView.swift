import SwiftUI
import StatusKit
import NetworkClient
import Env
import Models
import DesignSystem

struct AnyStatusesListView: View {
  let fetcher: any StatusesFetcher
  let client: MastodonClient
  let routerPath: RouterPath
  
  @Environment(Theme.self) private var theme
  
  var body: some View {
    switch fetcher.statusesState {
    case .loading:
      ForEach(Status.placeholders()) { status in
        StatusRowExternalView(
          viewModel: .init(
            status: status,
            client: client,
            routerPath: routerPath,
            filterContext: .account)
        )
        .redacted(reason: .placeholder)
        .allowsHitTesting(false)
      }
    case let .display(statuses, nextPageState):
      ForEach(statuses) { status in
        StatusRowExternalView(
          viewModel: .init(
            status: status,
            client: client,
            routerPath: routerPath,
            filterContext: .account)
        )
      }
      
      if nextPageState == .hasNextPage {
        loadMoreView
          .task {
            await loadMorePages()
          }
      }
    case .error:
      ErrorView(
        title: "status.error.title",
        message: "status.error.loading.message",
        buttonTitle: "action.retry"
      ) {
        Task {
          await fetcher.fetchNewestStatuses(pullToRefresh: false)
        }
      }
      .listRowBackground(theme.primaryBackgroundColor)
      .listRowSeparator(.hidden)
    case .displayWithGaps:
      EmptyView()
    }
  }
  
  private var loadMoreView: some View {
    HStack {
      Spacer()
      ProgressView()
      Spacer()
    }
    .padding()
    .listRowBackground(theme.primaryBackgroundColor)
  }

  private func loadMorePages() async {
    while !Task.isCancelled {
      guard case .display(_, .hasNextPage) = fetcher.statusesState else { return }

      do {
        try await fetcher.fetchNextPage()
      } catch {
        return
      }

      guard case let .display(updatedStatuses, updatedPaging) = fetcher.statusesState else {
        return
      }

      // Keep paging while a display filter hides an entire fetched page.
      if !updatedStatuses.isEmpty || updatedPaging != .hasNextPage {
        return
      }
    }
  }
}
