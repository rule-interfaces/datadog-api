import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSuiteResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsSuiteResponseData.TypeValue.suites)
        public let type: Datadog.SyntheticsSuiteResponseData.TypeValue
        public var attributes: Datadog.SyntheticsSuite?
        public var id: String?

        public init(attributes: Datadog.SyntheticsSuite? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .suites
        }

        private init(type: Datadog.SyntheticsSuiteResponseData.TypeValue, attributes: Datadog.SyntheticsSuite?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsSuiteResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsSuiteResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suites
    }
}
