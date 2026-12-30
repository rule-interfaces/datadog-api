public import Datadog_Types
public import Datadog_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Downtime.Cancel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByScope: ByScope.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts22.V1.Downtime.Cancel.ByScope.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.CanceledDowntimesIds
        }
    }
}

extension DatadogContracts22.V1.Downtime.Cancel.ByScope: HTTP.Interface {}

extension DatadogContracts22.V1.Downtime.Cancel.ByScope.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/downtime/cancel/by_scope"
        HTTP.Body.json(DatadogContracts22.V1.Downtime.Cancel.ByScope.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts22.V1.Downtime.Cancel.ByScope {
    public enum RequestValues {}
}

extension DatadogContracts22.V1.Downtime.Cancel.ByScope.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var scope: String

        public init(scope: String) {
            self.scope = scope
        }
    }
}
