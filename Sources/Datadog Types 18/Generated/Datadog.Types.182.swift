public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplicationAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var clientToken: String
        public var createdAt: Int64
        public var createdByHandle: String
        public var name: String
        public var orgId: Int32
        public var type: String
        public var updatedAt: Int64
        public var updatedByHandle: String
        public var apiKeyId: Int32?
        public var apmRumFlatSamplingReplayEnabled: Bool?
        public var apmRumFlatSamplingReplaySampleRate: Double?
        public var disabledAt: Int64?
        public var disabledByHandle: String?
        public var errorTrackingExclusionFilterEnabled: Bool?
        public var externalFeeds: [String]?
        public var hash: String?
        public var isActive: Bool?
        public var ootbMetricsInstalled: Bool?
        public var productAnalyticsPreviewDisabled: Bool?
        public var productAnalyticsReplaySampleRate: Int32?
        public var productScales: Datadog.RUMProductScales?
        public var remoteConfigId: String?
        public var shortName: String?
        public var tags: [String]?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            clientToken: String,
            createdAt: Int64,
            createdByHandle: String,
            name: String,
            orgId: Int32,
            type: String,
            updatedAt: Int64,
            updatedByHandle: String,
            apiKeyId: Int32? = nil,
            apmRumFlatSamplingReplayEnabled: Bool? = nil,
            apmRumFlatSamplingReplaySampleRate: Double? = nil,
            disabledAt: Int64? = nil,
            disabledByHandle: String? = nil,
            errorTrackingExclusionFilterEnabled: Bool? = nil,
            externalFeeds: [String]? = nil,
            hash: String? = nil,
            isActive: Bool? = nil,
            ootbMetricsInstalled: Bool? = nil,
            productAnalyticsPreviewDisabled: Bool? = nil,
            productAnalyticsReplaySampleRate: Int32? = nil,
            productScales: Datadog.RUMProductScales? = nil,
            remoteConfigId: String? = nil,
            shortName: String? = nil,
            tags: [String]? = nil
        ) {
            self.applicationId = applicationId
            self.clientToken = clientToken
            self.createdAt = createdAt
            self.createdByHandle = createdByHandle
            self.name = name
            self.orgId = orgId
            self.type = type
            self.updatedAt = updatedAt
            self.updatedByHandle = updatedByHandle
            self.apiKeyId = apiKeyId
            self.apmRumFlatSamplingReplayEnabled = apmRumFlatSamplingReplayEnabled
            self.apmRumFlatSamplingReplaySampleRate = apmRumFlatSamplingReplaySampleRate
            self.disabledAt = disabledAt
            self.disabledByHandle = disabledByHandle
            self.errorTrackingExclusionFilterEnabled = errorTrackingExclusionFilterEnabled
            self.externalFeeds = externalFeeds
            self.hash = hash
            self.isActive = isActive
            self.ootbMetricsInstalled = ootbMetricsInstalled
            self.productAnalyticsPreviewDisabled = productAnalyticsPreviewDisabled
            self.productAnalyticsReplaySampleRate = productAnalyticsReplaySampleRate
            self.productScales = productScales
            self.remoteConfigId = remoteConfigId
            self.shortName = shortName
            self.tags = tags
        }
    }
}
