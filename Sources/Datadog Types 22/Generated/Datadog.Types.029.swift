public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AttachmentData]
        public var included: [Datadog.IncidentUserData]?

        public init(data: [Datadog.AttachmentData], included: [Datadog.IncidentUserData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
