import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansListRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SpansListRequestData.TypeValue.searchRequest)
        public let type: Datadog.SpansListRequestData.TypeValue
        public var attributes: Datadog.SpansListRequestAttributes?

        public init(attributes: Datadog.SpansListRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .searchRequest
        }

        private init(type: Datadog.SpansListRequestData.TypeValue, attributes: Datadog.SpansListRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SpansListRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SpansListRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchRequest = "search_request"
    }
}
