public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var defaultWorkTypeId: String?
        public var enabledCustomCaseTypes: [String]?
        public var teamUuid: String?

        public init(key: String, name: String, defaultWorkTypeId: String? = nil, enabledCustomCaseTypes: [String]? = nil, teamUuid: String? = nil) {
            self.key = key
            self.name = name
            self.defaultWorkTypeId = defaultWorkTypeId
            self.enabledCustomCaseTypes = enabledCustomCaseTypes
            self.teamUuid = teamUuid
        }
    }
}
