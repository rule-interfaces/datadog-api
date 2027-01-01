public import Coder
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetentionQuota: RetentionQuota.Interface, Sendable {
        public protocol Interface {
            func get(scopeType: String, scopeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.RUMRetentionQuotaConfigResponse
            func replace(
                scopeType: String,
                scopeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Rum.Config.RetentionQuota.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.RUMRetentionQuotaConfigResponse
            func delete(scopeType: String, scopeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Rum.Config.RetentionQuota: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Config.RetentionQuota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/retention-quota"
        \.scopeType
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Rum.Config.RetentionQuota.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/rum/config/retention-quota"
        \.scopeType
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Rum.Config.RetentionQuota.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Rum.Config.RetentionQuota.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/config/retention-quota"
        \.scopeType
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Rum.Config.RetentionQuota {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Config.RetentionQuota.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRetentionQuotaConfigUpdateData

        public init(data: Datadog.RUMRetentionQuotaConfigUpdateData) {
            self.data = data
        }
    }
}
