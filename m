Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522231;
	b=n2lt7imGTlUTR4Cx4LDBSx9HBH3/t+Hu9MSw61DhrG3QY1IkM1dXjpYKGgx+DE9jPDRy
	 3G2NSbh3xbbwIyjJjwRRPUcU9h4jAHs/R5boGGEcl1pLdbh34oMmiaaIAwribfE+hZ5he
	 Q7OK5no1ufEcqa9GaTDq5r442wFmySddigWdUQOHh+8rUYogDwJqrS4nbIpzzu/6v3lTJ
	 lacywGFhTKtrzUk8z3Weum6ua3dIDbsJCcxbLMzKagNHEtOw/x2/H4YQ9UozkCyumVUuE
	 Z49jN1Nj+tRE+iy1ChY48hP76nFyAxyVFkZfvrsxAXVtGFcQQzYUBfSYzjrGUe5KFPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScREvRXSZhnl5C/bi1ZT8Zpa+O19DG5W0bhIknCY2HM=;
	b=aBVRscDhCPVaTf/DH5NUCSUCCRLPmBmyg/wQ13NVnJpdtIAYr3mraRqQOVwGpFimEjh9
	 YwfgLPlQavN6MiWpDoPV2EmdkjCCosztqT8Jp3FgD7Uxwy1Ha69xSH1m7Kdny74JX+t8R
	 uJwjA4BuAEXjr1/SC5RhGIiIpQevQiDsR3QtoVDfkMGtAd9mk+lbkj6dpi1nHKmy5D1rH
	 B3k7SgkXD4JYcDa3jH6RjrZNJsj2w3iI8ReFD5lDWHzP1WrDCsPPwg6ZhiJaKaIM26K4m
	 mrbW0LS+r3edqaoFqfWsP0wsfMgzmWWtbyWlaCBMwha63z19dJDeabn+P0yh2ENLZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkvORkvt;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B531F606A32C
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B531F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkvORkvt
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e6cf94434so9013031cf.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522230; x=1798127030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScREvRXSZhnl5C/bi1ZT8Zpa+O19DG5W0bhIknCY2HM=;
        b=lkvORkvt94dBr7BvyZ8HrjtDrLN9tiiqTJusKYrftFQjV8lvSPHD2rmPl3VsJbe94C
         te4zGCMGgK/iaMDDariEXZUSpUxWgelw2utVlYeeqbIToZpZUIGwoKISIuhBuqUZXwfO
         mE3OgYB8Fv2upQS2BJ9YC83o1nBYNpJCK9PPY+i4s2JES1qBlAcWWGd83t6MH6gpFo95
         +H1THKa7V9XLNRlDhoh/Sf7/cRuE/69JhKJfFSpG89OxVTYwOTNywXXKTTgRRl4N3JZn
         1AiXF7g83lC2FtCdN7O6RuAfYWwTg0ZAOGNPF2rhifVTkExZcyyEQrm0h9hYrgRMV9I0
         9hEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522230; x=1798127030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ScREvRXSZhnl5C/bi1ZT8Zpa+O19DG5W0bhIknCY2HM=;
        b=fbj8D3DrzRWNj+lAhG2+FkGXJr2iITYtEo5u/du8BCmTXoswxc/6E/emSKw2Ik0OGD
         3Yx1SaTyDIkh6mDM2JyV77UitgpLcpyoUuVbnH30dOB3dHo/+U8Ff3nVXRinREXYZxk+
         z/mEQi8BY0HtBFGGCqfwmyg9qOVNceR60EAIe8g/P3A6qifCjkFbOcKzLeIZMQIXeGan
         FqMAecWFg673aTaVMgvKTpBwNgvYfIN+OCucgxGA+LrcmrHCM2tJ4KTsS/dC4obe75+k
         eQA4EC4lv1Feb0bHBzUpLnU9wcuevxy2j/5edHhrSyR+WGFgTyuzhO66AL4Dvwx7uqcY
         W9Rw==
X-Gm-Message-State: AB4q+uG4l5ZyXHxjwixWKCYuXJOSaxL/tOcJU81Bji02enZ8d3iYV9By
	KDdf/Ol3waXo+nBHaYD8Z8plBK0pxZWU4kS2+1O0/INe3mLKmoRJT2SwpyOIpGMp
