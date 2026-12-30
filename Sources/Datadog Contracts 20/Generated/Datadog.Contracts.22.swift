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

extension DatadogContracts20.V2.Synthetics.Suites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts20.V2.Synthetics.Suites.BulkDelete.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.DeletedSuitesResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Suites.BulkDelete: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Suites.BulkDelete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/suites/bulk-delete"
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Suites.BulkDelete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Suites.BulkDelete {
    public enum RequestValues {}
}

extension DatadogContracts20.V2.Synthetics.Suites.BulkDelete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeletedSuitesRequestDelete

        public init(data: Datadog.DeletedSuitesRequestDelete) {
            self.data = data
        }
    }
}
