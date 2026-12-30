public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagSuggestionMetadataRequest: Hashable, Sendable, JSON.Coded {
        public var variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.variantId = variantId
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopesResponseMetaPage: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64

        public init(totalCount: Int64) {
            self.totalCount = totalCount
        }
    }
}
