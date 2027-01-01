public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Test.FlakyTestManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request.Create) async throws(Datadog.Failure) -> Datadog.FlakyTestsSearchResponse
            func update(_ request: DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request.Update) async throws(Datadog.Failure) -> Datadog.UpdateFlakyTestsResponse
        }
    }
}

extension DatadogContracts13.V2.Test.FlakyTestManagement.Tests: HTTP.Interface {}

extension DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/test/flaky-test-management/tests"
        HTTP.Body.json(DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/test/flaky-test-management/tests"
        HTTP.Body.json(DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Test.FlakyTestManagement.Tests {
    public enum Request {}
}

extension DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FlakyTestsSearchRequestData?

        public init(data: Datadog.FlakyTestsSearchRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateFlakyTestsRequestData

        public init(data: Datadog.UpdateFlakyTestsRequestData) {
            self.data = data
        }
    }
}
