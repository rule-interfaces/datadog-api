public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerOrgDisableRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var orgUuid: String?

        public init(orgUuid: String? = nil) {
            self.orgUuid = orgUuid
        }
    }
}
