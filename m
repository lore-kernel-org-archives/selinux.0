Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461718;
	b=TJFaUgRPS3oMZyfzvddRHHIZZts9LPgoxEH/nwanRIIBGxjsLb1UZaTxDV9aw7CcGorw
	 QEXUVaDTCCYhVP22UkDwaldK8OD+b0krhtIdlBftg1mmxCLsSFkfWz68a72wGNE5I6Dtu
	 OIB/UcNMtqRXsn7qPU2aBziZbl9sK4v4iqznJQz73KLleE743s6kXF4zKMSecTr60Zq+h
	 aN/cMkhWAnJgfWIf8yQ5gH6E+h74cVLSBxDzpSU0AO0LiZB27cYc0/Kzp5v8btIdxBmTd
	 Aooq586h0v1R1ATfY3lDCZTRrxPutx0nLV7ksNn3h7YiaDkWC5JX6Nxw++lRAoeRHOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461718;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ZGmBFVugI1JXI0lglhHqjq7HbYodZz6JivJp17UyeBU=;
	b=YNj5a1ghvDteyv9wC+MIL7B3rn2QUzrlVXjWAnzctGANEb7pYyPj/cilhzJwg8ZyaV18
	 v3a0ReCtc711eQoODWQIJckUv21Zf400XCvYsZHAmEUokMBdaHJ1mJGC0iHJpNXgSqWQn
	 SLPhPoUm/cVhZtq4n/ElYpS86hp4S0ktn0TfBU0WiwVwOenYoBIf/M9xG6xq37nRfMHi2
	 p8yKsv3MzPTJuVGuHCnmz5iYUd1vZldCVr9JV9Sj2kR4qCMksdx2L7CBO6U8nHUT/EMUi
	 RgKQgiOY1u5sCKa28zUs3rPPfpSimKN4CnEDaddD7XRe1GtKPoKnqqzBeHO4yxzyLAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="FBWBOiS/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B44606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B44606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FBWBOiS/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461716;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZGmBFVugI1JXI0lglhHqjq7HbYodZz6JivJp17UyeBU=;
	b=FBWBOiS/W8kqDap6tEaqKBW7WLdgPEgCRyc/BLHiE7+/WTOrexFEWc5bhZLInV6hgdKmpW
	2gCkAtABeeRVqXMdxUa5fyFyPFWPz3kFpLmIR+KJOHBBijH/fxdEGECnhwYX3jm5w6Hd7A
	1jUuyQzOnYjoba3NFlDhhIpvjd6Mz68=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-8-OhlW3_cDPtanKCFzi11njw-1; Wed,
 16 Dec 2026 22:55:13 +0000
X-MC-Unique: OhlW3_cDPtanKCFzi11njw-1
X-Mimecast-MFC-AGG-ID: OhlW3_cDPtanKCFzi11njw_1797461713
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E4C16195608E
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:12 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3F82118001FD
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:12 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace 3/5] libsepol: skip unused values when iterating users and booleans
Date: Wed, 16 Dec 2026 23:55:05 +0100
Message-ID: <20261216225507.837605-4-jjanasek@redhat.com>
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

policydb_validate() accepts a user or boolean value that no user or
boolean uses. sepol_user_iterate() and sepol_bool_iterate() walked every
value and failed on such a one, so a policy that loads could not be
iterated. Skip it. sepol_user_count() and sepol_bool_count() counted
every value, unused ones included; count the users and booleans in the
table instead, so that they agree with the iteration.

Add a test: with one user value and one boolean value made unused as in
a policy read with a gap, both functions iterate over the remaining
user and boolean, and the counts match.

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/booleans.c     | 12 ++++++++-
 libsepol/src/users.c        | 12 ++++++++-
 libsepol/tests/test-names.c | 53 +++++++++++++++++++++++++++++++++++++
 3 files changed, 75 insertions(+), 2 deletions(-)

diff --git a/libsepol/src/booleans.c b/libsepol/src/booleans.c
index 9b592c40..8e801e9f 100644
--- a/libsepol/src/booleans.c
+++ b/libsepol/src/booleans.c
@@ -116,7 +116,8 @@ int sepol_bool_count(sepol_handle_t *handle __attribute__((unused)),
 		     const sepol_policydb_t *p, unsigned int *response)
 {
 	const policydb_t *policydb = &p->p;
-	*response = policydb->p_bools.nprim;
+	/* The booleans in the table: nprim also counts values no boolean uses. */
+	*response = policydb->p_bools.table->nel;
 
 	return STATUS_SUCCESS;
 }
