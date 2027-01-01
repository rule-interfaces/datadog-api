public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18

extension Datadog.Path.V2.Rum.Application {
    public struct RetentionFilterSuggestions: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Application {
    public var retentionFilterSuggestions: Datadog.Path.V2.Rum.Application.RetentionFilterSuggestions { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilterSuggestions {
    public func list() async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterSuggestionsResponse { try await self.contract.v2.rum.applications.retentionFilterSuggestions.list(id: self.id) }
}
