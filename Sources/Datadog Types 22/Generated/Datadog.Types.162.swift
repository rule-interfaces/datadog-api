import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterResource: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ApplicationSecurityWafExclusionFilterResource.TypeValue.exclusionFilter)
        public let type: Datadog.ApplicationSecurityWafExclusionFilterResource.TypeValue
        public var attributes: Datadog.ApplicationSecurityWafExclusionFilterAttributes?
        public var id: String?

        public init(attributes: Datadog.ApplicationSecurityWafExclusionFilterAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .exclusionFilter
        }

        private init(type: Datadog.ApplicationSecurityWafExclusionFilterResource.TypeValue, attributes: Datadog.ApplicationSecurityWafExclusionFilterAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ApplicationSecurityWafExclusionFilterResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityWafExclusionFilterResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exclusionFilter = "exclusion_filter"
    }
}
