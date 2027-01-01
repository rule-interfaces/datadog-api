public import Datadog_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(publicId: String, _ request: DatadogContracts14.V1.Synthetics.Tests.Status.Request.Update) async throws(Datadog.Failure) -> Bool
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Status: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Tests.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("api/v1/synthetics/tests/api/{}", "api/v1/synthetics/tests/browser/{}", "api/v1/synthetics/tests/mobile/{}")
        "api/v1/synthetics/tests"
        \.publicId
        "status"
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Status.Request.Update.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Status {
    public enum Request {}
}

extension DatadogContracts14.V1.Synthetics.Tests.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var newStatus: DatadogContracts14.V1.Synthetics.Tests.Status.Request.Update.NewStatus?

        public init(newStatus: DatadogContracts14.V1.Synthetics.Tests.Status.Request.Update.NewStatus? = nil) {
            self.newStatus = newStatus
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Status.Request.Update.NewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Status.Request.Update {
    public enum NewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}
