public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Synthetics.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OnDemandConcurrencyCap: OnDemandConcurrencyCap.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.OnDemandConcurrencyCapResponse
            func create(_ request: DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Request.Create) async throws(Datadog.Failure) -> Datadog.OnDemandConcurrencyCapResponse
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/settings/on_demand_concurrency_cap"
    }
}

extension DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/settings/on_demand_concurrency_cap"
        HTTP.Body.json(DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap {
    public enum Request {}
}

extension DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var onDemandConcurrencyCap: Double?

        public init(onDemandConcurrencyCap: Double? = nil) {
            self.onDemandConcurrencyCap = onDemandConcurrencyCap
        }
    }
}
