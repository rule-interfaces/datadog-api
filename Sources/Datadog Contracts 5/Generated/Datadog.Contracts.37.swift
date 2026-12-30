public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.Ci.TestOptimization.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.TestOptimizationFlakyTestsManagementPoliciesResponse
            func update(
                _ request: DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.TestOptimizationFlakyTestsManagementPoliciesResponse
        }
    }
}

extension DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies: HTTP.Interface {}

extension DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ci/test-optimization/settings/policies"
        HTTP.Body.json(DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request.Create.self)
    }
}

extension DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/ci/test-optimization/settings/policies"
        HTTP.Body.json(DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request.Update.self)
    }
}

extension DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies {
    public enum Request {}
}

extension DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestData

        public init(data: Datadog.TestOptimizationFlakyTestsManagementPoliciesGetRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.Ci.TestOptimization.Settings.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData

        public init(data: Datadog.TestOptimizationFlakyTestsManagementPoliciesUpdateRequestData) {
            self.data = data
        }
    }
}
