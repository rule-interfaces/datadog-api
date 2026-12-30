import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppTagsRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UpdateAppTagsRequestData.TypeValue.tags)
        public let type: Datadog.UpdateAppTagsRequestData.TypeValue
        public var attributes: Datadog.UpdateAppTagsRequestDataAttributes?

        public init(attributes: Datadog.UpdateAppTagsRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .tags
        }

        private init(type: Datadog.UpdateAppTagsRequestData.TypeValue, attributes: Datadog.UpdateAppTagsRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateAppTagsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppTagsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tags
    }
}
