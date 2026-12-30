public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketSourceFramingOctetCounting: Hashable, Sendable, JSON.Coded {
        public let method: Datadog.ObservabilityPipelineSocketSourceFramingOctetCounting.Method

        public init() {
            self.method = .octetCounting
        }

        private init(method: Datadog.ObservabilityPipelineSocketSourceFramingOctetCounting.Method) {
            self.method = method
        }
    }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingOctetCounting.Method {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketSourceFramingOctetCounting {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case octetCounting = "octet_counting"
    }
}
