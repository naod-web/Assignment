============================Explanation of the Bug & Fix==========================================

**bug**  
The `Client.request()` method did not refresh the token when `oauth2_token` was a dictionary (instead of `OAuth2Token` instance) with an expired `expires_at` value. 
This caused the `test_api_request_refreshes_when_token_is_dict` test to fail.

**Why did it happen?**  
The refresh condition only checked for `None` or `OAuth2Token.expired`, but ignored the case when `oauth2_token` was a plain dict. 
The `isinstance(..., OAuth2Token)` check returned False, so refresh was skipped and the stale token was used.

**Why does your fix solve it?**  
I added an explicit `elif isinstance(self.oauth2_token, dict)` branch that checks `time.time() > expires_at` (using the same field the test sets). 
If expired, refresh is triggered and the header is correctly set using the dict's access_token (or the new token after refresh).

**One realistic case / edge case your tests still don’t cover**  
The tests do not cover the case where the refresh token request itself fails 
(e.g. network error, invalid refresh token, 401 response from server). 
In real code, we should add try/except around the refresh call and handle failure gracefully (e.g. raise custom exception or clear token).