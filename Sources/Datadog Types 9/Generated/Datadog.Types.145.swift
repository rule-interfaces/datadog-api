public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnonymizeUsersResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var anonymizeErrors: [Datadog.AnonymizeUserError]
        public var anonymizedUserIds: [String]

        public init(anonymizeErrors: [Datadog.AnonymizeUserError], anonymizedUserIds: [String]) {
            self.anonymizeErrors = anonymizeErrors
            self.anonymizedUserIds = anonymizedUserIds
        }
    }
}