X-Gm-Gg: AZFdTZd6UTBEM/OJt6NLjvEInXoVrIEbPm8j7favaRYquT72POdImrcAly01fcMHvQC
	qxpFlTX5lYKqU53hl8nWsWDo6shIsNLa0RKimMs6ju1tV5DAPIQu7HDR+1PeIGXU8jiNJz4esZE
	dPBpTew7r32KuW2iAXE32k0hPNTzs2CWGJxwMu/6hCj/irs/A8tl2uAC25cccByt/0EyF2J2ihL
	Csm2J3UT1XCEUG7htQCcB7kZQHZ5O9WdCeM2YMXlNE59LDbfuyDAGMiJlBzO8pbvrVP2+6fxqZY
	L+Y4IFkeEOa+AgMR0HMga3oN2svnZC8oUoEKdjW4fNIkATDQ+8vleJvSKln4XgI744i7QxWhqsX
	1UMuWHHTIfeLGpo4XM9uXM8JVjk/RJdSrq43M+9CKBMv/1U2dkGRd5PhbkxQaKAXtrtFnjqOAi5
	iKiFE9pl4uLyjtXuR1Xt4CE4Y6xMtCjnUAq/PAuGiKrJuQDPSrzzuEE4tN/Gm+X5GT7RN73pcEe
	fCRmqB0lVODkecR5OhA/jWSTKuV5697sc+bWB+TFo70IdtXLiaw46Jmlyij2P165icWCe5hTgds
	jwKQbJSHsME8qW+cBz8d1Uwht3RZpNEBp7cTkrQy81ROfG0xCxSKiG/2OQG/ysBFSJgVofPjZWg
	Ufe386x8UYn4dFuW29XxjO6NdmxPOQfdCpKctHvOFoTB6qp/lTWVll8ILzAVRHYE3x91dXt3VzA
	yQMoNlnVeWQYQXmUh9r31RnQYdC66TIt/Z/UUnmCJaZSA10jXwbF5chLB/yqmIlsQGu8Yy
X-Received: by 2002:ac8:5f11:0:b0:537:a19d:41e5 with SMTP id d75a77b69052e-56050addb45mr29585411cf.50.1797522229696;
        Thu, 17 Dec 2026 07:43:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm47877451cf.1.2026.12.17.07.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:43:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v3 4/5] libsemanage: find pending users when adding a login mapping
