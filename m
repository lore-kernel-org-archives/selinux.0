Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435113;
	b=tOybamBXksdk/Eop7jYUP7/y7ad0coCKciDhipnU44mxWNQvdA/jdazwSKyV4k90xxIe
	 tDRoDWg64TMK2X5llvXVoxb2gUdWb8RRRUdvGnsD4ttNtf1khurRTnZ/UJ7t/RmZJ27Ul
	 jY4iJWtxXbjdOHQULG+sLNPvy1SdSLEdttfNHAlUUM2mIYxXpACjNkLIhWn31W0G07+r9
	 YSRIxrnXxyOoAcGj/nbI5tG6Wm3FYYyLrGm1grYyfWzc68XiFgMm8/Cwhpj9e43XTlVOW
	 RtTWT7MpGApmdJ0X0pk3+yobd/iFXJREPGQKgP4YgJlzYduH2sIMVvH06xa1xsi+Ryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPC4L8qRXkXN3ARV0PSkftmEKDsxKCTTDIY+9FyGgdY=;
	b=CcHlKKtW/mDLXo+fYCgaNhBRFNJt8kvkeWe2W0fKMaIyJW9+HAgPykkD3P/fLXRBE2mR
	 /dB7AEuesowggoZre62zWvYlKvYa2bOvYbrdfx+h3CuJy1x/8k6iq3G7R0CM30OPBwdYg
	 pAlxPCy+nsXGHIhC3GPBtiwbR3t/hYoblecpjmeb3WGLiIjpH1/7rd34r9zWTwBgUprq7
	 wGxl7zRj1n2U/czkOQKZH4IhMQEIv3xzd36yuATBw5JKTkjA9Hs6VJEDNSQA2nO+DoAB2
	 toOSZABnLVq9Mu1TlbXBy6EuD3/TcPFbmLZTcVODWnK44TvOShhRILS/IfdzpZSBSew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zV6FvcJr;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD14A606A329
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD14A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zV6FvcJr
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92110499585so16870876d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435112; x=1798039912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPC4L8qRXkXN3ARV0PSkftmEKDsxKCTTDIY+9FyGgdY=;
        b=zV6FvcJr2276GMB18as+K1ae+g+uoR4BnzTFmbcVKTiyS1iIOyFsm1ll6ZKNb5aqnu
         LLu0lH9Lg0fOjg1bt8Gy1NW5dC2MDJEe+Rf5Ds829L5zs3CkdCPj56HxJMbNE0wHUyRq
         vZE6zV6TZptdRGKSx7WkSeSBby/VFiyjZicn3Mvrz1FeRjuhpgKxfQNxZAuQp4B0rGFG
         Qk6jfsfvLPosTwx7uUY/kJpumU9hnFQZ4qhOi6y8MhIWEJ2zCdkZqz2+5n8QUttz1BAu
         c09ZBmKTU+JJhklf1BcZimfE9t3gnZ7qgclZO0WybEOYb3SY/HsRzetRgxVIhPvBTAck
         Aruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435112; x=1798039912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPC4L8qRXkXN3ARV0PSkftmEKDsxKCTTDIY+9FyGgdY=;
        b=WAPMo/dYikll1oxJsigzRQnuOzrauFQQztcMStyGss6eWUOjFDbUUVTKr4z6BKFg9U
         Sw753VQfxoirjy1lh3LnEDDW+sErda5Bi2J0QmkKnQ2D0hAH4ahc7uciYPNFRyUBAssK
         IcHXaHZdqaOiFh32UDaaOYTo5X8nOnz23CkmreE+9oXTWHTiHYYE8Qf3Bt5W1SlvV485
         PD3abvpxRsKZkGcYIxp1wNEfNyTR0XGyPQIg39wqZpoBOas1aJOIStjs6ZAeY02c1Em8
         ty40oEzW6pC7tHtXu/YpOfwfVup9PJA0yzXXFG2bAMAxECJAnY+DBj6JDdU4zb5Iqv7C
         DD5g==
X-Gm-Message-State: AB4q+uGySbm7Sm+9dD8gU+mSdVZKdx5ZVOX6csBdxysAxl48Kd8YCthr
	irhrdXxpuGeFtzlJCPbsQ5ddvZXCsnXuvWxwr5JVvfInABz4J8eVAcgqnBpq25c1
