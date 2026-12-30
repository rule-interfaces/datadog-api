public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2.Monitor.Template {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts15.V2.Monitor.Template.Validate.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.Monitor.Template.Validate: HTTP.Interface {}

extension DatadogContracts15.V2.Monitor.Template.Validate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/monitor/template/validate"
        HTTP.Body.json(DatadogContracts15.V2.Monitor.Template.Validate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts15.V2.Monitor.Template.Validate {
    public enum RequestValues {}
}

extension DatadogContracts15.V2.Monitor.Template.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorUserTemplateCreateData

        public init(data: Datadog.MonitorUserTemplateCreateData) {
            self.data = data
        }
    }
}
