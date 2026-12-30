public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions: Hashable, Sendable, JSON.Coded {
        public var characters: Int64
        public var direction: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions.Direction

        public init(characters: Int64, direction: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions.Direction) {
            self.characters = characters
            self.direction = direction
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first": .first
            case "last": .last
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "first"
        case .last: "last"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorActionPartialRedactOptions {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case last
        case other(String)
    }
}
