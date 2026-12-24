import FrugaExampleUI
import FrugaIntegration
import SwiftUI

/// macOS integration, the same steps as the SwiftUI example:
/// 1. `AppComposition` reads the Fruga settings and builds the clients once.
/// 2. `installClients(_:)` puts them in the environment at the root.
/// 3. `HomeHost` shows Home; its button opens Relay in a sheet.
///
/// Bank linking with Plaid LinkKit is iOS only. On macOS the SDK opens bank
/// linking in the browser, so this app needs no Associated Domains.
@main
struct MacExampleApp: App {
  private let composition = AppComposition.load()

  var body: some Scene {
    WindowGroup {
      Group {
        switch composition {
        case .success(let composition):
          HomeHost(user: composition.user)
            .installClients(composition.clients)
        case .failure(let error):
          ConfigurationProblemScreen(error: error)
        }
      }
      .frame(minWidth: 480, minHeight: 560)
    }
  }
}
