public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts16.V2.Org.Disable.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.CustomerOrgDisableResponse
        }
    }
}

extension DatadogContracts16.V2.Org.Disable: HTTP.Interface {}

extension DatadogContracts16.V2.Org.Disable.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/org/disable"
        HTTP.Body.json(DatadogContracts16.V2.Org.Disable.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.Org.Disable {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.Org.Disable.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomerOrgDisableRequestData

        public init(data: Datadog.CustomerOrgDisableRequestData) {
            self.data = data
        }
    }
}
