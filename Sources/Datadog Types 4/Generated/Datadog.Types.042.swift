public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTimestampOverridePatchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.timestampValue = timestampValue
        }
    }
}
