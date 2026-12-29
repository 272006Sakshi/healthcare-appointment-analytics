DAX Measures
----
1. **Total Appointments** = COUNT(cleaned_dataset[AppointmentID])
2. **Attended Appointments** = CALCULATE([Total Appointments], cleaned_dataset[No-show] = "No")
3. **Missed Appointments** = CALCULATE([Total Appointments], cleaned_dataset[No-show] = "Yes")
4. **Attendance Rate** = DIVIDE([Attended Appointments], [Total Appointments], 0)
5. **No-Show Rate** = DIVIDE([Missed Appointments], [Total Appointments], 0)
6. **Unique Patients** = DISTINCTCOUNT(cleaned_dataset[PatientId])
7. **SMS Appointments** = CALCULATE([Total Appointments], cleaned_dataset[SMS_received] = 1)
8. **SMS Coverage** = DIVIDE([SMS Appointments], [Total Appointments], 0)
9. **Average Valid Lead Time** = CALCULATE(AVERAGE(cleaned_dataset[Lead_Time_Days]), cleaned_dataset[Lead_Time_Days] >= 0)
10. **Invalid Lead Time Records** = CALCULATE([Total Appointments], cleaned_dataset[Invalid_Lead_Time] = 1)
