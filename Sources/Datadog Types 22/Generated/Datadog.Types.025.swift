public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertFormVersionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpsertFormVersionDataAttributes
        public let type: Datadog.UpsertFormVersionData.TypeValue

        public init(attributes: Datadog.UpsertFormVersionDataAttributes) {
            self.attributes = attributes
            self.type = .formVersions
        }

        private init(attributes: Datadog.UpsertFormVersionDataAttributes, type: Datadog.UpsertFormVersionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpsertFormVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpsertFormVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formVersions = "form_versions"
    }
}
