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

extension DatadogContracts14.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trigger: Trigger.Interface, Sendable {
        public protocol Interface {
            var ci: DatadogContracts14.V1.Synthetics.Tests.Trigger.Ci { get }
            func callAsFunction(_ request: DatadogContracts14.V1.Synthetics.Tests.Trigger.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.SyntheticsTriggerCITestsResponse
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/tests/trigger"
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Trigger.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger {
    public enum RequestValues {}
}

extension DatadogContracts14.V1.Synthetics.Tests.Trigger.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var tests: [Datadog.SyntheticsTriggerTest]

        public init(tests: [Datadog.SyntheticsTriggerTest]) {
            self.tests = tests
        }
    }
}
