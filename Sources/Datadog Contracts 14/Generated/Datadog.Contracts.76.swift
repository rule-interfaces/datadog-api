public import Datadog_Types
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts14.V1.Synthetics.Tests.Delete.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.SyntheticsDeleteTestsResponse
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Delete: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Tests.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/tests/delete"
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Delete.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Delete {
    public enum RequestValues {}
}

extension DatadogContracts14.V1.Synthetics.Tests.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var forceDeleteDependencies: Bool?
        public var publicIds: [String]?

        public init(forceDeleteDependencies: Bool? = nil, publicIds: [String]? = nil) {
            self.forceDeleteDependencies = forceDeleteDependencies
            self.publicIds = publicIds
        }
    }
}