@@ -194,6 +195,15 @@ int sepol_bool_iterate(sepol_handle_t *handle, const sepol_policydb_t *p,
 	for (i = 0; i < nbools; i++) {
 		int status;
 
+		/*
+		 * A value that no boolean uses is skipped rather than failing
+		 * the whole iteration; policydb_validate() accepts such a
+		 * value.
+		 */
+		if (!policydb_sym_unindexed(policydb, SYM_BOOLS) &&
+		    !policydb->bool_val_to_struct[i])
+			continue;
+
 		if (bool_to_record(handle, policydb, i, &boolean) < 0)
 			goto err;
 
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index 8f460137..026a849a 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -590,7 +590,8 @@ int sepol_user_count(sepol_handle_t *handle __attribute__((unused)),
 		     const sepol_policydb_t *p, unsigned int *response)
 {
 	const policydb_t *policydb = &p->p;
-	*response = policydb->p_users.nprim;
+	/* The users in the table: nprim also counts values no user uses. */
+	*response = policydb->p_users.table->nel;
 
 	return STATUS_SUCCESS;
 }
@@ -635,6 +636,15 @@ int sepol_user_iterate(sepol_handle_t *handle, const sepol_policydb_t *p,
 	for (i = 0; i < nusers; i++) {
 		int status;
 
+		/*
+		 * A value that no user uses is skipped rather than failing
+		 * the whole iteration; policydb_validate() accepts such a
+		 * value.
+		 */
+		if (!policydb_sym_unindexed(policydb, SYM_USERS) &&
+		    !policydb->user_val_to_struct[i])
+			continue;
+
 		if (user_to_record(handle, policydb, i, &user) < 0)
 			goto err;
 
diff --git a/libsepol/tests/test-names.c b/libsepol/tests/test-names.c
index 057a3a90..d3381037 100644
--- a/libsepol/tests/test-names.c
+++ b/libsepol/tests/test-names.c
@@ -188,11 +188,64 @@ static void test_names_records(void)
 	CU_ASSERT_EQUAL(cnt, 2);
 }
 
+/* A value that no user or boolean uses is skipped. */
+static void test_names_unused_values(void)
+{
+	policydb_t *p = &kern->p;
+	user_datum_t *u = hashtab_search(p->p_users.table, "USER2");
+	cond_bool_datum_t *b = hashtab_search(p->p_bools.table, "BOOL2");
+	char *uname, *bname;
+	unsigned int cnt, count;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(u);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(b);
+
+	/*
+	 * Make the value unused as a policy file read back with a gap has it:
+	 * no table entry, no name and no datum for the value.
+	 */
+	uname = p->p_user_val_to_name[u->s.value - 1];
+	CU_ASSERT_EQUAL_FATAL(
+		hashtab_remove(p->p_users.table, uname, NULL, NULL), 0);
+	p->p_user_val_to_name[u->s.value - 1] = NULL;
+	p->user_val_to_struct[u->s.value - 1] = NULL;
+	cnt = 0;
+	CU_ASSERT_EQUAL(sepol_user_iterate(handle, kern, user_cb, &cnt), 0);
+	CU_ASSERT_EQUAL(cnt, 1);
+	CU_ASSERT_EQUAL(sepol_user_count(handle, kern, &count), 0);
+	CU_ASSERT_EQUAL(count, cnt);
+	p->p_user_val_to_name[u->s.value - 1] = uname;
+	p->user_val_to_struct[u->s.value - 1] = u;
+	CU_ASSERT_EQUAL_FATAL(hashtab_insert(p->p_users.table, uname, u), 0);
+
+	bname = p->p_bool_val_to_name[b->s.value - 1];
+	CU_ASSERT_EQUAL_FATAL(
+		hashtab_remove(p->p_bools.table, bname, NULL, NULL), 0);
+	p->p_bool_val_to_name[b->s.value - 1] = NULL;
+	p->bool_val_to_struct[b->s.value - 1] = NULL;
+	cnt = 0;
+	CU_ASSERT_EQUAL(sepol_bool_iterate(handle, kern, bool_cb, &cnt), 0);
+	CU_ASSERT_EQUAL(cnt, 1);
+	CU_ASSERT_EQUAL(sepol_bool_count(handle, kern, &count), 0);
+	CU_ASSERT_EQUAL(count, cnt);
+	p->p_bool_val_to_name[b->s.value - 1] = bname;
+	p->bool_val_to_struct[b->s.value - 1] = b;
+	CU_ASSERT_EQUAL_FATAL(hashtab_insert(p->p_bools.table, bname, b), 0);
+
+	CU_ASSERT_EQUAL(sepol_user_count(handle, kern, &count), 0);
+	CU_ASSERT_EQUAL(count, 2);
+	CU_ASSERT_EQUAL(sepol_bool_count(handle, kern, &count), 0);
+	CU_ASSERT_EQUAL(count, 2);
+}
+
 int names_add_tests(CU_pSuite suite)
 {
 	if (CU_add_test(suite, "names_context", test_names_context) == NULL)
 		return CU_get_error();
 	if (CU_add_test(suite, "names_records", test_names_records) == NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "names_unused_values",
+			test_names_unused_values) == NULL)
+		return CU_get_error();
 	return 0;
 }
-- 
2.56.1

