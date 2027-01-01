public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Dashboard.Shared {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecureEmbed: SecureEmbed.Interface, Sendable {
        public protocol Interface {
            func create(dashboardId: String, _ request: DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request.Create) async throws(Datadog.Failure) -> Datadog.SecureEmbedCreateResponse
            func get(dashboardId: String, token: String) async throws(Datadog.Failure) -> Datadog.SecureEmbedGetResponse
            func update(
                dashboardId: String,
                token: String,
                _ request: DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecureEmbedUpdateResponse
            func delete(dashboardId: String, token: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed: HTTP.Interface {}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/dashboard"
        \.dashboardId
        "shared/secure-embed"
        HTTP.Body.json(DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request.Create.self)
    }
}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dashboard"
        \.dashboardId
        "shared/secure-embed"
        \.token
    }
}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/dashboard"
        \.dashboardId
        "shared/secure-embed"
        \.token
        HTTP.Body.json(DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request.Update.self)
    }
}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/dashboard"
        \.dashboardId
        "shared/secure-embed"
        \.token
    }
}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed {
    public enum Request {}
}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecureEmbedCreateRequestData

        public init(data: Datadog.SecureEmbedCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.Dashboard.Shared.SecureEmbed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecureEmbedUpdateRequestData

        public init(data: Datadog.SecureEmbedUpdateRequestData) {
            self.data = data
        }
    }
}
