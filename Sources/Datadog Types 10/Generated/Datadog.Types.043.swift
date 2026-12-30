import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAListFailuresRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DORAListFailuresRequestAttributes
        @Absent(Datadog.DORAListFailuresRequestData.TypeValue.doraFailuresListRequest)
        public let type: Datadog.DORAListFailuresRequestData.TypeValue

        public init(attributes: Datadog.DORAListFailuresRequestAttributes) {
            self.attributes = attributes
            self.type = .doraFailuresListRequest
        }

        private init(attributes: Datadog.DORAListFailuresRequestAttributes, type: Datadog.DORAListFailuresRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DORAListFailuresRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORAListFailuresRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraFailuresListRequest = "dora_failures_list_request"
    }
}
