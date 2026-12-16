Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461718;
	b=MVro+ksf72VqsfP9yXzMTjYycH9C0zAqUwRpkEH61l/Srt8KTnvixupKjfiDWcziMhMe
	 +QGggooiXieiQL/T9V5QsOJYYxWuehuUJqYyhMkZZ7F4FeEN/Po9QlJuAqXvckKtkiXe5
	 Y4gtQiPnXzyZPB9wKbja4jnUxmFU2T/BRA9lND0tIiyHYsRmOlNFFmZe8XWKJAe7WlbG0
	 gkmxrPDuuuBhEOfR/MxFfPqYdDkdYvJtF3Y+/tAI2d5pEzp/SrFrgw3syrZSwMSLPKlCE
	 X1SZfkwKvxGohkHlUvSXsXegGLvdvURfVCXOikF2tpXLW4RWR/NozvDZrhQ9KuWMwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461718;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=OfTIlogXoGqOYihsI9alGtMwm24wfvKknLy6LWa/lyI=;
	b=y3Hx09S52h/MZ01qU8lHBwkRWPfshFQRjlXC2UBjWQZb6YWvjooisD43XFr6iKHbEg2c
	 b17jZl6mah8vTaowfPU3Fepd+qzAYYuWAn4R1ilPIS6+IB2EM311rfoixYB0cwhJCLR+u
	 CijnFF4+Fjh4BmzeF2MFikENPEQXsCxliJfgYUBvMT6TyubcRblwRHr3hi5n/G4hxm6ck
	 wCeoxEomwhRnoIuJhBh5BvBRXK/GgZJm7r8Eg3Sj+aVHTwU2rfNENjQN1FN1ZrmHaye7p
	 ZdpExO/HcdVS08PUE4u3mflSs8iZn5iANmegFnX6ZYDLs7cUPaZwuVtma0t+eL0dp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hEElUopU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34810606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34810606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hEElUopU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461716;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OfTIlogXoGqOYihsI9alGtMwm24wfvKknLy6LWa/lyI=;
	b=hEElUopUEzzsmuVl82y+KpzulFMdix6q+iTjgiEoanGNfI/8ZpmWl6e73n7fCqN8G++H+1
	4QSUaAjtJXGR7bakOSr7qQLJiG+KBF1jJjkOcnW50lyWTOciuO08xtHKUIOT688dKn7Hjv
	MOP+l3bufdgi1AOtsWLf/0f1zBRnvKc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-637-hM9RjJMFPWq4gslDDF1ZrQ-1; Wed,
 16 Dec 2026 22:55:12 +0000
X-MC-Unique: hM9RjJMFPWq4gslDDF1ZrQ-1
X-Mimecast-MFC-AGG-ID: hM9RjJMFPWq4gslDDF1ZrQ_1797461711
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CEDD2180047B
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:11 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 2ABF218001FD
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:10 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace 2/5] libsepol: fail instead of crashing on a missing user, role or boolean name
Date: Wed, 16 Dec 2026 23:55:04 +0100
Message-ID: <20261216225507.837605-3-jjanasek@redhat.com>
In-Reply-To: <20261216225507.837605-1-jjanasek@redhat.com>
References: <20261216225507.837605-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

user_to_record() and bool_to_record(), which sepol_user_iterate(),
sepol_user_query(), sepol_bool_iterate() and sepol_bool_query() use,
passed the user's or boolean's name, and the names of the user's roles,
to the record setters without checking them, so a missing name crashed.
bool_to_record() also used the boolean's datum unchecked, so a boolean
value that no boolean uses, which policydb_validate() accepts, crashed
sepol_bool_iterate() on a policy read from a file. They did not check
that the arrays are built or that the index is within the number of
symbols either.

Check all of this, fail, and leave *record NULL. user_to_record()
checks the role names where it uses them: a user without roles, which
sepol_user_modify() can add to a fresh policydb, has to stay
retrievable.

Add a test: clearing a user's name, the name of a role it has, or a
boolean's name makes sepol_user_iterate() or sepol_bool_iterate() fail
instead of crashing.

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/booleans.c     | 25 ++++++++++++++----
 libsepol/src/users.c        | 33 ++++++++++++++++++-----
 libsepol/tests/test-names.c | 52 +++++++++++++++++++++++++++++++++++++
 3 files changed, 99 insertions(+), 11 deletions(-)

diff --git a/libsepol/src/booleans.c b/libsepol/src/booleans.c
index 51a4ad6c..9b592c40 100644
--- a/libsepol/src/booleans.c
+++ b/libsepol/src/booleans.c
@@ -52,12 +52,25 @@ err:
 static int bool_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 			  int bool_idx, sepol_bool_t **record)
 {
-	const char *name = policydb->p_bool_val_to_name[bool_idx];
-	cond_bool_datum_t *booldatum = policydb->bool_val_to_struct[bool_idx];
-	int value = booldatum->state;
-
+	const char *name = NULL;
+	cond_bool_datum_t *booldatum;
+	int value;
 	sepol_bool_t *tmp_record = NULL;
 
+	if ((unsigned)bool_idx >= policydb->p_bools.nprim)
+		goto err;
+
+	if (policydb_sym_unindexed(policydb, SYM_BOOLS)) {
+		ERR(handle, "policy boolean indexes are not built");
+		goto err;
+	}
+
+	name = policydb->p_bool_val_to_name[bool_idx];
+	booldatum = policydb->bool_val_to_struct[bool_idx];
+	if (!name || !booldatum)
+		goto err;
+	value = booldatum->state;
+
 	if (sepol_bool_create(handle, &tmp_record) < 0)
 		goto err;
 
@@ -70,8 +83,10 @@ static int bool_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 	return STATUS_SUCCESS;
 
 err:
-	ERR(handle, "could not convert boolean %s to record", name);
+	ERR(handle, "could not convert boolean %s to record",
+	    name ? name : "(unknown)");
 	sepol_bool_free(tmp_record);
+	*record = NULL;
 	return STATUS_ERR;
 }
 
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index 6f91a0b5..8f460137 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -15,17 +15,33 @@
 #include "mls.h"
 
 static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
