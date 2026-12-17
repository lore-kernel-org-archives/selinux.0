Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531719;
	b=iHUYonrXUJi/lab5Nx6gYAIuKnylcKzOgzmPUBRhzsTpsd+1aBjX1KHfzZ0w5zsb4+jb
	 ZG1L/bvMVbxgeCBb8R5BvsP2pIXw7WM/8LY8wK7N0bOdDR/WT0LdfEoFnSld3HDMzti/V
	 x8ksaGrHOUeTCoMQAQ2CTBrv/k/9G9NBTSHJ2uNpqc4+Jl60BDUv2x3jxts1SeW2Wyieo
	 /t+XnjsO1e7YLRqcTa8KPUyru3uCR33cNtU0tu1KyDa6l0bSgeG1hsxO4fHuBn4hR/6H4
	 VSVkGN/sIePL22J3gF4KjBVGELkW6LenkPE4JkZQI4eGuvcabbZfajM9p4z2CCXc2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xfH3m6SmiJnHNxF083fd0tR4Nm+PIARAQ/FbHW1XgEE=;
	b=VxTRq7klidGrXiVA7g48u9lrvbRtWLjciIe96dkFyr0aAvVmiH/wazB/kb0QgA6Na4Tz
	 INZ5lVnlyNc3IQJ7RuYzXsG5lKer2qWOBB2iux/t1rHOWHGCDMv/2sVc7DbALEV5yzQTJ
	 fbenQmIP/rqFmsDKvIucaPvf6ntWGX2dIYhCMHL6656vYRAMh/WyeUxUmWf8wNWMG7Z78
	 v0xPe81DQIqY93uJv0Vg9dUPoXbje+/j9kx82DwnK9su4tTVD4ebjgVuOQNwnPOJmsLsp
	 XmREydor8LDsWiVEYMOaVIdMp/0BLpI32a09Cr0VJq+UkwI2HBwxrftePP9QsNKM2+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpcXDhdW;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2596606A688
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2596606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpcXDhdW
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923f3cc84f5so6903816d6.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531718; x=1798136518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfH3m6SmiJnHNxF083fd0tR4Nm+PIARAQ/FbHW1XgEE=;
        b=QpcXDhdWCMCqwH0pJ7Euo17inDziKuZk0WKg2I68VGvGDnsQ+dp/GtnlMi5c6+1hIy
         27dZPvtTq6E6HXw2J82uDr+f6RjrSxcAwNcpV9muX/M6A1WyERICcSqv+pScrSJI6MVA
         pOCLhV+qfhpIOYos+8hggXXHC1aCS1KIB6fwWDdlzbH5zkyLXJe6Kpgtj7UCI+2kYyIm
         oL5fYwgoX1c95Ps+0PZKg0nb+BPVppEi/Vl0Gyqaf32AAH9jTFz4XZGDno+j/3oLMsdr
         RFwMdsJEcgQOwmNKZHedYLlJCW9f4qEOP3vVzhPZWZSs8RcjjNEZ5aZd7CZ+gbXT4Bhc
         6pbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531718; x=1798136518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xfH3m6SmiJnHNxF083fd0tR4Nm+PIARAQ/FbHW1XgEE=;
        b=fGWMx9qPXR4shI9cRE/Oqv0WSWYt5xMx5d5oGaN2+nnaJFGN7MBDv+KSsAg3dcO7ah
         5x096gFLnqoDoQcMMCUdmmHB6fx5SxNkfOcvlTHZRO+2VBamW8zeEAnvbMHgxKbC4tU/
         8zKVUvEGTyrx4bk/VuKP+uENU2YDzjwtE51CIYzsKi9Ex8sBdPVUFs/S8WRxjo89ouBj
         klrMT7xCwKW0pYuYRx6O0bRWoxH8bbPIXztIIMkxzuGC9X2HEYti3pz7PnQSkzZKC8Be
         jzGHanceO2BJYKf/K9FdnTjFdWUMhtk+/fxaLQ5ujeO8riuo33o0RwWVyEI4zVOPmLQz
         a1sA==
X-Gm-Message-State: AB4q+uEugJj41IR1hXucn3VxuAqAuLrf3YlKMgJSgRTq9fvRdspEZ+Ty
	s2dRtJrFBOVBgX21VhFdg64FpSrs2tDaH7IrT5KX0iO3/LucCPch/f6vcGI//3AI
