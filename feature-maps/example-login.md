# Feature Map: Login

## Journey
1. Open the login page.
   - **Expected:** email and password fields are visible, submit button is disabled until both are filled.
2. Enter a valid email and password, submit.
   - **Expected:** redirected to the dashboard; the user's name appears in the header.
3. Log out, then enter a wrong password, submit.
   - **Expected:** stays on the login page; an inline error message names the field.

## Evidence to capture (Rule 1)
- Screenshot after step 2 showing the dashboard and header name.
- Screenshot after step 3 showing the inline error.
- The request/response pair for the failed login (status code + body), not just the UI state.

## Scope
Covers only the login flow. A change to signup or password reset needs its own feature map.
