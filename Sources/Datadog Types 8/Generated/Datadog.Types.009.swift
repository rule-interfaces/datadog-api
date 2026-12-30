public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGlobalVariableAttributes: Hashable, Sendable, JSON.Coded {
        public var restrictedRoles: [String]?

        public init(restrictedRoles: [String]? = nil) {
            self.restrictedRoles = restrictedRoles
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagToHosts: Hashable, Sendable, JSON.Coded {
        public var tags: [String: [String]]?

        public init(tags: [String: [String]]? = nil) {
            self.tags = tags
        }
    }
}
