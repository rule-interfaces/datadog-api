public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.StaticAnalysis.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memory: Memory.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AiMemoryViolationResultsResponse
            func create(_ request: DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Request.Create) async throws(Datadog.Failure)
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Memory: HTTP.Interface {}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Memory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/static-analysis/ai/memory"
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis/ai/memory"
        HTTP.Body.json(DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Request.Create.self)
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/static-analysis/ai/memory"
        \.id
    }
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Memory {
    public enum Request {}
}

extension DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiMemoryViolationResultRequestData?

        public init(data: Datadog.AiMemoryViolationResultRequestData? = nil) {
            self.data = data
        }
    }
}
