### Measure 1
-  Total Appointments = COUNT(cleaned_dataset[AppointmentID])
### Measure 2
-  Attended Appointments = CALCULATE([Total Appointments], cleaned_dataset[No-show] = "No")
### Measure 3
- Missed Appointments = CALCULATE([Total Appointments], cleaned_dataset[No-show] = "Yes")
### Measure 4
- Attendance Rate = DIVIDE([Attended Appointments], [Total Appointments], 0)
### Measure 5
- No-Show Rate = DIVIDE([Missed Appointments], [Total Appointments], 0)
### Measure 6
- Unique Patients = DISTINCTCOUNT(cleaned_dataset[PatientId])
### Measure 7
- SMS Appointments = CALCULATE([Total Appointments], cleaned_dataset[SMS_received] = 1)
### Measure 8
- SMS Coverage = DIVIDE([SMS Appointments], [Total Appointments], 0)
### Measure 9
- Average Valid Lead Time = CALCULATE(AVERAGE(cleaned_dataset[Lead_Time_Days]), cleaned_dataset[Lead_Time_Days] >= 0)
### Measure 10
- Invalid Lead Time Records = CALCULATE([Total Appointments], cleaned_dataset[Invalid_Lead_Time] = 1)
