public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.PatchDegradationUpdateRequestData.TypeValue
        public var attributes: Datadog.PatchDegradationUpdateRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.PatchDegradationUpdateRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .degradationUpdates
        }

        private init(type: Datadog.PatchDegradationUpdateRequestData.TypeValue, attributes: Datadog.PatchDegradationUpdateRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.PatchDegradationUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchDegradationUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradationUpdates = "degradation_updates"
    }
}
