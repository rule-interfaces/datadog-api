public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuccessfulSignalUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPrivateLocationMetadata: Hashable, Sendable, JSON.Coded {
        public var restrictedRoles: [String]?

        public init(restrictedRoles: [String]? = nil) {
            self.restrictedRoles = restrictedRoles
        }
    }
}
