#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Asm.Services.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Asm.Services.Get.route) }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Validate.Run.route)
            }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Publish.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Publish.Update.route)
            }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Revisions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Revisions.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Get.route) }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Update.route)
            }
            Self.record("DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Assignee.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.Assignee.Update.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.Disable.route", expected: 4) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.Disable.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.Enable.route", expected: 4) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DefaultInboxRules.Enable.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Reorder.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.DueDateRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Reorder.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.InboxRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.InboxRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Reorder.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.MuteRules.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Replace.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.MuteRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Reorder.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.SeverityModifierRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Reorder.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Reorder.Run.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.List.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.Automation.TicketCreationRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.CasesValue.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.CasesValue.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts1.V2.Security.Findings.CasesValue.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.CasesValue.Delete.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.CasesValue.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.CasesValue.Update.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.JiraIssues.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.JiraIssues.Create.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.JiraIssues.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.JiraIssues.Update.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.LinearIssues.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.LinearIssues.Create.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.LinearIssues.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.LinearIssues.Update.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.Mute.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.Mute.Update.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.NotificationRules.Preview.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.NotificationRules.Preview.Run.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.NotificationRules.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.NotificationRules.List.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.NotificationRules.Get.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.NotificationRules.Replace.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.NotificationRules.Replace.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.Search.Run.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.ServicenowTickets.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.ServicenowTickets.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.ServicenowTickets.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Findings.ServicenowTickets.Update.route)
            }
            Self.record("DatadogContracts1.V2.Security.Findings.Severity.Update.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.Severity.Update.route) }
            Self.record("DatadogContracts1.V2.Security.Findings.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Findings.List.route) }
            Self.record("DatadogContracts1.V2.Security.Ownership.History.ListResourceIdQuery.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Ownership.History.ListResourceIdQuery.route)
            }
            Self.record("DatadogContracts1.V2.Security.Ownership.History.ListResourceIdOwnerType.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Ownership.History.ListResourceIdOwnerType.route)
            }
            Self.record("DatadogContracts1.V2.Security.Ownership.Evidence.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.Ownership.Evidence.Get.route) }
            Self.record("DatadogContracts1.V2.Security.Ownership.GetResourceId.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Ownership.GetResourceId.route) }
            Self.record("DatadogContracts1.V2.Security.Ownership.GetResourceIdOwnerType.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Ownership.GetResourceIdOwnerType.route)
            }
            Self.record("DatadogContracts1.V2.Security.Ownership.Feedback.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.Ownership.Feedback.route) }
            Self.record("DatadogContracts1.V2.Security.RemediationGroups.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.RemediationGroups.List.route) }
            Self.record("DatadogContracts1.V2.Security.RemediationGroups.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.RemediationGroups.Get.route) }
            Self.record("DatadogContracts1.V2.Security.Sboms.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Sboms.List.route) }
            Self.record("DatadogContracts1.V2.Security.Sboms.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Sboms.Get.route) }
            Self.record("DatadogContracts1.V2.Security.ScannedAssetsMetadata.List.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.ScannedAssetsMetadata.List.route) }
            Self.record("DatadogContracts1.V2.Security.Siem.EntityRisks.Contributors.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Siem.EntityRisks.Contributors.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Siem.IocExplorer.Indicator.Get.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Siem.IocExplorer.Indicator.Get.route) }
            Self.record("DatadogContracts1.V2.Security.Siem.IocExplorer.Triage.Run.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Siem.IocExplorer.Triage.Run.route) }
            Self.record("DatadogContracts1.V2.Security.Siem.IocExplorer.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Siem.IocExplorer.List.route) }
            Self.record("DatadogContracts1.V2.Security.Signals.NotificationRules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.Signals.NotificationRules.Get.route) }
            Self.record("DatadogContracts1.V2.Security.Signals.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Signals.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Signals.NotificationRules.GetId.route", expected: 3) { Benchmark.consume(DatadogContracts1.V2.Security.Signals.NotificationRules.GetId.route) }
            Self.record("DatadogContracts1.V2.Security.Signals.NotificationRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Signals.NotificationRules.Update.route)
            }
            Self.record("DatadogContracts1.V2.Security.Signals.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Signals.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.ThreatIntel.Stix.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.ThreatIntel.Stix.Create.route) }
            Self.record("DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Get.route)
            }
            Self.record("DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Create.route)
            }
            Self.record("DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.GetId.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.GetId.route)
            }
            Self.record("DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Update.route)
            }
            Self.record("DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Delete.route)
            }
            Self.record("DatadogContracts1.V2.Security.Vulnerabilities.List.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Vulnerabilities.List.route) }
            Self.record("DatadogContracts1.V2.Security.Vulnerabilities.Create.route", expected: 2) { Benchmark.consume(DatadogContracts1.V2.Security.Vulnerabilities.Create.route) }
        }
    }
#endif