X-Gm-Gg: AZFdTZdhpj+ih3RtV5ncss2Mqx7gJ5E65YWa0C3gqSJdLta5b0hyER9oyD5HntaIdny
	W3sYZHWZtFP+Zug4gCjH+6fVyiOequYBegX+1DAgvRdSVvb21Katzx2onSmse51xvzrLFGYaYt3
	pEeWVWDPu6VnxWmIfR7zeRQMKSiOX8rC8KB2axfsz9lkjo86OZuXhEvjRmnMRiJ+x2ZdoQoS1Xf
	TUOGvcQmgSwYQgsI6d3JMYIdguDuvUqXJGohtqPfheQDG/947C4qlarmYbK4RvI0kensY9WnSkY
	LbngvesuIoft62yRgUDLWBI3fRCy6rAdh2Cb5T9eCWNpen/nbllBllxhbN6Y+j8YuO8tGBGOD0b
	oHeDW+S0p7Ti8935q7s5n+tKLVINsO3edgg+KfEE1UQDWKNPYTV1eXa3RuXD3CPHvOeYp83E3BD
	mCWdi70m4fAFBX2PDYrGYIwR5sEXn5ETDOKGCBg29fCOxmURpDciEhLXkXH6omywvsyhdJg8Y2K
	DyCvgM7LYhpd5cztFxEozgURBt2/9frA+veOgRwEruM5AOE/MI5spXAwwygKoirZ/rHwW0HwwCX
	08S7F3ri2uoUc1UJPLZ5EDAlwccdk5hyIqF2BGwk0JBYK28vEnGfGVxTO8PClg2wGeLowhLSu5L
	9V/n+ceGAfk+UGeq7+dvWjbVb3YR1UC031FjAisAoieJ06wRfDBfDIThKqiSSr8UJe57yvIr3hk
	mg88fxhFhe7IkafmexHANXVqkz9GAGQcZWzJuNl+XE4icPkWP0SxwomQrS4+6m1iraJSmG
X-Received: by 2002:a05:6214:5987:b0:924:32ad:d43f with SMTP id 6a1803df08f44-92435620849mr47720306d6.7.1797435111900;
        Wed, 16 Dec 2026 07:31:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm20859286d6.5.2026.12.16.07.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH v2 3/4] libsemanage: find pending users when adding a login mapping
Date: Wed, 16 Dec 2026 10:31:20 -0500
Message-ID: <20261216153121.905664-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216153121.905664-1-stephen.smalley.work@gmail.com>
References: <20261216153121.905664-1-stephen.smalley.work@gmail.com>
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

If the user does not exist, say so instead of only "could not query record
value". Adding a mapping without a range before its user, in the same
transaction, still fails this way, as there is no range to give it yet.

Fixes: 56d9d20a647a ("Pull auditing into libsemanage.")
Reported-by: Dennis Lamm <dennis.lamm@pm.me>
Link: https://lore.kernel.org/selinux/VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/seusers_local.c               | 62 ++++++++++++++++---
 .../tests/regression/test_pending_user.c      | 35 +++++++++++
 2 files changed, 88 insertions(+), 9 deletions(-)

diff --git a/libsemanage/src/seusers_local.c b/libsemanage/src/seusers_local.c
index 865fe4616b73..38d51cb60d78 100644
--- a/libsemanage/src/seusers_local.c
+++ b/libsemanage/src/seusers_local.c
@@ -10,6 +10,7 @@ typedef struct semanage_seuser record_t;
 #include <sepol/context.h>
 #include <libaudit.h>
 #include <errno.h>
+#include <stdbool.h>
 #include "user_internal.h"
 #include "seuser_internal.h"
 #include "handle.h"
@@ -18,7 +19,35 @@ typedef struct semanage_seuser record_t;
 #include "string.h"
 #include <stdlib.h>
 
-static char *semanage_user_roles(semanage_handle_t *handle, const char *sename)
+/* Look up the user of a new login mapping. The local record comes first: it
+ * overrides the policy, and only there is a user found that was added or
+ * modified earlier in the same transaction.
+ * Returns 1 if the user was found, 0 if it does not exist, < 0 on error. */
+static int query_new_user(semanage_handle_t *handle,
+			  const semanage_user_key_t *key,
+			  semanage_user_t **user)
+{
+	int exists, rc;
+
+	if (semanage_user_exists_local(handle, key, &exists) < 0)
+		return -1;
+	if (exists) {
+		rc = semanage_user_query_local(handle, key, user);
+		return rc < 0 ? -1 : 1;
+	}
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
@@ -27,8 +56,13 @@ static char *semanage_user_roles(semanage_handle_t *handle, const char *sename)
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
@@ -77,13 +111,13 @@ static int semanage_seuser_audit(semanage_handle_t *handle,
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
@@ -154,14 +188,24 @@ int semanage_seuser_modify_local(semanage_handle_t *handle,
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
diff --git a/libsemanage/tests/regression/test_pending_user.c b/libsemanage/tests/regression/test_pending_user.c
index b2ea1f85cf22..38d5c543bd9c 100644
--- a/libsemanage/tests/regression/test_pending_user.c
+++ b/libsemanage/tests/regression/test_pending_user.c
@@ -196,6 +196,40 @@ static void test_commit(void)
 	check_login("fourth", NULL, NULL);
 }
 
+/* Without a range, the mapping gets that of the user. */
+static void test_default_range(void)
+{
+	semanage_handle_t *sh;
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
+}
+
 /* Does a path with this last component have a home directory context? */
 static bool has_homedir_context(const char *last)
 {
@@ -277,6 +311,7 @@ int main(void)
 	end(sh);
 
 	test_commit();
+	test_default_range();
 	test_homedir_contexts();
 
 	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
-- 
2.56.1

