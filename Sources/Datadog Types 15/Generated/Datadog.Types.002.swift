import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppFavoriteRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UpdateAppFavoriteRequestData.TypeValue.favorites)
        public let type: Datadog.UpdateAppFavoriteRequestData.TypeValue
        public var attributes: Datadog.UpdateAppFavoriteRequestDataAttributes?

        public init(attributes: Datadog.UpdateAppFavoriteRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .favorites
        }

        private init(type: Datadog.UpdateAppFavoriteRequestData.TypeValue, attributes: Datadog.UpdateAppFavoriteRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateAppFavoriteRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppFavoriteRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case favorites
    }
}
