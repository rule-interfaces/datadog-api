public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asset: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AssetAttributes
        public var id: String
        public let type: Datadog.Asset.TypeValue

        public init(attributes: Datadog.AssetAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .assets
        }

        private init(attributes: Datadog.AssetAttributes, id: String, type: Datadog.Asset.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.Asset.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Asset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assets
    }
}
