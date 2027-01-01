public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionAttributes: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var displayName: String?
        public var displayType: String?
        public var groupName: String?
        public var name: String?
        public var nameAliases: [String]?
        public var restricted: Bool?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            displayType: String? = nil,
            groupName: String? = nil,
            name: String? = nil,
            nameAliases: [String]? = nil,
            restricted: Bool? = nil
        ) {
            self.created = created
            self.description = description
            self.displayName = displayName
            self.displayType = displayType
            self.groupName = groupName
            self.name = name
            self.nameAliases = nameAliases
            self.restricted = restricted
        }
    }
}
