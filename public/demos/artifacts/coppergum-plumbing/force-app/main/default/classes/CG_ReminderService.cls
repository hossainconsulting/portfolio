/**
 * Portfolio demonstration for the fictional Coppergum Plumbing client.
 * Creates one internal Task per due reminder type. No email, SMS, callout or scheduler.
 */
public with sharing class CG_ReminderService {
    public class BatchTooLargeException extends Exception {}

    @InvocableMethod(
        label='Evaluate Coppergum demo reminders'
        description='Internal Tasks only, for synthetic DEMO- enquiries. Does not message the household.'
    )
    public static void evaluate(List<Id> enquiryIds) {
        if (enquiryIds == null || enquiryIds.isEmpty()) {
            return;
        }
        if (enquiryIds.size() > 100) {
            throw new BatchTooLargeException('At most 100 demo enquiries per call.');
        }

        List<CG_Enquiry__c> rows = [
            SELECT Id, OwnerId, External_Key__c, Stage__c, Paused__c,
                   New_Due__c, Followup_Due__c, Quote_Due__c,
                   New_Sent__c, Followup_Sent__c, Quote_Sent__c
            FROM CG_Enquiry__c
            WHERE Id IN :enquiryIds
            WITH USER_MODE
            FOR UPDATE
        ];

        Datetime nowAt = System.now();
        List<Task> tasks = new List<Task>();
        List<CG_Enquiry__c> changed = new List<CG_Enquiry__c>();

        for (CG_Enquiry__c enquiry : rows) {
            if (!isOpenDemo(enquiry)) {
                continue;
            }
            Boolean dirty = false;
            if (due(enquiry.Stage__c, 'New', enquiry.New_Sent__c, enquiry.New_Due__c, nowAt)) {
                tasks.add(reminder(enquiry, 'New enquiry'));
                enquiry.New_Sent__c = true;
                dirty = true;
            }
            if (due(enquiry.Stage__c, 'Follow-up', enquiry.Followup_Sent__c, enquiry.Followup_Due__c, nowAt)) {
                tasks.add(reminder(enquiry, 'Overdue follow-up'));
                enquiry.Followup_Sent__c = true;
                dirty = true;
            }
            if (due(enquiry.Stage__c, 'Quote open', enquiry.Quote_Sent__c, enquiry.Quote_Due__c, nowAt)) {
                tasks.add(reminder(enquiry, 'Open quote'));
                enquiry.Quote_Sent__c = true;
                dirty = true;
            }
            if (dirty) {
                changed.add(enquiry);
            }
        }

        Savepoint sp = Database.setSavepoint();
        try {
            if (!tasks.isEmpty()) {
                insert as user tasks;
            }
            if (!changed.isEmpty()) {
                update as user changed;
            }
        } catch (Exception ex) {
            Database.rollback(sp);
            throw ex;
        }
    }

    private static Boolean isOpenDemo(CG_Enquiry__c enquiry) {
        if (enquiry.External_Key__c == null || !enquiry.External_Key__c.startsWith('DEMO-')) {
            return false;
        }
        if (enquiry.Paused__c) {
            return false;
        }
        return enquiry.Stage__c == 'New'
            || enquiry.Stage__c == 'Follow-up'
            || enquiry.Stage__c == 'Quote open';
    }

    private static Boolean due(String stage, String expected, Boolean alreadySent, Datetime dueAt, Datetime nowAt) {
        return stage == expected && alreadySent != true && dueAt != null && dueAt <= nowAt;
    }

    private static Task reminder(CG_Enquiry__c enquiry, String kind) {
        return new Task(
            WhatId = enquiry.Id,
            OwnerId = enquiry.OwnerId,
            Subject = '[DEMO Coppergum] ' + kind,
            Status = 'Not Started',
            Priority = 'Normal',
            ActivityDate = Date.today(),
            Description = 'Synthetic internal reminder for the fictional Coppergum Plumbing demo. No customer message. The owner decides the next action.'
        );
    }
}
