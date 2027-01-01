public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionMCPServerCapabilitiesTarget: Hashable, Sendable, JSON.Coded {
        public var `operator`: Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Operator
        public var target: [Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Target]
        public let type: Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.TypeValue

        public init(operator: Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Operator, target: [Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Target]) {
            self.`operator` = `operator`
            self.target = target
            self.type = .mcpServerCapabilities
        }

        private init(
            operator: Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Operator,
            target: [Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Target],
            type: Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.TypeValue
        ) {
            self.`operator` = `operator`
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contains": .contains
            case "doesNotContain": .doesNotContain
            case "is": .`is`
            case "isNot": .isNot
            case "lessThan": .lessThan
            case "lessThanOrEqual": .lessThanOrEqual
            case "moreThan": .moreThan
            case "moreThanOrEqual": .moreThanOrEqual
            case "matches": .matches
            case "doesNotMatch": .doesNotMatch
            case "validates": .validates
            case "isInMoreThan": .isInMoreThan
            case "isInLessThan": .isInLessThan
            case "doesNotExist": .doesNotExist
            case "isUndefined": .isUndefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "contains"
        case .doesNotContain: "doesNotContain"
        case .`is`: "is"
        case .isNot: "isNot"
        case .lessThan: "lessThan"
        case .lessThanOrEqual: "lessThanOrEqual"
        case .moreThan: "moreThan"
        case .moreThanOrEqual: "moreThanOrEqual"
        case .matches: "matches"
        case .doesNotMatch: "doesNotMatch"
        case .validates: "validates"
        case .isInMoreThan: "isInMoreThan"
        case .isInLessThan: "isInLessThan"
        case .doesNotExist: "doesNotExist"
        case .isUndefined: "isUndefined"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completions": .completions
            case "experimental": .experimental
            case "logging": .logging
            case "prompts": .prompts
            case "resources": .resources
            case "tools": .tools
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completions: "completions"
        case .experimental: "experimental"
        case .logging: "logging"
        case .prompts: "prompts"
        case .resources: "resources"
        case .tools: "tools"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case doesNotContain
        case `is`
        case isNot
        case lessThan
        case lessThanOrEqual
        case moreThan
        case moreThanOrEqual
        case matches
        case doesNotMatch
        case validates
        case isInMoreThan
        case isInLessThan
        case doesNotExist
        case isUndefined
        case other(String)
    }
}

extension Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completions
        case experimental
        case logging
        case prompts
        case resources
        case tools
        case other(String)
    }
}

extension Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpServerCapabilities
    }
}
