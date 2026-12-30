public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts23.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uptimes: Uptimes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts23.V1.Synthetics.Tests.Uptimes.Request.Create) async throws(Datadog.Failure) -> [Datadog.SyntheticsTestUptime]
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Uptimes: HTTP.Interface {}

extension DatadogContracts23.V1.Synthetics.Tests.Uptimes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/tests/uptimes"
        HTTP.Body.json(DatadogContracts23.V1.Synthetics.Tests.Uptimes.Request.Create.self)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Uptimes {
    public enum Request {}
}

extension DatadogContracts23.V1.Synthetics.Tests.Uptimes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fromTs: Int64
        public var publicIds: [String]
        public var toTs: Int64

        public init(fromTs: Int64, publicIds: [String], toTs: Int64) {
            self.fromTs = fromTs
            self.publicIds = publicIds
            self.toTs = toTs
        }
    }
}
