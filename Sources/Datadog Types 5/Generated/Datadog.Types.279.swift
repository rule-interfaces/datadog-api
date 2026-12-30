import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMemoryBufferOptions: Hashable, Sendable, JSON.Coded {
        public var maxSize: Int64
        @Absent(Datadog.ObservabilityPipelineMemoryBufferOptions.TypeValue.memory)
        public let type: Datadog.ObservabilityPipelineMemoryBufferOptions.TypeValue
        public var whenFull: Datadog.ObservabilityPipelineMemoryBufferOptions.WhenFull?

        public init(maxSize: Int64, whenFull: Datadog.ObservabilityPipelineMemoryBufferOptions.WhenFull? = nil) {
            self.maxSize = maxSize
            self.whenFull = whenFull
            self.type = .memory
        }

        private init(maxSize: Int64, type: Datadog.ObservabilityPipelineMemoryBufferOptions.TypeValue, whenFull: Datadog.ObservabilityPipelineMemoryBufferOptions.WhenFull?) {
            self.maxSize = maxSize
            self.type = type
            self.whenFull = whenFull
        }
    }
}

extension Datadog.ObservabilityPipelineMemoryBufferOptions.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMemoryBufferOptions.WhenFull {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "drop_newest": .dropNewest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .dropNewest: "drop_newest"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineMemoryBufferOptions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memory
    }
}

extension Datadog.ObservabilityPipelineMemoryBufferOptions {
    public enum WhenFull: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case dropNewest
        case other(String)
    }
}
