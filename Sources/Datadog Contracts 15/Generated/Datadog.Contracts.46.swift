import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.OnCall.Schedules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnCall: OnCall.Interface, Sendable {
        public protocol Interface {
            func get(scheduleId: String, _ query: DatadogContracts15.V2.OnCall.Schedules.OnCall.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.Shift
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.OnCall: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Schedules.OnCall.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/schedules"
        \.scheduleId
        "on-call"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.OnCall.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.OnCall {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Schedules.OnCall.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?
        @Named("filter[at_ts]")
        public var filterAtTs: String?

        public init(include: String? = nil, filterAtTs: String? = nil) {
            self.include = include
            self.filterAtTs = filterAtTs
        }
    }
}
