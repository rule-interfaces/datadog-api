public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiMemoryViolationResultResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var line: Int64
        public var message: String
        public var name: String
        public var repositoryId: String
        public var rule: String
        public var sha: String
        public var type: Datadog.AiMemoryViolationResultResponseAttributes.TypeValue

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            line: Int64,
            message: String,
            name: String,
            repositoryId: String,
            rule: String,
            sha: String,
            type: Datadog.AiMemoryViolationResultResponseAttributes.TypeValue
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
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

extension Datadog.AiMemoryViolationResultResponseAttributes.TypeValue {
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

extension Datadog.AiMemoryViolationResultResponseAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tp
        case fp
        case other(String)
    }
}
