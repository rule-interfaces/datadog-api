import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSuiteResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DeletedSuiteResponseData.TypeValue.suites)
        public let type: Datadog.DeletedSuiteResponseData.TypeValue
        public var attributes: Datadog.DeletedSuiteResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.DeletedSuiteResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .suites
        }

        private init(type: Datadog.DeletedSuiteResponseData.TypeValue, attributes: Datadog.DeletedSuiteResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DeletedSuiteResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeletedSuiteResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suites
    }
}
