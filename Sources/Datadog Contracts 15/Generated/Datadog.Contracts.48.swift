import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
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
    public struct Responders: Responders.Interface, Sendable {
        public protocol Interface {
            func get(scheduleId: String, _ query: DatadogContracts15.V2.OnCall.Schedules.Responders.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.ScheduleOnCallResponders
        }
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Responders: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Schedules.Responders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/schedules"
        \.scheduleId
        "responders"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Schedules.Responders.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Schedules.Responders {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Schedules.Responders.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?
        @Named("filter[position]")
        public var filterPosition: String?
        @Named("filter[at_ts]")
        public var filterAtTs: String?

        public init(include: String? = nil, filterPosition: String? = nil, filterAtTs: String? = nil) {
            self.include = include
            self.filterPosition = filterPosition
            self.filterAtTs = filterAtTs
        }
    }
}
