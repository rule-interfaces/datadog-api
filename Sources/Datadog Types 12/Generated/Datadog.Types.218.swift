public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicensesListResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var licenses: [Datadog.LicensesListResponseDataAttributesLicensesItems]

        public init(licenses: [Datadog.LicensesListResponseDataAttributesLicensesItems]) {
            self.licenses = licenses
        }
    }
}
