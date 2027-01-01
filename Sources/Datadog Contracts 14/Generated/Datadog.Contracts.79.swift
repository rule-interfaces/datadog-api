public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Synthetics.Tests.Trigger {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ci: Ci.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsTriggerCITestsResponse
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/tests/trigger/ci"
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci {
    public enum Request {}
}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tests: [Datadog.SyntheticsCITest]?

        public init(tests: [Datadog.SyntheticsCITest]? = nil) {
            self.tests = tests
        }
    }
}
