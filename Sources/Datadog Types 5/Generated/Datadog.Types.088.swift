public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricIngestedIndexedVolumeAttributes: Hashable, Sendable, JSON.Coded {
        public var indexedVolume: Int64?
        public var indexedVolumeDelta: Int64?
        public var ingestedVolume: Int64?
        public var ingestedVolumeDelta: Int64?

        public init(indexedVolume: Int64? = nil, indexedVolumeDelta: Int64? = nil, ingestedVolume: Int64? = nil, ingestedVolumeDelta: Int64? = nil) {
            self.indexedVolume = indexedVolume
            self.indexedVolumeDelta = indexedVolumeDelta
            self.ingestedVolume = ingestedVolume
            self.ingestedVolumeDelta = ingestedVolumeDelta
        }
    }
}