X-Gm-Gg: AZFdTZerUUn4wHdjAcfnUpIRy+YgyHAXzspYmBIqPngVqhJwJ3hPHbqvyMaskwLuQYz
	OmeR0fh7Ccx5P5nHa6oBl6nSHCH4wSADj8nWCXmyDRV5lcpRovtVzfmU1YDi56LZ6vGj2jccDN/
	50wgYYiVdnhZoCZF6AlZ1abN+E8BXsKjhe417fgkEpKcTMlvt8t1Vw4pLD4Jjvw9Qy34m/ipeu2
	pyNHKe3WcS6rn+AeuRg6ZsY49SiLiIwx0Qlp9nVF+ekFti9pW+HSjpYmkMZMqUt+u2VUk+D5GaF
	7fa1mBvAyspVLLxifnpa+grwg/SRCxsuq6KkPeXoYUvSgrh8wPFsggQarXfri74b/jVkqTKE2qw
	53kh8HGgoUboxqfIKdhnC+HrXe6+1ukHlOpDXowxTKhyccxipQD/QsxGmxL0t4PZwSjsQQvU2uf
	bajkS4xtai5O+81WY60eUodY/rW5kVPmQZspWYdgM2hKZ1zkKDjUPiayME0k994l5EeGrw7OU6C
	3GepdO4X+RjwbNe8aih8v9Zip6O1Ac2pWth4xPqMeV7Cc4ncF+ta5uvFybGdvTnZtWCkzKHfFeX
	u111b7+oHzYngOv30WGDuUWLUNsXgaHkKW3DNQ79sWXaKBWjtxGbk2Kx0OscLXke2QlS8oySK/l
	GB7uhjOTRSQsROvJojMKEEt4k9IOuMxbJ2v8welY1TSMGvCE64dCGLMeAu0FcLMwjfZwp7KPfKq
	pkO7W26SfYMAiks3UmaBqLLh5JhbcF4NJJz8VXpjnvjYRM8aXFDZRiYW3zUXYIIfYI8lm0
X-Received: by 2002:a05:6214:5296:b0:91e:b488:5e30 with SMTP id 6a1803df08f44-924533bde23mr49090326d6.58.1797531717646;
        Thu, 17 Dec 2026 10:21:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm50219766d6.7.2026.12.17.10.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v4 5/6] libsemanage: find pending users when adding a login mapping
Date: Thu, 17 Dec 2026 13:21:35 -0500
Message-ID: <20261217182136.1937105-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
References: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

semanage_seuser_modify_local() looks up the SELinux user of the mapping
twice: for its MLS range, if the caller gave none, and for its roles, for
the audit record. Both lookups only search the policy users, which do not
include a user added earlier in the same transaction, and have the old
range and roles of a user modified in it. Adding a mapping without a range
to a new user therefore fails, one to a modified user gets the old range,
and the audit record lacks the roles or has the old ones.

Look for a local record first and fall back to the policy. Keep using the
policy for the roles of the previous mapping in the audit record, since
those are the roles before the change.

The local record may also be missing because the transaction deleted it.
The kernel policy still includes the deleted record, since the last commit
merged it, so a mapping to a policy user would get the range of the deleted
override. If that is wider than the range of the policy user, the commit
fails; if it is narrower, the mapping silently gets the wrong range. Use the
linked policy (policy.linked), which has no local changes, when there is no
local record and the transaction has modified the local users. Open it as a
database, so that it is only read once for any number of mappings.

A store that has not been rebuilt since libsemanage 2.7 has no linked
policy. Keep using its kernel policy then, as before this change, until the
next rebuild writes one. Do not use the linked policy of a read-only store
instead: it belongs to another kernel policy, and may lack users of this one.
A mapping to a user whose local record is deleted in the same transaction
still gets the range of that record in this case.

If the store has neither, use the first read-only store with a policy, and
fail if its linked policy cannot be read. Going on to the next store would
silently give the mapping the range from a policy that is not in use.

If the user does not exist, say so instead of only "could not query record
value". Adding a mapping without a range before its user, in the same
transaction, still fails this way, as there is no range to give it yet.

