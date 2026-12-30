public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkLocation: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.GpuBenchmarkLocation.TypeValue
        public var orchClusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(type: Datadog.GpuBenchmarkLocation.TypeValue, orchClusterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.type = type
            self.orchClusterId = orchClusterId
        }
    }
}

extension Datadog.GpuBenchmarkLocation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "datadog": .datadog
            case "cluster": .cluster
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadog: "datadog"
        case .cluster: "cluster"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkLocation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case cluster
        case other(String)
    }
}
