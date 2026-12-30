public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipUntaggedFindingsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipUntaggedFindingsAttributes
        public var id: String
        public let type: Datadog.OwnershipUntaggedFindingsData.TypeValue

        public init(attributes: Datadog.OwnershipUntaggedFindingsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ownershipUntaggedFindings
        }

        private init(attributes: Datadog.OwnershipUntaggedFindingsAttributes, id: String, type: Datadog.OwnershipUntaggedFindingsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OwnershipUntaggedFindingsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipUntaggedFindingsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipUntaggedFindings = "ownership_untagged_findings"
    }
}
