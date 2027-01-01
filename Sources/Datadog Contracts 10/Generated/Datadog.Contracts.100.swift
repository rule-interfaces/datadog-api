public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Siem.IocExplorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Triage: Triage.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts10.V2.Security.Siem.IocExplorer.Triage.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.IoCTriageWriteResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Triage: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Triage.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/siem/ioc-explorer/triage"
        HTTP.Body.json(DatadogContracts10.V2.Security.Siem.IocExplorer.Triage.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Triage {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Triage.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IoCTriageWriteRequestData

        public init(data: Datadog.IoCTriageWriteRequestData) {
            self.data = data
        }
    }
}
