# User Stories

### User Story 1
As an employee, I want to sign up with my company email so that only verified colleagues can use the platform.

**Acceptance Criteria**:
- The user enters a company email address and receives a verification link.
- The account is activated only after the link is opened, and emails from other domains are rejected.
- The user can complete the sign-up without contacting an administrator.

**Priority**: MVP

### User Story 2
As a driver, I want to publish a recurring commute with my route, work site, schedule and free seats so that colleagues can join me.

**Acceptance Criteria**:
- The driver chooses the days of the week, the departure time, the work site and the number of free seats (at least 1).
- The published commute repeats every week until the driver pauses or deletes it.
- The driver can edit or cancel a single day without changing the rest of the series.

**Priority**: MVP

### User Story 3
As a passenger, I want to search for rides that match my home area, work site and schedule so that I can find a commute that fits my day.

**Acceptance Criteria**:
- The passenger enters a home area, a work site and the days and times needed.
- The results show only commutes with free seats that match the schedule, with the driver's name, time and available seats.
- The passenger can sort or filter the results by departure time.

**Priority**: MVP

### User Story 4
As a passenger, I want to request a seat and receive a confirmation so that I know whether I have a ride.

**Acceptance Criteria**:
- The passenger can send a request for a seat in one step from the search results.
- The driver can accept or decline the request, and a request that is not answered in 24 hours expires.
- A confirmed seat reduces the number of free seats, and a full ride cannot receive new requests.

**Priority**: MVP

### User Story 5
As a passenger, I want to receive notifications about confirmations, changes and cancellations so that I am never surprised on the day of the ride.

**Acceptance Criteria**:
- The passenger is notified when a request is confirmed or declined, and when the time or route of a ride changes.
- The notification is sent as soon as the change is saved.
- The user can choose which notification types to receive.

**Priority**: High

### User Story 6
As a passenger, I want to be offered alternatives when my driver cancels so that I am not left without a way to work.

**Acceptance Criteria**:
- When a driver cancels a ride, every confirmed passenger is notified right away.
- The notification includes a list of other available rides that match the passenger's schedule.
- If the passenger finds no alternative, the system records a ride credit for a later trip.

**Priority**: High

### User Story 7
As a driver or passenger, I want my exact home address to stay hidden so that my privacy is protected.

**Acceptance Criteria**:
- Other users only see an approximate area (for example the neighborhood), never the full address.
- The exact pick-up point is shared only with the people in a confirmed ride.
- The user can delete their address data from their profile.

**Priority**: High

### User Story 8
As a driver, I want a suggested contribution per passenger so that fuel and parking costs are shared fairly.

**Acceptance Criteria**:
- The system suggests an amount per passenger based on the distance of the commute.
- The driver can accept the suggestion or set another amount within the limits defined by the company.
- Passengers see the amount before they send a request.

**Priority**: High

### User Story 9
As a passenger, I want to pay my contribution inside the app so that I do not have to carry cash.

**Acceptance Criteria**:
- The passenger can pay the agreed contribution with a saved payment method after a ride.
- The driver receives a receipt and the passenger receives a payment confirmation.
- Paying in the app is optional, and a ride can also be settled outside the app.

**Priority**: Medium

### User Story 10
As a driver or passenger, I want to rate my fellow riders so that the community stays reliable and respectful.

**Acceptance Criteria**:
- After a completed ride, each participant can give a rating from 1 to 5 and an optional comment.
- Ratings are shown as an average on the profile, and a user can only rate people who shared a ride with them.
- A user can report an inappropriate comment to the administrators.

**Priority**: Medium

### User Story 11
As an employee, I want to see the eco-impact of my shared rides so that I can see the difference I make.

**Acceptance Criteria**:
- The profile shows the total kilometers shared and the estimated emissions avoided.
- The values are updated after every completed ride.
- The method used to estimate the emissions is explained on the same screen.

**Priority**: Low

### User Story 12
As a company administrator, I want a dashboard with aggregated reports so that I can measure the program without seeing personal data.

**Acceptance Criteria**:
- The dashboard shows the number of active users, shared rides and estimated emissions avoided, by month and by work site.
- The reports contain only aggregated data and never show individual home addresses.
- The administrator can export a report in CSV format.

**Priority**: High
