import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTestResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DeletedTestResponseData.TypeValue.deleteTests)
        public let type: Datadog.DeletedTestResponseData.TypeValue
        public var attributes: Datadog.DeletedTestResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.DeletedTestResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .deleteTests
        }

        private init(type: Datadog.DeletedTestResponseData.TypeValue, attributes: Datadog.DeletedTestResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DeletedTestResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeletedTestResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteTests = "delete_tests"
    }
}
