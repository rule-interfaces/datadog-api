public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Condition: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var attribute: String?
        public var `operator`: Datadog.Condition.Operator?
        public var savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var value: [String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attribute: String? = nil,
            operator: Datadog.Condition.Operator? = nil,
            savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            value: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.attribute = attribute
            self.`operator` = `operator`
            self.savedFilterId = savedFilterId
            self.value = value
        }
    }
}

extension Datadog.Condition.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LT": .lt
            case "LTE": .lte
            case "GT": .gt
            case "GTE": .gte
            case "MATCHES": .matches
            case "NOT_MATCHES": .notMatches
            case "ONE_OF": .oneOf
            case "NOT_ONE_OF": .notOneOf
            case "IS_NULL": .isNull
            case "EQUALS": .equals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lt: "LT"
        case .lte: "LTE"
        case .gt: "GT"
        case .gte: "GTE"
        case .matches: "MATCHES"
        case .notMatches: "NOT_MATCHES"
        case .oneOf: "ONE_OF"
        case .notOneOf: "NOT_ONE_OF"
        case .isNull: "IS_NULL"
        case .equals: "EQUALS"
        case .other(let value): value
        }
    }
}

extension Datadog.Condition {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lt
        case lte
        case gt
        case gte
        case matches
        case notMatches
        case oneOf
        case notOneOf
        case isNull
        case equals
        case other(String)
    }
}
