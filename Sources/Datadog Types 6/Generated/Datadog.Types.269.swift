public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFilterCondition: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var `operator`: Datadog.SavedFilterCondition.Operator
        public var value: [String]

        public init(attribute: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, operator: Datadog.SavedFilterCondition.Operator, value: [String]) {
            self.attribute = attribute
            self.id = id
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Datadog.SavedFilterCondition.Operator {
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
            case "SEMVER_EQ": .semverEq
            case "SEMVER_NEQ": .semverNeq
            case "SEMVER_LT": .semverLt
            case "SEMVER_LTE": .semverLte
            case "SEMVER_GT": .semverGt
            case "SEMVER_GTE": .semverGte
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
        case .semverEq: "SEMVER_EQ"
        case .semverNeq: "SEMVER_NEQ"
        case .semverLt: "SEMVER_LT"
        case .semverLte: "SEMVER_LTE"
        case .semverGt: "SEMVER_GT"
        case .semverGte: "SEMVER_GTE"
        case .other(let value): value
        }
    }
}

extension Datadog.SavedFilterCondition {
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
        case semverEq
        case semverNeq
        case semverLt
        case semverLte
        case semverGt
        case semverGte
        case other(String)
    }
}
