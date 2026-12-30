import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileStepParams: Hashable, Sendable, JSON.Coded {
        public var check: Datadog.SyntheticsMobileStepParams.Check?
        public var delay: Int64?
        public var direction: Datadog.SyntheticsMobileStepParams.Direction?
        public var element: Datadog.SyntheticsMobileStepParamsElement?
        public var enabled: Bool?
        @Named("maxScrolls")
        public var maxScrolls: Int64?
        public var positions: [Datadog.SyntheticsMobileStepParamsPositionsItems]?
        @Named("subtestPublicId")
        public var subtestPublicId: String?
        public var value: Datadog.SyntheticsMobileStepParamsValue?
        public var variable: Datadog.SyntheticsMobileStepParamsVariable?
        @Named("withEnter")
        public var withEnter: Bool?
        public var x: Double?
        public var y: Double?

        public init(
            check: Datadog.SyntheticsMobileStepParams.Check? = nil,
            delay: Int64? = nil,
            direction: Datadog.SyntheticsMobileStepParams.Direction? = nil,
            element: Datadog.SyntheticsMobileStepParamsElement? = nil,
            enabled: Bool? = nil,
            maxScrolls: Int64? = nil,
            positions: [Datadog.SyntheticsMobileStepParamsPositionsItems]? = nil,
            subtestPublicId: String? = nil,
            value: Datadog.SyntheticsMobileStepParamsValue? = nil,
            variable: Datadog.SyntheticsMobileStepParamsVariable? = nil,
            withEnter: Bool? = nil,
            x: Double? = nil,
            y: Double? = nil
        ) {
            self.check = check
            self.delay = delay
            self.direction = direction
            self.element = element
            self.enabled = enabled
            self.maxScrolls = maxScrolls
            self.positions = positions
            self.subtestPublicId = subtestPublicId
            self.value = value
            self.variable = variable
            self.withEnter = withEnter
            self.x = x
            self.y = y
        }
    }
}

extension Datadog.SyntheticsMobileStepParams.Check {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "notEquals": .notEquals
            case "contains": .contains
            case "notContains": .notContains
            case "startsWith": .startsWith
            case "notStartsWith": .notStartsWith
            case "greater": .greater
            case "lower": .lower
            case "greaterEquals": .greaterEquals
            case "lowerEquals": .lowerEquals
            case "matchRegex": .matchRegex
            case "between": .between
            case "isEmpty": .isEmpty
            case "notIsEmpty": .notIsEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .notEquals: "notEquals"
        case .contains: "contains"
        case .notContains: "notContains"
        case .startsWith: "startsWith"
        case .notStartsWith: "notStartsWith"
        case .greater: "greater"
        case .lower: "lower"
        case .greaterEquals: "greaterEquals"
        case .lowerEquals: "lowerEquals"
        case .matchRegex: "matchRegex"
        case .between: "between"
        case .isEmpty: "isEmpty"
        case .notIsEmpty: "notIsEmpty"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsMobileStepParams.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "up": .up
            case "down": .down
            case "left": .left
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .up: "up"
        case .down: "down"
        case .left: "left"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsMobileStepParams {
    public enum Check: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case contains
        case notContains
        case startsWith
        case notStartsWith
        case greater
        case lower
        case greaterEquals
        case lowerEquals
        case matchRegex
        case between
        case isEmpty
        case notIsEmpty
        case other(String)
    }
}

extension Datadog.SyntheticsMobileStepParams {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case up
        case down
        case left
        case right
        case other(String)
    }
}
