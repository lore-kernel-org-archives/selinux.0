Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461719;
	b=Z8qgUSPgBjp0IaExq7gxhTGa7AZa7fJg79Wn1nschK+Q7j2FnsLGuCmWSGLTymzv+L78
	 4240mWfNwLYtwc8vI1X7kNSD9VPA++VLLdzk1auK96YIfnvyl8xJnuh1fO45XTquFnkYL
	 Z7S1IUjPdHZ5fXTDxUOuJs/15mrSK0vhmzrs4jsWQAnuZPa4AxxLwf6FoaPkYBXsUQF91
	 IyGb+n+bVqC2Flh38f80F1lG+D7HobAwXwfOVC3500aXmEBshQONdbQJyq0JaqTsizhMD
	 lNGI07dGQ0PIRaYt3pUmmhtORcq+s7M3qLTljndOrLwRv2LMbiiP6gX4Phb96WGBVlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461719;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=azL5Lywseq84UcwB+QabfN2RjihXO7KPe/mfxtdiiUc=;
	b=EAoZRocM4hTrUWW5QwRYmKYB6Xvq2JHL0Fb1+1Rnbbld7UFroD4nuBkibE60dD5aVdFI
	 jahyN1kEBvmfaExUf8pFVaMIgooFTotsvypHj8Ye9oeEtLJ+vGfhqq1QCuCirL8Qzghui
	 /fscQ8Kys+6yLGCRSPH9YKq1fqQ4aCAziabfsY6ArWh5YssNgLECEdlVWrA5L2WU4mpOY
	 nSifQWM51MyAW+6MyefetCrdTtF0piDC5oqAFQbKbt8ABII9xT0Dv8EK8nVJcw/yvBbj7
	 Kie2ITOg94tbD43P6xZUXafQgtX7p/vEp6kgF4HV20xy6TC+b0yvDJPkgI7AxSoQtKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TUY6YtLu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBD0606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBD0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TUY6YtLu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461718;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=azL5Lywseq84UcwB+QabfN2RjihXO7KPe/mfxtdiiUc=;
	b=TUY6YtLuODuPy7xf9gKbGOJzQUxUiObUcJ7WGADeEib4sVFNozrcABBFHf+08fK3VIBgvo
	EkeJVtipIKIjrZvrXmSrteTJ+teSSM36AyTgS2pBiU+qMr0z1BPU11qm7DoqyMjxQ3oyjA
	tRbQdNfTZarx/VMDWQBgrv130nCuuU0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-613-JODat3WkPaCUgfO934lo2Q-1; Wed,
 16 Dec 2026 22:55:15 +0000
X-MC-Unique: JODat3WkPaCUgfO934lo2Q-1
X-Mimecast-MFC-AGG-ID: JODat3WkPaCUgfO934lo2Q_1797461715
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 10C63180034A
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:15 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 654C11800447
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:14 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace 5/5] libsepol: check for a class value that no class uses
Date: Wed, 16 Dec 2026 23:55:07 +0100
Message-ID: <20261216225507.837605-6-jjanasek@redhat.com>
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

policydb_validate() accepts a class value that no class uses, and a
policy read with such a gap has no class datum for the value.
sepol_compute_av() and its variants,
sepol_validate_transition_reason_buffer() and sepol_string_to_av_perm()
checked the class value against the number of classes and then used
the class's datum, so they crashed for such a value.
sepol_kernel_policydb_to_conf() wrote "class (null)" for it.

Reject the value in the three functions, as an out-of-range one, and
leave it out of the policy.conf.

Add a test: with a class made unused the way a policy with a gap reads
back, the three functions fail and the policy.conf has no "(null)".

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/kernel_to_conf.c                 |  3 +
 libsepol/src/services.c                       | 12 ++++
 libsepol/tests/policies/test-names/names.conf |  8 ++-
 libsepol/tests/test-names.c                   | 67 +++++++++++++++++++
 4 files changed, 87 insertions(+), 3 deletions(-)

diff --git a/libsepol/src/kernel_to_conf.c b/libsepol/src/kernel_to_conf.c
index 9a0d0636..06642be5 100644
--- a/libsepol/src/kernel_to_conf.c
+++ b/libsepol/src/kernel_to_conf.c
@@ -560,6 +560,9 @@ static int write_class_decl_rules_to_conf(FILE *out, struct policydb *pdb)
 
 	for (i = 0; i < pdb->p_classes.nprim; i++) {
 		name = pdb->p_class_val_to_name[i];
+		/* A class value that no class uses. */
+		if (!name)
+			continue;
 		sepol_printf(out, "class %s\n", name);
 	}
 
diff --git a/libsepol/src/services.c b/libsepol/src/services.c
index fdd84078..4057751d 100644
--- a/libsepol/src/services.c
+++ b/libsepol/src/services.c
@@ -957,6 +957,10 @@ static int context_struct_compute_av(context_struct_t *scontext,
 		return -EINVAL;
 	}
 	tclass_datum = policydb->class_val_to_struct[tclass - 1];
