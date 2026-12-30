public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Gpu.Benchmarks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestConnection: TestConnection.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts10.V2.Gpu.Benchmarks.TestConnection.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkConnectionTestResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.TestConnection: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.TestConnection.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/gpu/benchmarks/test-connection"
        HTTP.Body.json(DatadogContracts10.V2.Gpu.Benchmarks.TestConnection.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.TestConnection {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.TestConnection.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkConnectionTestCreateData

        public init(data: Datadog.GpuBenchmarkConnectionTestCreateData) {
            self.data = data
        }
    }
}
