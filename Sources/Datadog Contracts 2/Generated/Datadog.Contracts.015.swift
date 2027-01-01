public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Ci.TestOptimization.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Service: Service.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Create) async throws(Datadog.Failure) -> Datadog.TestOptimizationServiceSettingsResponse
            func update(_ request: DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Update) async throws(Datadog.Failure) -> Datadog.TestOptimizationServiceSettingsResponse
            func delete(_ request: DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service: HTTP.Interface {}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ci/test-optimization/settings/service"
        HTTP.Body.json(DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Create.self)
    }
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/ci/test-optimization/settings/service"
        HTTP.Body.json(DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Update.self)
    }
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/ci/test-optimization/settings/service"
        HTTP.Body.json(DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request.Delete.self)
    }
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service {
    public enum Request {}
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TestOptimizationGetServiceSettingsRequestData

        public init(data: Datadog.TestOptimizationGetServiceSettingsRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TestOptimizationUpdateServiceSettingsRequestData

        public init(data: Datadog.TestOptimizationUpdateServiceSettingsRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.Ci.TestOptimization.Settings.Service.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TestOptimizationDeleteServiceSettingsRequestData

        public init(data: Datadog.TestOptimizationDeleteServiceSettingsRequestData) {
            self.data = data
        }
    }
}
