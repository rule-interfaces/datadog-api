public import Datadog_Types
public import Datadog_Types_14
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DatadogContracts14.V1.Slo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDelete: BulkDelete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: [String: [DatadogContracts14.V1.Slo.BulkDelete.RequestValues.CallAsFunctionBody]]) async throws(Datadog.Failure) -> Datadog.SLOBulkDeleteResponse
        }
    }
}

extension DatadogContracts14.V1.Slo.BulkDelete: HTTP.Interface {}

extension DatadogContracts14.V1.Slo.BulkDelete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/slo/bulk_delete"
        HTTP.Body.json([String: [DatadogContracts14.V1.Slo.BulkDelete.RequestValues.CallAsFunctionBody]].self)
    }
}

extension DatadogContracts14.V1.Slo.BulkDelete {
    public enum RequestValues {}
}

extension DatadogContracts14.V1.Slo.BulkDelete.RequestValues {
    public enum CallAsFunctionBody: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case custom
        case other(String)
    }
}

extension DatadogContracts14.V1.Slo.BulkDelete.RequestValues.CallAsFunctionBody {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "7d": ._7D
            case "30d": ._30D
            case "90d": ._90D
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._7D: "7d"
        case ._30D: "30d"
        case ._90D: "90d"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}