Date: Thu, 17 Dec 2026 10:43:13 -0500
Message-ID: <20261217154314.1621921-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154314.1621921-1-stephen.smalley.work@gmail.com>
References: <20261217154314.1621921-1-stephen.smalley.work@gmail.com>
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
policy. Keep using the kernel policy then, as before this change, until the
next rebuild writes one.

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
 libsemanage/src/seusers_local.c               | 110 ++++++++++++++++--
 libsemanage/src/user_internal.h               |   2 +
 libsemanage/src/users_base_policydb.c         |   7 +-
 .../tests/regression/test_pending_user.c      |  94 +++++++++++++++
 6 files changed, 219 insertions(+), 16 deletions(-)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 5200c7942495..8575d09b6e8c 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -295,7 +295,15 @@ int semanage_direct_connect(semanage_handle_t *sh)
 
 	/* Object databases: local modifications + policy */
 	if (user_base_policydb_dbase_init(
-		    sh, semanage_user_base_dbase_policy(sh)) < 0)
+		    sh, semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
+		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
+		    semanage_user_base_dbase_policy(sh)) < 0)
+		goto err;
+
+	if (user_base_policydb_dbase_init(
+		    sh, semanage_path_read(SEMANAGE_ACTIVE, SEMANAGE_LINKED),
+		    semanage_path(SEMANAGE_TMP, SEMANAGE_LINKED),
+		    semanage_user_base_dbase_linked(sh)) < 0)
 		goto err;
 
 	if (user_extra_file_dbase_init(
@@ -429,6 +437,7 @@ static int semanage_direct_disconnect(semanage_handle_t *sh)
 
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
index 865fe4616b73..b02845e8fd0c 100644
--- a/libsemanage/src/seusers_local.c
+++ b/libsemanage/src/seusers_local.c
@@ -10,15 +10,92 @@ typedef struct semanage_seuser record_t;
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
+/* Is there a linked policy? A store that has not been rebuilt since
+ * libsemanage 2.7 has none. If this cannot be determined, assume that there
+ * is one, so that reading it reports the error. */
+static bool have_linked_policy(void)
+{
+	const char *path = semanage_path(SEMANAGE_TMP, SEMANAGE_LINKED);
+
+	if (access(path, F_OK) == 0 || errno != ENOENT)
+		return true;
+
+	path = semanage_path_read(SEMANAGE_ACTIVE, SEMANAGE_LINKED);
+	return access(path, F_OK) == 0 || errno != ENOENT;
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
+	if (local->dtable->is_modified(local->dbase) && have_linked_policy())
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
@@ -27,8 +104,13 @@ static char *semanage_user_roles(semanage_handle_t *handle, const char *sename)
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
@@ -77,13 +159,13 @@ static int semanage_seuser_audit(semanage_handle_t *handle,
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
@@ -154,14 +236,24 @@ int semanage_seuser_modify_local(semanage_handle_t *handle,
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
index 9e3cce92e27b..aa0f8fbfddf0 100644
--- a/libsemanage/src/user_internal.h
+++ b/libsemanage/src/user_internal.h
@@ -35,6 +35,8 @@ extern void user_extra_file_dbase_release(dbase_config_t *dconfig);
 
 /* USER BASE record, POLICYDB backend */
 extern int user_base_policydb_dbase_init(semanage_handle_t *handle,
+					 const char *path_ro,
+					 const char *path_rw,
 					 dbase_config_t *dconfig);
 
 extern void user_base_policydb_dbase_release(dbase_config_t *dconfig);
diff --git a/libsemanage/src/users_base_policydb.c b/libsemanage/src/users_base_policydb.c
index 1cb90d3c1fb7..0ea4a441c56e 100644
--- a/libsemanage/src/users_base_policydb.c
+++ b/libsemanage/src/users_base_policydb.c
@@ -32,7 +32,6 @@ typedef struct dbase_policydb dbase_t;
 #include "user_internal.h"
 #include "debug.h"
 #include "database_policydb.h"
-#include "semanage_store.h"
 
 /* USER BASE record: POLICYDB extension: method table */
 static const record_policydb_table_t SEMANAGE_USER_BASE_POLICYDB_RTABLE = {
@@ -46,13 +45,11 @@ static const record_policydb_table_t SEMANAGE_USER_BASE_POLICYDB_RTABLE = {
 };
 
 int user_base_policydb_dbase_init(semanage_handle_t *handle,
+				  const char *path_ro, const char *path_rw,
 				  dbase_config_t *dconfig)
 {
 	if (dbase_policydb_init(
-		    handle,
-		    semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_KERNEL),
-		    semanage_path(SEMANAGE_TMP, SEMANAGE_STORE_KERNEL),
-		    &SEMANAGE_USER_BASE_RTABLE,
+		    handle, path_ro, path_rw, &SEMANAGE_USER_BASE_RTABLE,
 		    &SEMANAGE_USER_BASE_POLICYDB_RTABLE, &dconfig->dbase) < 0)
 		return STATUS_ERR;
 
diff --git a/libsemanage/tests/regression/test_pending_user.c b/libsemanage/tests/regression/test_pending_user.c
index 8ac902f02214..819035263cda 100644
--- a/libsemanage/tests/regression/test_pending_user.c
+++ b/libsemanage/tests/regression/test_pending_user.c
@@ -36,6 +36,10 @@ static const char base[] =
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
@@ -114,6 +118,16 @@ static void set_user(semanage_handle_t *sh, const char *name, const char *range,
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
@@ -196,6 +210,85 @@ static void test_commit(void)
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
@@ -295,6 +388,7 @@ int main(void)
 	end(sh);
 
 	test_commit();
+	test_default_range();
 	test_homedir_contexts();
 	test_failed_commit();
 
-- 
2.56.1

