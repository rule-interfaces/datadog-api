public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuiteCreateEdit: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SyntheticsSuite
        public let type: Datadog.SuiteCreateEdit.TypeValue

        public init(attributes: Datadog.SyntheticsSuite) {
            self.attributes = attributes
            self.type = .suites
        }

        private init(attributes: Datadog.SyntheticsSuite, type: Datadog.SuiteCreateEdit.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SuiteCreateEdit.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SuiteCreateEdit {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suites
    }
}
