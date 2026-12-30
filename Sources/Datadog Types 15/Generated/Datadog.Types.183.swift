public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionBodyHashTarget: Hashable, Sendable, JSON.Coded {
        public var `operator`: Datadog.SyntheticsAssertionBodyHashTarget.Operator
        public var target: Datadog.SyntheticsAssertionTargetValue
        public let type: Datadog.SyntheticsAssertionBodyHashTarget.TypeValue

        public init(operator: Datadog.SyntheticsAssertionBodyHashTarget.Operator, target: Datadog.SyntheticsAssertionTargetValue) {
            self.`operator` = `operator`
            self.target = target
            self.type = .bodyHash
        }

        private init(operator: Datadog.SyntheticsAssertionBodyHashTarget.Operator, target: Datadog.SyntheticsAssertionTargetValue, type: Datadog.SyntheticsAssertionBodyHashTarget.TypeValue) {
            self.`operator` = `operator`
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.SyntheticsAssertionBodyHashTarget.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "md5": .md5
            case "sha1": .sha1
            case "sha256": .sha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .md5: "md5"
        case .sha1: "sha1"
        case .sha256: "sha256"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAssertionBodyHashTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAssertionBodyHashTarget {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case md5
        case sha1
        case sha256
        case other(String)
    }
}

extension Datadog.SyntheticsAssertionBodyHashTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bodyHash
    }
}