+	if (!tclass_datum) {
+		ERR(NULL, "unrecognized class %d", tclass);
+		return -EINVAL;
+	}
 
 	/* 
 	 * Initialize the access vectors to the default values.
@@ -1077,6 +1081,10 @@ int sepol_validate_transition_reason_buffer(sepol_security_id_t oldsid,
 		return -EINVAL;
 	}
 	tclass_datum = policydb->class_val_to_struct[tclass - 1];
+	if (!tclass_datum) {
+		ERR(NULL, "unrecognized class %d", tclass);
+		return -EINVAL;
+	}
 
 	ocontext = sepol_sidtab_search(sidtab, oldsid);
 	if (!ocontext) {
@@ -1234,6 +1242,10 @@ int sepol_string_to_av_perm(sepol_security_class_t tclass,
 		return -EINVAL;
 	}
 	tclass_datum = policydb->class_val_to_struct[tclass - 1];
+	if (!tclass_datum) {
+		ERR(NULL, "unrecognized class %d", tclass);
+		return -EINVAL;
+	}
 
 	/* Check for unique perms then the common ones (if any) */
 	perm_datum = (perm_datum_t *)hashtab_search(
diff --git a/libsepol/tests/policies/test-names/names.conf b/libsepol/tests/policies/test-names/names.conf
index fe47de59..4de20dc1 100644
--- a/libsepol/tests/policies/test-names/names.conf
+++ b/libsepol/tests/policies/test-names/names.conf
@@ -1,13 +1,15 @@
 #
-# A small policy with port, interface and node labels, two users and two
-# booleans, to check what the existing record functions do when a name or a
-# value is missing.
+# A small policy with port, interface and node labels, two users, two
+# booleans and an unused class, to check what existing functions do when a
+# name or a value is missing.
 #
 class CLASS1
+class CLASS2
 
 sid kernel
 
 class CLASS1 { PERM1 }
+class CLASS2 { PERM1 }
 
 ifdef(`enable_mls',`
 sensitivity s0;
diff --git a/libsepol/tests/test-names.c b/libsepol/tests/test-names.c
index 88ea7f01..955f2b11 100644
--- a/libsepol/tests/test-names.c
+++ b/libsepol/tests/test-names.c
@@ -15,11 +15,14 @@
 #include <sepol/debug.h>
 #include <sepol/handle.h>
 #include <sepol/interfaces.h>
+#include <sepol/kernel_to_conf.h>
 #include <sepol/nodes.h>
 #include <sepol/policydb.h>
 #include <sepol/policydb/expand.h>
 #include <sepol/policydb/link.h>
 #include <sepol/policydb/policydb.h>
+#include <sepol/policydb/services.h>
+#include <sepol/policydb/sidtab.h>
 #include <sepol/policydb/util.h>
 #include <sepol/ports.h>
 #include <sepol/users.h>
@@ -271,6 +274,67 @@ static void test_names_av_to_string(void)
 	free(s);
 }
 
+/*
+ * A class value that no class uses, as a policy file with a gap in its class
+ * values reads back: the access and transition checks reject the value and
+ * the policy.conf writer leaves it out.
+ */
+static void test_names_unused_class(void)
+{
+	policydb_t *p = &kern->p;
+	class_datum_t *c = hashtab_search(p->p_classes.table, "CLASS2");
+	const char *ctx = mls ? "USER1:ROLE1:TYPE1:s0" : "USER1:ROLE1:TYPE1";
+	sepol_security_id_t sid;
+	sepol_security_class_t cls;
+	struct sepol_av_decision avd;
+	sepol_access_vector_t av;
+	char *name, *reason = NULL, *conf = NULL;
+	size_t conf_len = 0;
+	sidtab_t sidtab;
+	FILE *f;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	cls = c->s.value;
+
+	CU_ASSERT_EQUAL_FATAL(sepol_sidtab_init(&sidtab), 0);
+	sepol_set_sidtab(&sidtab);
+	sepol_set_policydb(p);
+	CU_ASSERT_EQUAL_FATAL(sepol_context_to_sid(ctx, strlen(ctx) + 1, &sid),
+			      0);
+	/* While the class is there, the lookups work. */
+	CU_ASSERT_EQUAL(sepol_string_to_av_perm(cls, "PERM1", &av), 0);
+	CU_ASSERT_EQUAL(sepol_compute_av(sid, sid, cls, 1, &avd), 0);
+
+	name = p->p_class_val_to_name[cls - 1];
+	CU_ASSERT_EQUAL_FATAL(
+		hashtab_remove(p->p_classes.table, name, NULL, NULL), 0);
+	p->p_class_val_to_name[cls - 1] = NULL;
+	p->class_val_to_struct[cls - 1] = NULL;
+
+	CU_ASSERT_NOT_EQUAL(sepol_string_to_av_perm(cls, "PERM1", &av), 0);
+	CU_ASSERT_NOT_EQUAL(sepol_compute_av(sid, sid, cls, 1, &avd), 0);
+	CU_ASSERT_NOT_EQUAL(sepol_validate_transition_reason_buffer(
+				    sid, sid, sid, cls, &reason, 0),
+			    0);
+	free(reason);
+
+	f = open_memstream(&conf, &conf_len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(f);
+	CU_ASSERT_EQUAL(sepol_kernel_policydb_to_conf(f, p), 0);
+	fclose(f);
+	CU_ASSERT_PTR_NOT_NULL(conf);
+	if (conf) {
+		CU_ASSERT_PTR_NULL(strstr(conf, "(null)"));
+		CU_ASSERT_PTR_NOT_NULL(strstr(conf, "class CLASS1\n"));
+	}
+	free(conf);
+
+	p->p_class_val_to_name[cls - 1] = name;
+	p->class_val_to_struct[cls - 1] = c;
+	CU_ASSERT_EQUAL_FATAL(hashtab_insert(p->p_classes.table, name, c), 0);
+	sepol_sidtab_destroy(&sidtab);
+}
+
 int names_add_tests(CU_pSuite suite)
 {
 	if (CU_add_test(suite, "names_context", test_names_context) == NULL)
@@ -283,5 +347,8 @@ int names_add_tests(CU_pSuite suite)
 	if (CU_add_test(suite, "names_av_to_string", test_names_av_to_string) ==
 	    NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "names_unused_class", test_names_unused_class) ==
+	    NULL)
+		return CU_get_error();
 	return 0;
 }
-- 
2.56.1

