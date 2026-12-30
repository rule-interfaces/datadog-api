public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts18.V2.Rum.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionFilterSuggestions: RetentionFilterSuggestions.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterSuggestionsResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilterSuggestions: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Applications.RetentionFilterSuggestions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/applications"
        \.id
        "retention_filter_suggestions"
    }
}
