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

extension DatadogContracts12.V2.Integration.Statuspage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UrlSettings: UrlSettings.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.StatuspageUrlSettingsResponse
            func create(_ request: DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request.Create) async throws(Datadog.Failure) -> Datadog.StatuspageUrlSettingResponse
            func update(
                statuspageUrlSettingId: String,
                _ request: DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.StatuspageUrlSettingResponse
            func delete(statuspageUrlSettingId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/statuspage/url_settings"
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/statuspage/url_settings"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/statuspage/url_settings"
        \.statuspageUrlSettingId
        HTTP.Body.json(DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/statuspage/url_settings"
        \.statuspageUrlSettingId
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatuspageUrlSettingCreateData

        public init(data: Datadog.StatuspageUrlSettingCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Statuspage.UrlSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatuspageUrlSettingUpdateData

        public init(data: Datadog.StatuspageUrlSettingUpdateData) {
            self.data = data
        }
    }
}
