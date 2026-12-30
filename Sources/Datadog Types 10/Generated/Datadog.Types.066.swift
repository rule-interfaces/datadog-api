import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTestsRequestDelete: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeletedTestsRequestDeleteAttributes
        @Absent(Datadog.DeletedTestsRequestDelete.TypeValue.deleteTestsRequest)
        public let type: Datadog.DeletedTestsRequestDelete.TypeValue
        public var id: String?

        public init(attributes: Datadog.DeletedTestsRequestDeleteAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .deleteTestsRequest
        }

        private init(attributes: Datadog.DeletedTestsRequestDeleteAttributes, type: Datadog.DeletedTestsRequestDelete.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.DeletedTestsRequestDelete.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeletedTestsRequestDelete {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteTestsRequest = "delete_tests_request"
    }
}
