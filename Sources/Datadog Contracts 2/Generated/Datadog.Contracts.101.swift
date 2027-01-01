public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Csm.Ownership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var untagged: DatadogContracts2.V2.Csm.Ownership.Settings.Untagged { get }
            func get() async throws(Datadog.Failure) -> Datadog.OwnershipSettingsResponse
            func create(_ request: DatadogContracts2.V2.Csm.Ownership.Settings.Request.Create) async throws(Datadog.Failure) -> Datadog.OwnershipSettingsResponse
        }
    }
}

extension DatadogContracts2.V2.Csm.Ownership.Settings: HTTP.Interface {}

extension DatadogContracts2.V2.Csm.Ownership.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/ownership/settings"
    }
}

extension DatadogContracts2.V2.Csm.Ownership.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/csm/ownership/settings"
        HTTP.Body.json(DatadogContracts2.V2.Csm.Ownership.Settings.Request.Create.self)
    }
}

extension DatadogContracts2.V2.Csm.Ownership.Settings {
    public enum Request {}
}

extension DatadogContracts2.V2.Csm.Ownership.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipSettingsRequestData

        public init(data: Datadog.OwnershipSettingsRequestData) {
            self.data = data
        }
    }
}
