import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDiskBufferOptions: Hashable, Sendable, JSON.Coded {
        public var maxSize: Int64
        @Absent(Datadog.ObservabilityPipelineDiskBufferOptions.TypeValue.disk)
        public let type: Datadog.ObservabilityPipelineDiskBufferOptions.TypeValue
        public var whenFull: Datadog.ObservabilityPipelineDiskBufferOptions.WhenFull?

        public init(maxSize: Int64, whenFull: Datadog.ObservabilityPipelineDiskBufferOptions.WhenFull? = nil) {
            self.maxSize = maxSize
            self.whenFull = whenFull
            self.type = .disk
        }

        private init(maxSize: Int64, type: Datadog.ObservabilityPipelineDiskBufferOptions.TypeValue, whenFull: Datadog.ObservabilityPipelineDiskBufferOptions.WhenFull?) {
            self.maxSize = maxSize
            self.type = type
            self.whenFull = whenFull
        }
    }
}

extension Datadog.ObservabilityPipelineDiskBufferOptions.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDiskBufferOptions.WhenFull {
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

extension Datadog.ObservabilityPipelineDiskBufferOptions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disk
    }
}

extension Datadog.ObservabilityPipelineDiskBufferOptions {
    public enum WhenFull: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case dropNewest
        case other(String)
    }
}
