public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentUserDefinedFieldResponseData]
        public var meta: Datadog.IncidentUserDefinedFieldListMeta

        public init(data: [Datadog.IncidentUserDefinedFieldResponseData], meta: Datadog.IncidentUserDefinedFieldListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
