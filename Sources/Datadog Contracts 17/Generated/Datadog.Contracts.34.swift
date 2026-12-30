public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Print: Print.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts17.V2.Reporting.Print.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.PrintReportResponse
        }
    }
}

extension DatadogContracts17.V2.Reporting.Print: HTTP.Interface {}

extension DatadogContracts17.V2.Reporting.Print.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/reporting/print"
        HTTP.Body.json(DatadogContracts17.V2.Reporting.Print.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts17.V2.Reporting.Print {
    public enum RequestValues {}
}

extension DatadogContracts17.V2.Reporting.Print.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PrintReportRequestData

        public init(data: Datadog.PrintReportRequestData) {
            self.data = data
        }
    }
}
