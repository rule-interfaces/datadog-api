public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppsDatastoreRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppFavoriteRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var favorite: Bool

        public init(favorite: Bool) {
            self.favorite = favorite
        }
    }
}
