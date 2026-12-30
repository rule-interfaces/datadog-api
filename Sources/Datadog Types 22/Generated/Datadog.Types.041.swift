public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityWafExclusionFilterCreateAttributes
        public let type: Datadog.ApplicationSecurityWafExclusionFilterCreateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityWafExclusionFilterCreateAttributes) {
            self.attributes = attributes
            self.type = .exclusionFilter
        }

        private init(attributes: Datadog.ApplicationSecurityWafExclusionFilterCreateAttributes, type: Datadog.ApplicationSecurityWafExclusionFilterCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityWafExclusionFilterCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityWafExclusionFilterCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exclusionFilter = "exclusion_filter"
    }
}
