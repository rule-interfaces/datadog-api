public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiMemoryViolationResultRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var line: Int64
        public var message: String
        public var name: String
        public var repositoryId: String
        public var rule: String
        public var sha: String
        public var type: Datadog.AiMemoryViolationResultRequestAttributes.TypeValue

        public init(line: Int64, message: String, name: String, repositoryId: String, rule: String, sha: String, type: Datadog.AiMemoryViolationResultRequestAttributes.TypeValue) {
            self.line = line
            self.message = message
            self.name = name
            self.repositoryId = repositoryId
            self.rule = rule
            self.sha = sha
            self.type = type
        }
    }
}

extension Datadog.AiMemoryViolationResultRequestAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TP": .tp
            case "FP": .fp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tp: "TP"
        case .fp: "FP"
        case .other(let value): value
        }
    }
}

extension Datadog.AiMemoryViolationResultRequestAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tp
        case fp
        case other(String)
    }
}
