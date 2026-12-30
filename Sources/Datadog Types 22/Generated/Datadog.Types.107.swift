public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrectionListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SLOCorrection]?
        public var meta: Datadog.ResponseMetaAttributes?

        public init(data: [Datadog.SLOCorrection]? = nil, meta: Datadog.ResponseMetaAttributes? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
