public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.Dem.Journeys.Inferred {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.DemSearchInferredJourneysResponse
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Search: HTTP.Interface {}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dem/journeys/inferred/search"
        HTTP.Query.form(DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Search {
    public enum RequestValues {}
}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var status: DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery.Status?
        public var q: String?
        public var appId: String?

        public init(status: DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery.Status? = nil, q: String? = nil, appId: String? = nil) {
            self.status = status
            self.q = q
            self.appId = appId
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery.Status {
    public var description: String { rawValue }
}

extension DatadogContracts3.V2.Dem.Journeys.Inferred.Search.RequestValues.CallAsFunctionQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case candidate
        case ignored
    }
}
