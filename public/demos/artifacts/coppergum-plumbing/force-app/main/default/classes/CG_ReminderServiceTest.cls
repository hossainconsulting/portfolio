@IsTest
private class CG_ReminderServiceTest {
    private static CG_Enquiry__c sample(String key, String stage) {
        CG_Enquiry__c enquiry = new CG_Enquiry__c(
            External_Key__c = 'DEMO-' + key,
            Stage__c = stage,
            Paused__c = false,
            New_Due__c = System.now().addHours(-1),
            Followup_Due__c = System.now().addHours(-1),
            Quote_Due__c = System.now().addHours(-1),
            Suburb__c = 'Marrickville',
            Trade__c = 'Hot water'
        );
        if (stage == 'Quote open') {
            enquiry.Quote_Amount__c = 480;
        }
        return enquiry;
    }

    @IsTest
    static void threeRemindersAreIdempotent() {
        List<CG_Enquiry__c> rows = new List<CG_Enquiry__c>{
            sample('new', 'New'),
            sample('follow', 'Follow-up'),
            sample('quote', 'Quote open')
        };
        insert rows;
        List<Id> ids = new List<Id>();
        for (CG_Enquiry__c row : rows) {
            ids.add(row.Id);
        }

        Test.startTest();
        CG_ReminderService.evaluate(ids);
        CG_ReminderService.evaluate(ids);
        Test.stopTest();

        List<Task> tasks = [SELECT OwnerId, Subject FROM Task WHERE WhatId IN :ids];
        System.assertEquals(3, tasks.size(), 'One task per due stage, and a second call adds none.');
        for (Task task : tasks) {
            System.assertEquals(UserInfo.getUserId(), task.OwnerId);
            System.assert(task.Subject.startsWith('[DEMO Coppergum]'), task.Subject);
        }
    }

    @IsTest
    static void futurePausedAndTerminalCreateNothing() {
        List<CG_Enquiry__c> rows = new List<CG_Enquiry__c>{
            sample('future', 'New'),
            sample('paused', 'Follow-up'),
            sample('booked', 'Booked'),
            sample('won', 'Closed won'),
            sample('lost', 'Closed lost')
        };
        rows[0].New_Due__c = System.now().addDays(1);
        rows[1].Paused__c = true;
        insert rows;
        List<Id> ids = new List<Id>();
        for (CG_Enquiry__c row : rows) {
            ids.add(row.Id);
        }

        Test.startTest();
        CG_ReminderService.evaluate(ids);
        Test.stopTest();

        System.assertEquals(0, [SELECT COUNT() FROM Task WHERE WhatId IN :ids]);
    }

    @IsTest
    static void rescheduleBeforeFiringIsRespected() {
        CG_Enquiry__c enquiry = sample('reschedule', 'Follow-up');
        insert enquiry;
        enquiry.Followup_Due__c = System.now().addDays(2);
        update enquiry;

        CG_ReminderService.evaluate(new List<Id>{ enquiry.Id });
        System.assertEquals(0, [SELECT COUNT() FROM Task WHERE WhatId = :enquiry.Id]);

        enquiry.Followup_Due__c = System.now().addHours(-1);
        update enquiry;
        CG_ReminderService.evaluate(new List<Id>{ enquiry.Id });
        System.assertEquals(1, [SELECT COUNT() FROM Task WHERE WhatId = :enquiry.Id]);

        enquiry.Followup_Due__c = System.now().addHours(-2);
        update enquiry;
        CG_ReminderService.evaluate(new List<Id>{ enquiry.Id });
        System.assertEquals(1, [SELECT COUNT() FROM Task WHERE WhatId = :enquiry.Id],
            'A sent reminder type does not fire a second time in this sample.');
    }

    @IsTest
    static void completedTaskStaysCompleted() {
        CG_Enquiry__c enquiry = sample('done', 'Follow-up');
        insert enquiry;
        CG_ReminderService.evaluate(new List<Id>{ enquiry.Id });
        Task task = [SELECT Id, Status FROM Task WHERE WhatId = :enquiry.Id];
        task.Status = 'Completed';
        update task;

        CG_ReminderService.evaluate(new List<Id>{ enquiry.Id });
        System.assertEquals('Completed', [SELECT Status FROM Task WHERE Id = :task.Id].Status);
        System.assertEquals(1, [SELECT COUNT() FROM Task WHERE WhatId = :enquiry.Id]);
    }

    @IsTest
    static void validationRejectsRealKeysDuplicatesAndEmptyQuotes() {
        CG_Enquiry__c enquiry = sample('unique', 'New');
        insert enquiry;

        Database.SaveResult duplicate = Database.insert(sample('unique', 'New'), false);
        System.assertEquals(false, duplicate.isSuccess(), 'External key is unique.');

        CG_Enquiry__c realKey = sample('bad', 'New');
        realKey.External_Key__c = 'REAL-100';
        Database.SaveResult rejected = Database.insert(realKey, false);
        System.assertEquals(false, rejected.isSuccess(), 'Only DEMO- keys are allowed.');

        CG_Enquiry__c quote = sample('noamount', 'Quote open');
        quote.Quote_Amount__c = null;
        Database.SaveResult noAmount = Database.insert(quote, false);
        System.assertEquals(false, noAmount.isSuccess(), 'Quote open needs a positive amount.');
    }

    @IsTest
    static void batchOfOneHundredAndAHardCap() {
        List<CG_Enquiry__c> rows = new List<CG_Enquiry__c>();
        for (Integer n = 0; n < 100; n++) {
            rows.add(sample('batch-' + n, 'New'));
        }
        insert rows;
        List<Id> ids = new List<Id>();
        for (CG_Enquiry__c row : rows) {
            ids.add(row.Id);
        }

        Test.startTest();
        CG_ReminderService.evaluate(ids);
        CG_ReminderService.evaluate(new List<Id>{ rows[0].Id, rows[0].Id });
        Test.stopTest();

        System.assertEquals(100, [SELECT COUNT() FROM Task WHERE WhatId IN :ids]);
        System.assertEquals(1, [SELECT COUNT() FROM Task WHERE WhatId = :rows[0].Id]);

        List<Id> tooMany = new List<Id>();
        for (Integer n = 0; n < 101; n++) {
            tooMany.add(UserInfo.getUserId());
        }
        Boolean refused = false;
        try {
            CG_ReminderService.evaluate(tooMany);
        } catch (CG_ReminderService.BatchTooLargeException ex) {
            refused = true;
        }
        System.assert(refused, 'More than 100 ids is rejected before any query.');
    }

    @IsTest
    static void emptyInputAndOuterRollback() {
        CG_ReminderService.evaluate(null);
        CG_ReminderService.evaluate(new List<Id>());

        CG_Enquiry__c enquiry = sample('rollback', 'New');
        insert enquiry;
        Savepoint baseline = Database.setSavepoint();
        CG_ReminderService.evaluate(new List<Id>{ enquiry.Id });
        System.assertEquals(1, [SELECT COUNT() FROM Task WHERE WhatId = :enquiry.Id]);

        Database.rollback(baseline);
        System.assertEquals(0, [SELECT COUNT() FROM Task WHERE WhatId = :enquiry.Id]);
        System.assertEquals(false, [SELECT New_Sent__c FROM CG_Enquiry__c WHERE Id = :enquiry.Id].New_Sent__c);
    }
}
