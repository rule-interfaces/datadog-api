public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertAndPublishFormVersionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpsertAndPublishFormVersionDataAttributes
        public let type: Datadog.UpsertAndPublishFormVersionData.TypeValue

        public init(attributes: Datadog.UpsertAndPublishFormVersionDataAttributes) {
            self.attributes = attributes
            self.type = .formVersions
        }

        private init(attributes: Datadog.UpsertAndPublishFormVersionDataAttributes, type: Datadog.UpsertAndPublishFormVersionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpsertAndPublishFormVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpsertAndPublishFormVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formVersions = "form_versions"
    }
}