Fixes: 56d9d20a647a ("Pull auditing into libsemanage.")
Reported-by: Dennis Lamm <dennis.lamm@pm.me>
Link: https://lore.kernel.org/selinux/VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  |  11 +-
 libsemanage/src/handle.h                      |  11 +-
 libsemanage/src/seusers_local.c               | 120 ++++++-
 libsemanage/src/user_internal.h               |   2 +
 libsemanage/src/users_base_policydb.c         |   8 +-
 .../tests/regression/test_pending_user.c      | 326 +++++++++++++++++-
 6 files changed, 456 insertions(+), 22 deletions(-)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 5200c7942495..e87c05dff672 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -294,8 +294,14 @@ int semanage_direct_connect(semanage_handle_t *sh)
 		goto err;
 
 	/* Object databases: local modifications + policy */
-	if (user_base_policydb_dbase_init(
-		    sh, semanage_user_base_dbase_policy(sh)) < 0)
+	if (user_base_policydb_dbase_init(sh, SEMANAGE_STORE_KERNEL,
+					  semanage_user_base_dbase_policy(sh)) <
+	    0)
+		goto err;
+
+	if (user_base_policydb_dbase_init(sh, SEMANAGE_LINKED,
+					  semanage_user_base_dbase_linked(sh)) <
+	    0)
 		goto err;
 
 	if (user_extra_file_dbase_init(
@@ -429,6 +435,7 @@ static int semanage_direct_disconnect(semanage_handle_t *sh)
 
 	/* Release object databases: local modifications + policy */
 	user_base_policydb_dbase_release(semanage_user_base_dbase_policy(sh));
+	user_base_policydb_dbase_release(semanage_user_base_dbase_linked(sh));
 	user_extra_file_dbase_release(semanage_user_extra_dbase_policy(sh));
 	user_join_dbase_release(semanage_user_dbase_policy(sh));
 	port_policydb_dbase_release(semanage_port_dbase_policy(sh));
diff --git a/libsemanage/src/handle.h b/libsemanage/src/handle.h
index 4ebb5adfd922..7028cd98231d 100644
--- a/libsemanage/src/handle.h
+++ b/libsemanage/src/handle.h
@@ -83,7 +83,7 @@ struct semanage_handle {
 	const struct semanage_policy_table *funcs;
 
 	/* Object databases */
-#define DBASE_COUNT 24
+#define DBASE_COUNT 25
 
 /* Local modifications */
 #define DBASE_LOCAL_USERS_BASE 0
@@ -114,6 +114,9 @@ struct semanage_handle {
 
 /* Active kernel policy */
 #define DBASE_ACTIVE_BOOLEANS 23
+
+/* Linked policy, without local modifications */
+#define DBASE_LINKED_USERS_BASE 24
 	dbase_config_t dbase[DBASE_COUNT];
 };
 
@@ -191,6 +194,12 @@ semanage_user_base_dbase_policy(semanage_handle_t *handle)
 	return &handle->dbase[DBASE_POLICY_USERS_BASE];
 }
 
+static inline dbase_config_t *
+semanage_user_base_dbase_linked(semanage_handle_t *handle)
+{
+	return &handle->dbase[DBASE_LINKED_USERS_BASE];
+}
+
 static inline dbase_config_t *
 semanage_user_extra_dbase_policy(semanage_handle_t *handle)
 {
diff --git a/libsemanage/src/seusers_local.c b/libsemanage/src/seusers_local.c
index 865fe4616b73..d00e68685581 100644
--- a/libsemanage/src/seusers_local.c
+++ b/libsemanage/src/seusers_local.c
@@ -10,15 +10,102 @@ typedef struct semanage_seuser record_t;
 #include <sepol/context.h>
 #include <libaudit.h>
 #include <errno.h>
+#include <stdbool.h>
+#include <unistd.h>
 #include "user_internal.h"
 #include "seuser_internal.h"
 #include "handle.h"
+#include "semanage_store.h"
 #include "database.h"
 #include "debug.h"
 #include "string.h"
 #include <stdlib.h>
 
-static char *semanage_user_roles(semanage_handle_t *handle, const char *sename)
+/* Is there a linked policy for the kernel policy in use? A store that has not
+ * been rebuilt since libsemanage 2.7 has none. Do not go on to the next store
+ * then: its linked policy belongs to another kernel policy. If this cannot be
+ * determined, assume that there is one, so that reading it reports the error.
+ */
+static bool have_linked_policy(semanage_handle_t *handle)
+{
+	const char *path;
+	unsigned int i;
+
+	for (i = 0; (path = semanage_policydb_path(handle->is_in_transaction,
+						   SEMANAGE_LINKED, i));
+	     i++) {
+		if (access(path, F_OK) == 0 || errno != ENOENT)
+			return true;
+		path = semanage_policydb_path(handle->is_in_transaction,
+					      SEMANAGE_STORE_KERNEL, i);
+		if (access(path, F_OK) == 0 || errno != ENOENT)
+			return false;
+	}
+	return false;
+}
+
+/* Look up a user in the linked policy, which has no local modifications.
+ * The record has the default prefix: that is not in the policy.
+ * Returns 1 if the user was found, 0 if it does not exist, < 0 on error. */
+static int query_linked_user(semanage_handle_t *handle,
+			     const semanage_user_key_t *key,
+			     semanage_user_t **user)
+{
+	dbase_config_t *dconfig = semanage_user_base_dbase_linked(handle);
+	semanage_user_base_t *base = NULL;
+	int exists, rc;
+
+	if (dbase_exists(handle, dconfig, (const record_key_t *)key, &exists) <
+	    0)
+		return -1;
+	if (!exists)
+		return 0;
+
+	if (dbase_query(handle, dconfig, (const record_key_t *)key,
+			(record_t **)&base) < 0)
+		return -1;
+	rc = semanage_user_join(handle, base, NULL, user);
+	semanage_user_base_free(base);
+	return rc < 0 ? -1 : 1;
+}
+
+/* Look up the user of a new login mapping. The local record comes first: it
+ * overrides the policy, and only there is a user found that was added or
+ * modified earlier in the same transaction.
+ * Without one, the user may have had a local record that the transaction
+ * deleted. The kernel policy still includes it, so use the linked policy if
+ * there is one.
+ * Returns 1 if the user was found, 0 if it does not exist, < 0 on error. */
+static int query_new_user(semanage_handle_t *handle,
+			  const semanage_user_key_t *key,
+			  semanage_user_t **user)
+{
+	dbase_config_t *local = semanage_user_dbase_local(handle);
+	int exists, rc;
+
+	if (semanage_user_exists_local(handle, key, &exists) < 0)
+		return -1;
+	if (exists) {
+		rc = semanage_user_query_local(handle, key, user);
+		return rc < 0 ? -1 : 1;
+	}
+
+	if (local->dtable->is_modified(local->dbase) &&
+	    have_linked_policy(handle))
+		return query_linked_user(handle, key, user);
+
+	if (semanage_user_exists(handle, key, &exists) < 0)
+		return -1;
+	if (exists) {
+		rc = semanage_user_query(handle, key, user);
+		return rc < 0 ? -1 : 1;
+	}
+
+	return 0;
+}
+
+static char *semanage_user_roles(semanage_handle_t *handle, const char *sename,
+				 bool new_user)
 {
 	char *roles = NULL;
 	unsigned int num_roles;
@@ -27,8 +114,13 @@ static char *semanage_user_roles(semanage_handle_t *handle, const char *sename)
 	const char **roles_arr;
 	semanage_user_key_t *key = NULL;
 	semanage_user_t *user;
+	bool found;
 	if (semanage_user_key_create(handle, sename, &key) >= 0) {
-		if (semanage_user_query(handle, key, &user) >= 0) {
+		if (new_user)
+			found = query_new_user(handle, key, &user) > 0;
+		else
+			found = semanage_user_query(handle, key, &user) >= 0;
+		if (found) {
 			if (semanage_user_get_roles(handle, user, &roles_arr,
 						    &num_roles) >= 0) {
 				for (i = 0; i < num_roles; i++) {
@@ -77,13 +169,13 @@ static int semanage_seuser_audit(semanage_handle_t *handle,
 		name = semanage_seuser_get_name(previous);
 		psename = semanage_seuser_get_sename(previous);
 		pmls = semanage_seuser_get_mlsrange(previous);
-		proles = semanage_user_roles(handle, psename);
+		proles = semanage_user_roles(handle, psename, false);
 	}
 	if (seuser) {
 		name = semanage_seuser_get_name(seuser);
 		sename = semanage_seuser_get_sename(seuser);
 		mls = semanage_seuser_get_mlsrange(seuser);
-		roles = semanage_user_roles(handle, sename);
+		roles = semanage_user_roles(handle, sename, true);
 	}
 	if (audit_type != AUDIT_ROLE_REMOVE) {
 		if (sename && (!psename || strcmp(psename, sename) != 0)) {
@@ -154,14 +246,24 @@ int semanage_seuser_modify_local(semanage_handle_t *handle,
 		if (rc < 0)
 			goto err;
 
-		rc = semanage_user_query(handle, ukey, &u);
+		rc = query_new_user(handle, ukey, &u);
 		semanage_user_key_free(ukey);
-		if (rc >= 0) {
-			mls_range = semanage_user_get_mlsrange(u);
+		if (rc == 0) {
+			ERR(handle,
+			    "selinux user %s does not exist, could not get "
+			    "its MLS range",
+			    sename);
+			errno = EINVAL;
+			rc = -1;
+		}
+		if (rc < 0)
+			goto err;
+
+		mls_range = semanage_user_get_mlsrange(u);
+		if (mls_range)
 			rc = semanage_seuser_set_mlsrange(handle, new,
 							  mls_range);
-			semanage_user_free(u);
-		}
+		semanage_user_free(u);
 		if (rc < 0)
 			goto err;
 	}
diff --git a/libsemanage/src/user_internal.h b/libsemanage/src/user_internal.h
index 9e3cce92e27b..83a9e7b039cf 100644
--- a/libsemanage/src/user_internal.h
+++ b/libsemanage/src/user_internal.h
@@ -7,6 +7,7 @@
 #include <semanage/users_policy.h>
 #include "database.h"
 #include "handle.h"
+#include "semanage_store.h"
 
 /* USER record: method table */
 extern const record_table_t SEMANAGE_USER_RTABLE;
@@ -35,6 +36,7 @@ extern void user_extra_file_dbase_release(dbase_config_t *dconfig);
 
 /* USER BASE record, POLICYDB backend */
 extern int user_base_policydb_dbase_init(semanage_handle_t *handle,
+					 enum semanage_sandbox_defs file,
 					 dbase_config_t *dconfig);
 
 extern void user_base_policydb_dbase_release(dbase_config_t *dconfig);
diff --git a/libsemanage/src/users_base_policydb.c b/libsemanage/src/users_base_policydb.c
index 5a68de2e4e62..0d8589dcd784 100644
--- a/libsemanage/src/users_base_policydb.c
+++ b/libsemanage/src/users_base_policydb.c
@@ -32,7 +32,6 @@ typedef struct dbase_policydb dbase_t;
 #include "user_internal.h"
 #include "debug.h"
 #include "database_policydb.h"
-#include "semanage_store.h"
 
 /* USER BASE record: POLICYDB extension: method table */
 static const record_policydb_table_t SEMANAGE_USER_BASE_POLICYDB_RTABLE = {
@@ -46,11 +45,12 @@ static const record_policydb_table_t SEMANAGE_USER_BASE_POLICYDB_RTABLE = {
 };
 
 int user_base_policydb_dbase_init(semanage_handle_t *handle,
+				  enum semanage_sandbox_defs file,
 				  dbase_config_t *dconfig)
 {
-	if (dbase_policydb_init(
-		    handle, SEMANAGE_STORE_KERNEL, &SEMANAGE_USER_BASE_RTABLE,
-		    &SEMANAGE_USER_BASE_POLICYDB_RTABLE, &dconfig->dbase) < 0)
+	if (dbase_policydb_init(handle, file, &SEMANAGE_USER_BASE_RTABLE,
+				&SEMANAGE_USER_BASE_POLICYDB_RTABLE,
+				&dconfig->dbase) < 0)
 		return STATUS_ERR;
 
 	dconfig->dtable = &SEMANAGE_POLICYDB_DTABLE;
diff --git a/libsemanage/tests/regression/test_pending_user.c b/libsemanage/tests/regression/test_pending_user.c
index 8ac902f02214..9dd0a8e45c3c 100644
--- a/libsemanage/tests/regression/test_pending_user.c
+++ b/libsemanage/tests/regression/test_pending_user.c
@@ -10,6 +10,8 @@
 #include <stdlib.h>
 #include <string.h>
 #include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
 #include <semanage/semanage.h>
 
 static char root[] = "/tmp/semanage-pending-user-XXXXXX";
@@ -36,6 +38,10 @@ static const char base[] =
 	"(userrole system_u test_r)\n"
 	"(userlevel system_u (s0))\n"
 	"(userrange system_u ((s0) (s0)))\n"
+	"(user wide_u)\n"
+	"(userrole wide_u test_r)\n"
+	"(userlevel wide_u (s0))\n"
+	"(userrange wide_u ((s0) (s0 (c0))))\n"
 	"(sidcontext security (system_u object_r test_t ((s0) (s0))))\n"
 	"(class test_class (test_perm))\n"
 	"(classorder (test_class))\n"
@@ -64,6 +70,17 @@ static void write_file(const char *file, const char *text)
 	assert(fclose(fp) == 0);
 }
 
+static void write_conf(const char *ro_roots)
+{
+	char conf[PATH_MAX];
+
+	snprintf(conf, sizeof(conf),
+		 "usepasswd = false\n%s[sefcontext_compile]\n"
+		 "path = /bin/true\nargs = $@\n[end]\n",
+		 ro_roots);
+	write_file("/etc/selinux/semanage.conf", conf);
+}
+
 static int remove_entry(const char *path,
 			__attribute__((unused)) const struct stat *sb,
 			__attribute__((unused)) int type,
@@ -72,12 +89,14 @@ static int remove_entry(const char *path,
 	return remove(path);
 }
 
+static const char *store_root = "";
+
 static semanage_handle_t *begin(void)
 {
 	semanage_handle_t *sh = semanage_handle_create();
 
 	assert(sh);
-	semanage_set_store_root(sh, "");
+	semanage_set_store_root(sh, store_root);
 	semanage_select_store(sh, "store", SEMANAGE_CON_DIRECT);
 	semanage_set_reload(sh, 0);
 	semanage_set_check_contexts(sh, 0);
@@ -114,6 +133,16 @@ static void set_user(semanage_handle_t *sh, const char *name, const char *range,
 	semanage_user_key_free(key);
 }
 
+/* Delete the local record of a user. */
+static void del_user(semanage_handle_t *sh, const char *name)
+{
+	semanage_user_key_t *key;
+
+	assert(semanage_user_key_create(sh, name, &key) >= 0);
+	assert(semanage_user_del_local(sh, key) >= 0);
+	semanage_user_key_free(key);
+}
+
 static int set_login(semanage_handle_t *sh, const char *name, const char *user,
 		     const char *range)
 {
@@ -196,6 +225,85 @@ static void test_commit(void)
 	check_login("fourth", NULL, NULL);
 }
 
+/* Without a range, the mapping gets that of the user. */
+static void test_default_range(void)
+{
+	semanage_handle_t *sh;
+	char path[PATH_MAX];
+
+	/* A user added in the transaction */
+	sh = begin();
+	set_user(sh, "fifth_u", "s0-s0:c0", 0);
+	assert(set_login(sh, "fifth", "fifth_u", NULL) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("fifth", "fifth_u", "s0-s0:c0");
+
+	/* A user modified in the transaction */
+	sh = begin();
+	set_user(sh, "fifth_u", "s0", 1);
+	assert(set_login(sh, "fifth", "fifth_u", NULL) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("fifth", "fifth_u", "s0");
+
+	/* A policy user whose wider override is deleted in the transaction */
+	sh = begin();
+	set_user(sh, "system_u", "s0-s0:c0", 1);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	sh = begin();
+	del_user(sh, "system_u");
+	assert(set_login(sh, "tenth", "system_u", NULL) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("tenth", "system_u", "s0");
+
+	/* The same with a narrower override */
+	sh = begin();
+	set_user(sh, "wide_u", "s0", 1);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	sh = begin();
+	del_user(sh, "wide_u");
+	assert(set_login(sh, "eighth", "wide_u", NULL) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("eighth", "wide_u", "s0-s0:c0");
+
+	/* A user with no local record */
+	sh = begin();
+	assert(set_login(sh, "sixth", "system_u", NULL) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("sixth", "system_u", "s0");
+
+	/* A user that does not exist */
+	sh = begin();
+	assert(set_login(sh, "seventh", "missing_u", NULL) < 0);
+	end(sh);
+
+	/* A user that only had a local record, deleted in the transaction */
+	sh = begin();
+	set_user(sh, "local_u", "s0", 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	sh = begin();
+	del_user(sh, "local_u");
+	assert(set_login(sh, "ninth", "local_u", NULL) < 0);
+	end(sh);
+
+	/* A policy user, when local users changed but there is no linked policy */
+	snprintf(path, sizeof(path), "%s/store/active/policy.linked", root);
+	assert(remove(path) == 0);
+	sh = begin();
+	del_user(sh, "local_u");
+	assert(set_login(sh, "eleventh", "system_u", NULL) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("eleventh", "system_u", "s0");
+}
+
 /* Does a path with this last component have a home directory context? */
 static bool has_homedir_context(const char *last)
 {
@@ -268,6 +376,188 @@ static void test_failed_commit(void)
 	end(sh);
 }
 
+/* Run something in a child, and wait for it in the parent. The library only
+ * sets the paths of the store once in a process. */
+static bool in_child(void)
+{
+	int status;
+	pid_t pid = fork();
+
+	assert(pid >= 0);
+	if (pid == 0)
+		return true;
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	return false;
+}
+
+/* Build a read-only store in which vendor_u has this range. */
+static void make_vendor_store(const char *name, const char *high)
+{
+	semanage_handle_t *sh;
+	char path[PATH_MAX], cil[sizeof(base) + 256];
+	size_t i;
+	static const char *const dirs[] = { "",
+					    "/store",
+					    "/store/active",
+					    "/store/active/modules",
+					    "/store/active/modules/100",
+					    "/store/active/modules/100/base" };
+
+	for (i = 0; i < sizeof(dirs) / sizeof(dirs[0]); i++) {
+		snprintf(path, sizeof(path), "%s%s", name, dirs[i]);
+		make_dir(path);
+	}
+	snprintf(cil, sizeof(cil),
+		 "%s(user vendor_u)\n(userrole vendor_u test_r)\n"
+		 "(userlevel vendor_u (s0))\n"
+		 "(userrange vendor_u ((s0) %s))\n",
+		 base, high);
+	snprintf(path, sizeof(path), "%s/store/active/modules/100/base/cil",
+		 name);
+	write_file(path, cil);
+	snprintf(path, sizeof(path),
+		 "%s/store/active/modules/100/base/lang_ext", name);
+	write_file(path, "cil");
+
+	store_root = name;
+	sh = begin();
+	semanage_set_rebuild(sh, 1);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+}
+
+static void build_vendor_store(const char *name, const char *high)
+{
+	if (in_child()) {
+		make_vendor_store(name, high);
+		_exit(0);
+	}
+}
+
+static void store_path(char path[PATH_MAX], const char *name, const char *file)
+{
+	int len = snprintf(path, PATH_MAX, "%s%s/store/active/%s", root, name,
+			   file);
+
+	assert(len > 0 && len < PATH_MAX);
+}
+
+/* Add a mapping to vendor_u in the transaction that deletes its override. */
+static int login_without_override(semanage_handle_t **sh, const char *name)
+{
+	*sh = begin();
+	del_user(*sh, "vendor_u");
+	return set_login(*sh, name, "vendor_u", NULL);
+}
+
+/* A store with a kernel policy of its own, but no linked policy, does not use
+ * the linked policy of a read-only store. */
+static void test_own_kernel_policy(const char *wstore, const char *vendor,
+				   const char *range)
+{
+	semanage_handle_t *sh;
+	char path[PATH_MAX], conf[128];
+
+	snprintf(conf, sizeof(conf), "ro-store-root = %s\n", vendor);
+	write_conf(conf);
+	store_root = wstore;
+	store_path(path, wstore, "policy.linked");
+	assert(remove(path) == 0);
+
+	sh = begin();
+	set_user(sh, "other_u", "s0", 0);
+	assert(set_login(sh, "own", "vendor_u", NULL) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("own", "vendor_u", range);
+}
+
+/* Leave only the local records in a store. */
+static void remove_policies(const char *name)
+{
+	char path[PATH_MAX];
+
+	store_path(path, name, "policy.linked");
+	assert(remove(path) == 0);
+	store_path(path, name, "policy.kern");
+	assert(remove(path) == 0);
+}
+
+/* If the writable store has no policy, the linked policy comes from the first
+ * read-only store with a policy. One that cannot be read is an error, not a
+ * reason to use the next store. */
+static void test_vendor_range(const char *high, const char *low,
+			      const char *range, const char *low_range,
+			      const char *wstore)
+{
+	const char *override = low_range;
+	semanage_handle_t *sh;
+	semanage_seuser_key_t *key;
+	semanage_seuser_t *seuser;
+	char linked[PATH_MAX], moved[PATH_MAX], locked[PATH_MAX];
+	char high_kern[PATH_MAX], low_kern[PATH_MAX], conf[128];
+
+	make_dir(wstore);
+	store_root = wstore;
+	snprintf(conf, sizeof(conf), "ro-store-root = %s:%s\n", high, low);
+	write_conf(conf);
+
+	sh = begin();
+	set_user(sh, "vendor_u", override, 1);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	remove_policies(wstore);
+
+	store_path(linked, high, "policy.linked");
+	snprintf(locked, sizeof(locked), "%s%s/locked", root, high);
+	snprintf(moved, sizeof(moved), "%s%s/locked/policy.linked", root, high);
+	assert(mkdir(locked, 0700) == 0);
+	assert(rename(linked, moved) == 0);
+
+	/* A symbolic link that leads nowhere else */
+	assert(symlink("policy.linked", linked) == 0);
+	assert(login_without_override(&sh, "vendor") < 0);
+	end(sh);
+	assert(remove(linked) == 0);
+
+	/* A directory that cannot be searched, except by root */
+	assert(symlink(moved, linked) == 0);
+	if (geteuid() != 0) {
+		assert(chmod(locked, 0) == 0);
+		assert(login_without_override(&sh, "vendor") < 0);
+		end(sh);
+		assert(chmod(locked, 0700) == 0);
+	}
+
+	assert(login_without_override(&sh, "vendor") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	check_login("vendor", "vendor_u", range);
+
+	sh = begin();
+	assert(semanage_seuser_key_create(sh, "vendor", &key) >= 0);
+	assert(semanage_seuser_del_local(sh, key) >= 0);
+	set_user(sh, "vendor_u", override, 1);
+	assert(semanage_commit(sh) >= 0);
+	end(sh);
+	remove_policies(wstore);
+
+	/* Without any policy in the first store, the next store is used. Give
+	 * that the kernel policy of the first one, to tell its policies apart.
+	 */
+	assert(remove(linked) == 0);
+	store_path(high_kern, high, "policy.kern");
+	store_path(low_kern, low, "policy.kern");
+	assert(rename(high_kern, low_kern) == 0);
+	assert(login_without_override(&sh, "vendor") >= 0);
+	assert(semanage_seuser_query_local(sh, key, &seuser) >= 0);
+	assert(!strcmp(semanage_seuser_get_mlsrange(seuser), low_range));
+	semanage_seuser_free(seuser);
+	semanage_seuser_key_free(key);
+	end(sh);
+}
+
 int main(void)
 {
 	semanage_handle_t *sh;
@@ -275,11 +565,7 @@ int main(void)
 	assert(mkdtemp(root));
 	make_dir("/etc");
 	make_dir("/etc/selinux");
-	write_file("/etc/selinux/semanage.conf", "usepasswd = false\n"
-						 "[sefcontext_compile]\n"
-						 "path = /bin/true\n"
-						 "args = $@\n"
-						 "[end]\n");
+	write_conf("");
 	make_dir("/store");
 	make_dir("/store/active");
 	make_dir("/store/active/modules");
@@ -289,12 +575,40 @@ int main(void)
 	write_file("/store/active/modules/100/base/lang_ext", "cil");
 	assert(semanage_set_root(root) == 0);
 
+	/* Each test changes the read-only stores, so it gets its own. */
+	build_vendor_store("/narrow1", "(s0)");
+	build_vendor_store("/wide1", "(s0 (c0))");
+	build_vendor_store("/narrow2", "(s0)");
+	build_vendor_store("/wide2", "(s0 (c0))");
+	build_vendor_store("/own1", "(s0)");
+	build_vendor_store("/own2", "(s0 (c0))");
+	if (in_child()) {
+		test_own_kernel_policy("/own1", "/wide1", "s0");
+		_exit(0);
+	}
+	if (in_child()) {
+		test_own_kernel_policy("/own2", "/narrow1", "s0-s0:c0");
+		_exit(0);
+	}
+	if (in_child()) {
+		test_vendor_range("/narrow1", "/wide1", "s0", "s0-s0:c0",
+				  "/w1");
+		_exit(0);
+	}
+	if (in_child()) {
+		test_vendor_range("/wide2", "/narrow2", "s0-s0:c0", "s0",
+				  "/w2");
+		_exit(0);
+	}
+	write_conf("");
+
 	sh = begin();
 	semanage_set_rebuild(sh, 1);
 	assert(semanage_commit(sh) >= 0);
 	end(sh);
 
 	test_commit();
+	test_default_range();
 	test_homedir_contexts();
 	test_failed_commit();
 
-- 
2.56.1

