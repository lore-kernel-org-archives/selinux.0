Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433752;
	b=V/KWiZ1tYzEbk46vGLDF+6eSPFAqZ6x6YHVjznx3RPDj5c1btPbs5pT9GLrxDBiIuVQ5
	 KHfCd0GkDEBf4GZJIeXpBZPdiKXQ/tkDYZbRWbZ7/ZCgoaaYV2d7Z3EtFmXO52LjZYdiy
	 Jfj10rTHNq9dP5mp44PaI9W0viF7x5vH4cjc7Z88ccxUwikXukn3Nii3hi65r6Gy1xvVh
	 pAnjvRe0tPHT7wBLANtU//7SstDvo11JnozJgZclFUjKZlxSZR/Ze+KihJVfmckT2ZcJ6
	 MNZaevSTJtTXqoBaK6nQY5//O1antSqX1eBtFXgUF65Q+fp193sQ6lRVdUeZl1VZMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FPC4L8qRXkXN3ARV0PSkftmEKDsxKCTTDIY+9FyGgdY=;
	b=pVpPBTV8qSosvOep2NQ6iH4oZNkt09/OXItr0TqbWykJNSfInOUZjh1U2fvns0ar3J83
	 Ufmz2NcSpiBYsKlhsUy4PJ7M1aoCcICutpxWyhsVcBJkCM10Ey6t/v83rnvHkHbmMr7Ms
	 rDL4cdcr7XsOlUuBwE/yj2CGCdpiRvQkzZsK54jufXcCBGv/Ek2i94HNZqqB5I9h4dojY
	 jcHDHoPjrgJCcn/LkbfrFCDX1gLWMXxt+1Br+05nwyEBhK40bqDmEhYgoDHPUm+JnK8mV
	 pI61SQqD5mAIWy3SimM1RA6vKtESObCH4BWtAKnFan+Csx31duiLrk8KaqwWQBt4+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgcYC0mL;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE27606A32D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgcYC0mL
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55ece5e9717so1399421cf.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433751; x=1798038551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPC4L8qRXkXN3ARV0PSkftmEKDsxKCTTDIY+9FyGgdY=;
        b=QgcYC0mLKeva2tNvrhAW9lFRHMHFBzFpQ4cNXkJ/gruygmdOMo+PsEO2jetjZerQZp
         rk5Dvm6N7+NQ6FqlD8wk9e20c1AyYLeKb+4S6eSVuK+M8ouyBPAVeggcpEaGG+LVLv8a
         /WHQC9x7u4Y9rUtdZ/M2d/4BDeoJxFrSLxMpFuBf35Qb9uOnzqMNQk4q92wYS+rkkYsH
         0VgxrGaenOntYQX6c+O2PqXWOsZwL3IU07ydKW+V1yaONy2zC+l0f8emHcTNY+O/27A8
         2waewyjcM4GE9sq1+VexiOHYXLp3YW96T08jeMosKXkuWY24MODheT74FX2X0yzeusc2
         xjzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433751; x=1798038551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPC4L8qRXkXN3ARV0PSkftmEKDsxKCTTDIY+9FyGgdY=;
        b=v+lxn+U1dzxU4hJjkmbJ93byEgkeo1EtJxFBk0PpWTKvxMc2wb4niJh7luqxcuYgTW
         8UYITPh2aV5chgfxme9t87q04GvNfbIzoF6K1SYJNx2Sw7IbhCLtK8Ss0fetDrwywCEL
         +9swouBxorOPP/wMBMWUETwOeDvOMJWMzPXVNdoCF67+AQc+kit2yTtGeAbx+2e1ETP6
         9fnuDBqVP8ABQ+b1Q2pK/JejGR5AjIEQsLZHLHAXjsnma/7ZV19FlpIIpqrA9o8+ZViQ
         Y3uXmpZkBULGddhoDONMVPwWce/y6R3n1yibdQQP+WwmmQ0WEdO3eT4kuVg5JfyloGyd
         KpnQ==
X-Gm-Message-State: AB4q+uGJUoevvAcGLy5o6hILUfZBovuD91A0BUeC8m5nEv8h/5GSWJ6J
	Xbgy/C+DiQr61F+A2XUqTaJ4YeYtYVwFearm2RsOf7d4CZSgkyV0y9VF+YgS7ABI
X-Gm-Gg: AZFdTZfak+mllkyrTPg2VlK5ZJX93fU+B7O0QijW1kZwxHkqaWjt2Qbo80Bf3WgD59l
	VSXLlDvevpSd8N/1/nhoNgtsoLge56vxkNIPggf4NrMlaSpD62QmBZHevN/QxBf+2xfFdRhdoM+
	KYd3WYXuSwTz4Y8zFOkAofYj6PBqCdPJ/gJ/bfddIsZU8sqqxAtnrNDawND9PnKRghn/OYtDJdr
	3zPPuihVLlgnPoU9t0T4Gl61vbVze92kb6+DQo5sY9QV5frMj5g1Fxy+hOoKYNUG7usOJFxPwt1
	jHwyp1YTpJ2ySYr1tcQZKOUzey68mN6035JnpP2eaTpIHvKRYy4VEDUhk0WXuw+O9kI/l+/cyqp
	/O4VSH3rgaK3S/SgreHVVfhNQEYzE0G0rT1RCDQRlK9KvRB2SNEDhw8EHDu4h7dFu+rgV+tYR8m
	f34FLsux7Af1C5dv3LZECv6OuGB+rY4+r8610Eg8fh3epGV53pYC1i7coY9gvsf5siLnYFAW6Ax
	XNU9aUpms0s7MQP2JcETE57kYbuzphxtrDM5RZ4gs4HXx+WoRWDuY8tnAVL0DR0B5suxm0ypJR3
	eNilbb0tepf7D1Hz4W7pBq2TPd1fJ3vr+yF198FRGdY6PbuqIoI115kcNqGMu49wAeDy4zoaBy8
	2xabH7Ne459qC5ZgMyWFKBGMxzzxDaPBeG4nlyviv9STfeeCBh0nJEcIegiM8dGzycf53psWA6h
	16wnjSzLt5fg0ugoAzBXXFiVqm5SQkAJtYiV00gQxYC7xVMaoKL5U+Q9cz8Kn9J2Ej7V7h
X-Received: by 2002:ac8:5d8d:0:b0:533:2366:7ceb with SMTP id d75a77b69052e-56048d494f4mr4965821cf.15.1797433751053;
        Wed, 16 Dec 2026 07:09:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b0e35sm21439011cf.17.2026.12.16.07.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:09:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Dennis Lamm <dennis.lamm@pm.me>
Subject: [PATCH 2/3] libsemanage: find pending users when adding a login mapping
Date: Wed, 16 Dec 2026 10:08:51 -0500
Message-ID: <20261216150852.895593-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216150852.895593-1-stephen.smalley.work@gmail.com>
References: <20261216150852.895593-1-stephen.smalley.work@gmail.com>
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

