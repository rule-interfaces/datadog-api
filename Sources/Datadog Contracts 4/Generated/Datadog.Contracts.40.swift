public import Coder
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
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

extension DatadogContracts4.V2.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TelemetryQuotas: TelemetryQuotas.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.TelemetryQuotasResponse
            func create(_ request: DatadogContracts4.V2.Governance.TelemetryQuotas.Request.Create) async throws(Datadog.Failure) -> Datadog.TelemetryQuotaResponse
            func get(quotaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.TelemetryQuotaResponse
            func update(
                quotaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.Governance.TelemetryQuotas.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.TelemetryQuotaResponse
            func delete(quotaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.TelemetryQuotas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/telemetry_quotas"
    }
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/governance/telemetry_quotas"
        HTTP.Body.json(DatadogContracts4.V2.Governance.TelemetryQuotas.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/telemetry_quotas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/governance/telemetry_quotas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts4.V2.Governance.TelemetryQuotas.Request.Update.self)
    }
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/governance/telemetry_quotas"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas {
    public enum Request {}
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TelemetryQuotaCreateData

        public init(data: Datadog.TelemetryQuotaCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.Governance.TelemetryQuotas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TelemetryQuotaUpdateData

        public init(data: Datadog.TelemetryQuotaUpdateData) {
            self.data = data
        }
    }
}
