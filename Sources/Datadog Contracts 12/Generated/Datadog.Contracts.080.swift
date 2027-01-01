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

extension DatadogContracts12.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts12.V2.Synthetics.Tests.BulkDelete.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.DeletedTestsResponse
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.BulkDelete: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.Tests.BulkDelete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/tests/bulk-delete"
        HTTP.Body.json(DatadogContracts12.V2.Synthetics.Tests.BulkDelete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.BulkDelete {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Synthetics.Tests.BulkDelete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeletedTestsRequestDelete

        public init(data: Datadog.DeletedTestsRequestDelete) {
            self.data = data
        }
    }
}
