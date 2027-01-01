public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_22
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            func replace(caseId: String, _ request: DatadogContracts1.V2.CasesValue.Insights.Request.Replace) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func delete(caseId: String, _ request: DatadogContracts1.V2.CasesValue.Insights.Request.Delete) async throws(Datadog.Failure) -> Datadog.CaseResponse
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Insights: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Insights.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("api/v2/cases/types/{}", "api/v2/cases/views/{}")
        "api/v2/cases"
        \.caseId
        "insights"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Insights.Request.Replace.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Insights.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v2/cases/link/{}", "api/v2/cases/projects/{}", "api/v2/cases/types/{}", "api/v2/cases/views/{}")
        "api/v2/cases"
        \.caseId
        "insights"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Insights.Request.Delete.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Insights {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Insights.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseInsightsData

        public init(data: Datadog.CaseInsightsData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Insights.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseInsightsData

        public init(data: Datadog.CaseInsightsData) {
            self.data = data
        }
    }
}
