public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicensesListResponseDataAttributesLicensesItems: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var identifier: String
        public var shortName: String

        public init(displayName: String, identifier: String, shortName: String) {
            self.displayName = displayName
            self.identifier = identifier
            self.shortName = shortName
        }
    }
}
