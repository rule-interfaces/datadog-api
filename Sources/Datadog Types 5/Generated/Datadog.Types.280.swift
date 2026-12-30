import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMemoryBufferSizeOptions: Hashable, Sendable, JSON.Coded {
        public var maxEvents: Int64
        @Absent(Datadog.ObservabilityPipelineMemoryBufferSizeOptions.TypeValue.memory)
        public let type: Datadog.ObservabilityPipelineMemoryBufferSizeOptions.TypeValue
        public var whenFull: Datadog.ObservabilityPipelineMemoryBufferSizeOptions.WhenFull?

        public init(maxEvents: Int64, whenFull: Datadog.ObservabilityPipelineMemoryBufferSizeOptions.WhenFull? = nil) {
            self.maxEvents = maxEvents
            self.whenFull = whenFull
            self.type = .memory
        }

        private init(maxEvents: Int64, type: Datadog.ObservabilityPipelineMemoryBufferSizeOptions.TypeValue, whenFull: Datadog.ObservabilityPipelineMemoryBufferSizeOptions.WhenFull?) {
            self.maxEvents = maxEvents
            self.type = type
            self.whenFull = whenFull
        }
    }
}

extension Datadog.ObservabilityPipelineMemoryBufferSizeOptions.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMemoryBufferSizeOptions.WhenFull {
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

extension Datadog.ObservabilityPipelineMemoryBufferSizeOptions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memory
    }
}

extension Datadog.ObservabilityPipelineMemoryBufferSizeOptions {
    public enum WhenFull: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case dropNewest
        case other(String)
    }
}
