public import Datadog_Types
public import Datadog_Types_10
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts23.V1.Monitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CanDelete: CanDelete.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts23.V1.Monitor.CanDelete.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CheckCanDeleteMonitorResponse
        }
    }
}

extension DatadogContracts23.V1.Monitor.CanDelete: HTTP.Interface {}

extension DatadogContracts23.V1.Monitor.CanDelete.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/monitor/can_delete"
        HTTP.Query.form(DatadogContracts23.V1.Monitor.CanDelete.Request.GetQuery.self)
    }
}

extension DatadogContracts23.V1.Monitor.CanDelete {
    public enum Request {}
}

extension DatadogContracts23.V1.Monitor.CanDelete.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var monitorIds: Datadog.Joined<Int64>

        public init(monitorIds: Datadog.Joined<Int64>) {
            self.monitorIds = monitorIds
        }
    }
}
