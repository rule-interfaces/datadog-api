public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupTarget: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.SensitiveDataScannerGroupTarget.TypeValue

        public init(type: Datadog.SensitiveDataScannerGroupTarget.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.SensitiveDataScannerGroupTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "llm_observability": .llmObservability
            case "ai_guard": .aiGuard
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .llmObservability: "llm_observability"
        case .aiGuard: "ai_guard"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension Datadog.SensitiveDataScannerGroupTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case llmObservability
        case aiGuard
        case code
        case other(String)
    }
}
