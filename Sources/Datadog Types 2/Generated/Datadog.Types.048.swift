import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAFailureResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Absent(Datadog.DORAFailureResponseData.TypeValue.doraFailure)
        public let type: Datadog.DORAFailureResponseData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .doraFailure
        }

        private init(id: String, type: Datadog.DORAFailureResponseData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DORAFailureResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORAFailureResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraFailure = "dora_failure"
    }
}
