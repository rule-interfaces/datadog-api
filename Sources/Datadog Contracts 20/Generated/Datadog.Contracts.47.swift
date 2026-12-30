public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enrichment: Enrichment.Interface, Sendable {
        public protocol Interface {
            var reorder: DatadogContracts20.V2.Tags.Enrichment.Reorder { get }
            var status: DatadogContracts20.V2.Tags.Enrichment.Status { get }
            var validateQuery: DatadogContracts20.V2.Tags.Enrichment.ValidateQuery { get }
            func list() async throws(Datadog.Failure) -> Datadog.RulesetRespArray
            func create(_ request: DatadogContracts20.V2.Tags.Enrichment.Request.Create) async throws(Datadog.Failure) -> Datadog.RulesetResp
            func get(rulesetId: String) async throws(Datadog.Failure) -> Datadog.RulesetResp
            func update(rulesetId: String, _ request: DatadogContracts20.V2.Tags.Enrichment.Request.Update) async throws(Datadog.Failure) -> Datadog.RulesetResp
            func delete(rulesetId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Tags.Enrichment: HTTP.Interface {}

extension DatadogContracts20.V2.Tags.Enrichment.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/tags/enrichment"
    }
}

extension DatadogContracts20.V2.Tags.Enrichment.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/tags/enrichment"
        HTTP.Body.json(DatadogContracts20.V2.Tags.Enrichment.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Tags.Enrichment.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/tags/enrichment/status")
        "api/v2/tags/enrichment"
        \.rulesetId
    }
}

extension DatadogContracts20.V2.Tags.Enrichment.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/tags/enrichment"
        \.rulesetId
        HTTP.Body.json(DatadogContracts20.V2.Tags.Enrichment.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Tags.Enrichment.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/tags/enrichment"
        \.rulesetId
    }
}

extension DatadogContracts20.V2.Tags.Enrichment {
    public enum Request {}
}

extension DatadogContracts20.V2.Tags.Enrichment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateRulesetRequestData?

        public init(data: Datadog.CreateRulesetRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Tags.Enrichment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateRulesetRequestData?

        public init(data: Datadog.UpdateRulesetRequestData? = nil) {
            self.data = data
        }
    }
}
