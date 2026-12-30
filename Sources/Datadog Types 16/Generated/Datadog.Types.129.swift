import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAIncidentObject: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DORAIncidentObject.TypeValue.doraFailure)
        public let type: Datadog.DORAIncidentObject.TypeValue
        public var attributes: Datadog.DORAIncidentObjectAttributes?
        public var id: String?

        public init(attributes: Datadog.DORAIncidentObjectAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .doraFailure
        }

        private init(type: Datadog.DORAIncidentObject.TypeValue, attributes: Datadog.DORAIncidentObjectAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DORAIncidentObject.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORAIncidentObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraFailure = "dora_failure"
    }
}
