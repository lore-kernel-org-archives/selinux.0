Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461718;
	b=fnAU/F7zOyyueb/+0oMMSTBBuKTXYJdyKwFNAp6qDxBS8uYDxuxlh7xaL4b6r9SGESC2
	 AddnrNEi8L4N0dwHTBCb6SzkjuxjDuPDkpWldnHeixRM+Gg7ClZzwTfPb3lxfXBvffSRh
	 YdkseSrDaMjaH5bKK5o0x8Qh6KmYU2gQYSETVIEfvkWVLO8bluSQUVw3rZhQ69jwMAKGq
	 4UlzG9EX7fw/YS54nKWDrWuzkfUZvJ6vcejzO9HqlrRIV9ITbLXWjY1QlOxPLyf70SQiC
	 CtECdR0vMWuBNVQOKtfBNQQoiBMJGzWnVqoA/+WrTxTr2IqZ5HyuyLb1CvN1tC5tvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461718;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=KjhUGU+wYM68zXjInPWgVmKblu5vUyN9/zbyHxI1W2Q=;
	b=i3sfjTMew1HPZXqxFTxWrEeF9O1voGzj6oeq7ED6tuOLvVA1gWXfjU3gUUF+PZsNyss2
	 nFtReAF/iTtSRngRSdBI0ISV5f92bTnDm+v8092UX/lYyhZRJ+v5QFhXIjJKPej4ow/Ba
	 sU0fHFGdnwEscGMbqvUDl9a+v94vfUEXL5xWYUWrckHdSk1keAjvcGrzt2qGlshZ3sZYm
	 zS78wRcKGUyv/f+00eicEmze1qPT9WwV7K17iK1IsZSjuTfzpV2bZ3oznsb+HtsqTIaJt
	 0sJArjkY/UGOi+rl9IhgCOZ33CAMsS35VswVMcYYBvwT4/Jnnxa0r2WngK9FL8JZHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FY+kfwR2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF1D606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FY+kfwR2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KjhUGU+wYM68zXjInPWgVmKblu5vUyN9/zbyHxI1W2Q=;
	b=FY+kfwR2Jnt6J6qaqo3spAPuhIyA+8tHdivmPAs04Vm7z5luWPXkz+FPu4tXrOlRPQPUaD
	cQxmF9ud3RxkRkTKKkhriHEOwRX+3FHh+DeURuBG6fJVf7BpRcCS5x+oSy9OIH/cbY0fq2
	kbP5h5Q33pvH62YOBimIglJULrUJuB8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-639-ydDJi2wLMA-xitOnVGocyg-1; Wed,
 16 Dec 2026 22:55:14 +0000
X-MC-Unique: ydDJi2wLMA-xitOnVGocyg-1
X-Mimecast-MFC-AGG-ID: ydDJi2wLMA-xitOnVGocyg_1797461714
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 00C54180047A
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:14 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 53E6B1800447
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:13 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace 4/5] libsepol: check the class in sepol_av_to_string()
Date: Wed, 16 Dec 2026 23:55:06 +0100
Message-ID: <20261216225507.837605-5-jjanasek@redhat.com>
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

sepol_av_to_string() indexed class_val_to_struct[] with tclass - 1
before checking anything, so a class value of 0 or beyond the policy's
classes, or a policydb whose class index is not built, made it read out
of bounds. Return NULL for those, and for a class value that no class
uses.

Add a test: class values 0 and one past the last class give NULL, and a
valid class still gives its permission names.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/util.c         | 18 ++++++++++++++++--
 libsepol/tests/test-names.c | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/libsepol/src/util.c b/libsepol/src/util.c
index 52faeaa6..e4acf1d8 100644
--- a/libsepol/src/util.c
+++ b/libsepol/src/util.c
@@ -87,14 +87,28 @@ char *sepol_av_to_string(const policydb_t *policydbp,
 			 sepol_access_vector_t av)
 {
 	struct val_to_name v;
-	const class_datum_t *cladatum =
-		policydbp->class_val_to_struct[tclass - 1];
+	const class_datum_t *cladatum;
 	uint32_t i;
 	int rc;
 	char *buffer = NULL, *p;
 	int len;
 	size_t remaining, size = 64;
 
+	if (!policydbp || tclass < 1 || tclass > policydbp->p_classes.nprim)
+		return NULL;
+	/*
+	 * nprim is set as soon as the classes block has been read, but
+	 * class_val_to_struct is not built until policydb_index_classes()
+	 * runs much later in policydb_read() - and a read that fails in
+	 * between returns without clearing nprim. Passing the bounds check
+	 * above therefore does not imply the reverse-lookup array exists.
+	 */
+	if (policydb_sym_unindexed(policydbp, SYM_CLASSES))
+		return NULL;
+	cladatum = policydbp->class_val_to_struct[tclass - 1];
+	if (!cladatum)
+		return NULL;
+
 retry:
 	if (__builtin_mul_overflow(size, 2, &size))
 		goto err;
diff --git a/libsepol/tests/test-names.c b/libsepol/tests/test-names.c
index d3381037..88ea7f01 100644
--- a/libsepol/tests/test-names.c
+++ b/libsepol/tests/test-names.c
@@ -238,6 +238,39 @@ static void test_names_unused_values(void)
 	CU_ASSERT_EQUAL(count, 2);
 }
 
+/* sepol_av_to_string() rejects a class the policy does not have. */
+static void test_names_av_to_string(void)
+{
+	policydb_t *p = &kern->p;
+	char *s;
+
+	CU_ASSERT_PTR_NULL(sepol_av_to_string(p, 0, 1));
+	CU_ASSERT_PTR_NULL(sepol_av_to_string(p, p->p_classes.nprim + 1, 1));
+
+	/* A class value that no class uses. */
+	{
+		class_datum_t *saved = p->class_val_to_struct[0];
+
+		p->class_val_to_struct[0] = NULL;
+		CU_ASSERT_PTR_NULL(sepol_av_to_string(p, 1, 1));
+		p->class_val_to_struct[0] = saved;
+	}
+
+	/* A policydb whose class index is not built. */
+	{
+		class_datum_t **saved = p->class_val_to_struct;
+
+		p->class_val_to_struct = NULL;
+		CU_ASSERT_PTR_NULL(sepol_av_to_string(p, 1, 1));
+		p->class_val_to_struct = saved;
+	}
+	s = sepol_av_to_string(p, 1, 1);
+	CU_ASSERT_PTR_NOT_NULL(s);
+	if (s)
+		CU_ASSERT_STRING_EQUAL(s, " PERM1");
+	free(s);
+}
+
 int names_add_tests(CU_pSuite suite)
 {
 	if (CU_add_test(suite, "names_context", test_names_context) == NULL)
@@ -247,5 +280,8 @@ int names_add_tests(CU_pSuite suite)
 	if (CU_add_test(suite, "names_unused_values",
 			test_names_unused_values) == NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "names_av_to_string", test_names_av_to_string) ==
+	    NULL)
+		return CU_get_error();
 	return 0;
 }
-- 
2.56.1

