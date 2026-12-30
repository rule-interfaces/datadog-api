public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityWafExclusionFilterUpdateAttributes
        public let type: Datadog.ApplicationSecurityWafExclusionFilterUpdateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityWafExclusionFilterUpdateAttributes) {
            self.attributes = attributes
            self.type = .exclusionFilter
        }

        private init(attributes: Datadog.ApplicationSecurityWafExclusionFilterUpdateAttributes, type: Datadog.ApplicationSecurityWafExclusionFilterUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityWafExclusionFilterUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityWafExclusionFilterUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exclusionFilter = "exclusion_filter"
    }
}
