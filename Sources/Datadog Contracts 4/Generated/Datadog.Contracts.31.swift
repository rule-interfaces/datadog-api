import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_21
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.BitsAi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Investigations: Investigations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts4.V2.BitsAi.Investigations.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListInvestigationsResponse
            func create(_ request: DatadogContracts4.V2.BitsAi.Investigations.Request.Create) async throws(Datadog.Failure) -> Datadog.TriggerInvestigationResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.GetInvestigationResponse
        }
    }
}

extension DatadogContracts4.V2.BitsAi.Investigations: HTTP.Interface {}

extension DatadogContracts4.V2.BitsAi.Investigations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/bits-ai/investigations"
        HTTP.Query.form(DatadogContracts4.V2.BitsAi.Investigations.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.BitsAi.Investigations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/bits-ai/investigations"
        HTTP.Body.json(DatadogContracts4.V2.BitsAi.Investigations.Request.Create.self)
    }
}

extension DatadogContracts4.V2.BitsAi.Investigations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/bits-ai/investigations"
        \.id
    }
}

extension DatadogContracts4.V2.BitsAi.Investigations {
    public enum Request {}
}

extension DatadogContracts4.V2.BitsAi.Investigations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[monitor_id]")
        public var filterMonitorId: Int64?

        public init(pageOffset: Int64? = nil, pageLimit: Int64? = nil, filterMonitorId: Int64? = nil) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterMonitorId = filterMonitorId
        }
    }
}

extension DatadogContracts4.V2.BitsAi.Investigations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TriggerInvestigationRequestData

        public init(data: Datadog.TriggerInvestigationRequestData) {
            self.data = data
        }
    }
}