-			  int user_idx, sepol_user_t **record)
+			  uint32_t user_idx, sepol_user_t **record)
 {
-	const char *name = policydb->p_user_val_to_name[user_idx];
-	user_datum_t *usrdatum = policydb->user_val_to_struct[user_idx];
+	const char *name;
+	user_datum_t *usrdatum;
 	ebitmap_t *roles;
 	ebitmap_node_t *rnode;
 	unsigned bit;
 
 	sepol_user_t *tmp_record = NULL;
 
-	if (!usrdatum)
+	if (user_idx >= policydb->p_users.nprim)
+		goto err;
+
+	/*
+	 * The role names are checked where they are used below: a user
+	 * without roles, added by sepol_user_modify() to a fresh policydb,
+	 * must stay retrievable.
+	 */
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		ERR(handle, "policy symbol indexes are not built");
+		goto err;
+	}
+
+	name = policydb->p_user_val_to_name[user_idx];
+	usrdatum = policydb->user_val_to_struct[user_idx];
+
+	if (!name || !usrdatum)
 		goto err;
 
 	roles = &(usrdatum->roles.roles);
@@ -38,8 +54,13 @@ static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 
 	/* Extract roles */
 	ebitmap_for_each_positive_bit(roles, rnode, bit) {
+		if (bit >= policydb->p_roles.nprim ||
+		    !policydb->p_role_val_to_name) {
+			ERR(handle, "policy role name index is not built");
+			goto err;
+		}
 		char *role = policydb->p_role_val_to_name[bit];
-		if (sepol_user_add_role(handle, tmp_record, role) < 0)
+		if (!role || sepol_user_add_role(handle, tmp_record, role) < 0)
 			goto err;
 	}
 
@@ -103,7 +124,7 @@ static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 	return STATUS_SUCCESS;
 
 err:
-	/* FIXME: handle error */
+	*record = NULL;
 	sepol_user_free(tmp_record);
 	return STATUS_ERR;
 }
diff --git a/libsepol/tests/test-names.c b/libsepol/tests/test-names.c
index c3dc5026..057a3a90 100644
--- a/libsepol/tests/test-names.c
+++ b/libsepol/tests/test-names.c
@@ -80,6 +80,16 @@ static int node_cb(const sepol_node_t *node, void *arg)
 	return count_cb(node, arg);
 }
 
+static int user_cb(const sepol_user_t *user, void *arg)
+{
+	return count_cb(user, arg);
+}
+
+static int bool_cb(const sepol_bool_t *boolean, void *arg)
+{
+	return count_cb(boolean, arg);
+}
+
 /* The port and interface records fail if a name in their context is gone. */
 static void test_names_context(void)
 {
@@ -138,9 +148,51 @@ static void test_names_context(void)
 	CU_ASSERT_EQUAL(cnt, 1);
 }
 
+/* User and boolean records fail if their name, or a role's, is gone. */
+static void test_names_records(void)
+{
+	policydb_t *p = &kern->p;
+	user_datum_t *u = hashtab_search(p->p_users.table, "USER1");
+	role_datum_t *r = hashtab_search(p->p_roles.table, "ROLE1");
+	cond_bool_datum_t *b = hashtab_search(p->p_bools.table, "BOOL1");
+	char *saved;
+	unsigned int cnt;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(u);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(r);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(b);
+
+	saved = p->p_user_val_to_name[u->s.value - 1];
+	p->p_user_val_to_name[u->s.value - 1] = NULL;
+	cnt = 0;
+	CU_ASSERT(sepol_user_iterate(handle, kern, user_cb, &cnt) < 0);
+	p->p_user_val_to_name[u->s.value - 1] = saved;
+
+	saved = p->p_role_val_to_name[r->s.value - 1];
+	p->p_role_val_to_name[r->s.value - 1] = NULL;
+	cnt = 0;
+	CU_ASSERT(sepol_user_iterate(handle, kern, user_cb, &cnt) < 0);
+	p->p_role_val_to_name[r->s.value - 1] = saved;
+
+	saved = p->p_bool_val_to_name[b->s.value - 1];
+	p->p_bool_val_to_name[b->s.value - 1] = NULL;
+	cnt = 0;
+	CU_ASSERT(sepol_bool_iterate(handle, kern, bool_cb, &cnt) < 0);
+	p->p_bool_val_to_name[b->s.value - 1] = saved;
+
+	cnt = 0;
+	CU_ASSERT_EQUAL(sepol_user_iterate(handle, kern, user_cb, &cnt), 0);
+	CU_ASSERT_EQUAL(cnt, 2);
+	cnt = 0;
+	CU_ASSERT_EQUAL(sepol_bool_iterate(handle, kern, bool_cb, &cnt), 0);
+	CU_ASSERT_EQUAL(cnt, 2);
+}
+
 int names_add_tests(CU_pSuite suite)
 {
 	if (CU_add_test(suite, "names_context", test_names_context) == NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "names_records", test_names_records) == NULL)
+		return CU_get_error();
 	return 0;
 }
-- 
2.56.1

