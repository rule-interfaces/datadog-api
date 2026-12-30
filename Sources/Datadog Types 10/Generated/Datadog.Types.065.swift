import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSuitesRequestDelete: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DeletedSuitesRequestDeleteAttributes
        @Absent(Datadog.DeletedSuitesRequestDelete.TypeValue.deleteSuitesRequest)
        public let type: Datadog.DeletedSuitesRequestDelete.TypeValue
        public var id: String?

        public init(attributes: Datadog.DeletedSuitesRequestDeleteAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .deleteSuitesRequest
        }

        private init(attributes: Datadog.DeletedSuitesRequestDeleteAttributes, type: Datadog.DeletedSuitesRequestDelete.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.DeletedSuitesRequestDelete.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeletedSuitesRequestDelete {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteSuitesRequest = "delete_suites_request"
    }
}
