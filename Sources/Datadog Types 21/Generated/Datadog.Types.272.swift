public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigRUMAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var defaultPrivacyLevel: String
        public var enablePrivacyForActionName: Bool
        public var sessionReplaySampleRate: Int64
        public var sessionSampleRate: Int64
        public var allowedTracingUrls: [Datadog.RUMSdkConfigTracingUrlConfig]?
        public var allowedTrackingOrigins: [Datadog.RUMSdkConfigMatchOption]?
        public var context: [Datadog.RUMSdkConfigDynamicOptionPair]?
        public var env: String?
        public var service: String?
        public var traceSampleRate: Int64?
        public var trackSessionAcrossSubdomains: Bool?
        public var user: [Datadog.RUMSdkConfigDynamicOptionPair]?
        public var version: Datadog.RUMSdkConfigDynamicOption?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            defaultPrivacyLevel: String,
            enablePrivacyForActionName: Bool,
            sessionReplaySampleRate: Int64,
            sessionSampleRate: Int64,
            allowedTracingUrls: [Datadog.RUMSdkConfigTracingUrlConfig]? = nil,
            allowedTrackingOrigins: [Datadog.RUMSdkConfigMatchOption]? = nil,
            context: [Datadog.RUMSdkConfigDynamicOptionPair]? = nil,
            env: String? = nil,
            service: String? = nil,
            traceSampleRate: Int64? = nil,
            trackSessionAcrossSubdomains: Bool? = nil,
            user: [Datadog.RUMSdkConfigDynamicOptionPair]? = nil,
            version: Datadog.RUMSdkConfigDynamicOption? = nil
        ) {
            self.applicationId = applicationId
            self.defaultPrivacyLevel = defaultPrivacyLevel
            self.enablePrivacyForActionName = enablePrivacyForActionName
            self.sessionReplaySampleRate = sessionReplaySampleRate
            self.sessionSampleRate = sessionSampleRate
            self.allowedTracingUrls = allowedTracingUrls
            self.allowedTrackingOrigins = allowedTrackingOrigins
            self.context = context
            self.env = env
            self.service = service
            self.traceSampleRate = traceSampleRate
            self.trackSessionAcrossSubdomains = trackSessionAcrossSubdomains
            self.user = user
            self.version = version
        }
    }
}
