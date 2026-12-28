Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492137;
	b=5AsD5bczObKopjdQS9HKJK76h9rLX6TdhIuMYMp/qeMAKF0oKhkvngRqB7bYwBpMJPoB
	 xcIfQKuhd7fHTVmgk4Feg/HNrFplGjmhoWLvcwNnS9gVWV7GlFlcxd9Uc2hihfHcAoxeB
	 QK0lgOgRCQet3dgbo9zfBYvH9pCphjWnxP9ceT3S8str39W8HkTcXF+d0GIqIRvyGwLGI
	 4O0lobaPZykPSM4UVbXzJmMEMYojqws8hXE4cBmI52FV8O5BjafM80cqciR09GVmH7e+M
	 qrQeA970qAdK6U8Lb6NzZaQJM6ehSMxvOdOakbVm1O3DtCrW81gepX6sxALHWZkrgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e7ie5heJB4LZqPqsHjCZgf2rpn6xYJS0FA8/wcx9kuo=;
	b=zW9LcDyNLGDUNE4IIaBIRhNDwRtbxYT6qV8wTypRhpdtFASNNXm0UWQ5JpQkv/JeaVbc
	 0GOrsfpAkIiRCNBGcIPmNyo0HVBk4/j4hE7XdBg8+XlDC4rbE75zur2o7VBX6wciVHMPc
	 Pbcqz22w8tcT7hzKH7/fvgis01NYZOFWRUMDVUG93LVGgsU1xeQ8VSiwXjf406senBNJt
	 S79r8KTgb5zIXm8Y6jXfD0x7+WWKHxvIGgn32yKdttEdsEmt/yBEEm1JYY0h6vqfJ9Wnh
	 VXW4CVxdOoFaaq2doLWUuLmaQTSCI1YbnvUQKEzWw8jaQvNw2DZU27EociwBSlFIcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZaQk9Ge;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC4D606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC4D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZaQk9Ge
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9543c361cb3so691858385a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492136; x=1799096936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7ie5heJB4LZqPqsHjCZgf2rpn6xYJS0FA8/wcx9kuo=;
        b=sZaQk9Gen6n+aQRX7/F5zguh8lykfMvhAD9SplNO5yKM+LyYOTrm9kDMInxxwAfmHE
         BITwo7mek2JNADKSKFYDgWJ04N0JzzBoNBnuShh2NMpZc72XSasHESgu6bTSyoQ0DoON
         HU9rzu/wilWGnOpTIZ7wQ1S8ZdhFnfLeTtAU9YKvklOUV2T957hO+B7F9zFbI5YducKh
         6aptM+5RF+QtyU6bjUGKBbDgkivxr7U1r3eVe5QLq1/bF4k0m0UjrgtbXkq/HHpRDp9L
         EnxU63YPwfEvfRl9aYPgrwJqzN4JKNhO7rk9bEUfL2dpPDTRBhG2wdFzrszoJ62JNnCa
         wX5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492137; x=1799096937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e7ie5heJB4LZqPqsHjCZgf2rpn6xYJS0FA8/wcx9kuo=;
        b=RMB56UW6Luabel5IXHH2lBBNTuDzcYo521dpRg4fieBDb6WGuPQ5J6LZImzWR68k+9
         j7eGPCcPgR5l0YsYBkc3BoyA6wln9/orZArPQ3G3kGWFI1wPts68Vim/xNMhYkejBwZE
         vlXQ2+XKcDqmvxhyS5DmHP4E/F3ZULpCjA5udtumR6xb1l9N9wgQot3K1d2D+eiNfuUA
         M/OS8KsAeytfq0Dt3MUel7GGCv5xCL5XT76NjZ4dteNKel62GS3aLjq2S8dS0jukeOdY
         XUs06iFM+oPCYNBEjBfe11uQvCSX88VbbZh0O9QYEzs3kP80xi2nsWbW3roKUolthbc7
         qBkQ==
X-Gm-Message-State: AB4q+uFhp6EsOxykLwh/ADT47YqRNS+gnFMh5KYhi4oez25spQP8+red
	pYsZlFTmjc2iDHz4KOrnyQgYxK1cowPKOmD34BTO59i+bQiivUGmmPMDx2UcHeJE
X-Gm-Gg: AZFdTZdQn5/Mmdj6ISRkHrxkOdDrLDX6SLSEU1j8zDGc83ZNYf2bMdrI652ujrm0riL
	Yuy+cQk0yINzMeccXo/+BmqmmUmDVt/kNrcuGtMv5xR4t5hnWbtMxdKQRUHLdEc+jM6DE+TAhTP
	096sGUFRQA2HFNds8OGXpXhW+B4GDRVw3CyKzc9Pp8qGc+zBQ41xx6KpMaHb0Z3SOm6IeEsS//K
	ncsqgV02o90MClGFBXKjIXN/p/4CmekgYIO7aMgW296rFfszKsCUDho+6Nt3qKSJJ7H5F9fJJKg
	M3tSOTFSJb2I0VZSB3LcO1BlBcACryhJcJ2lenH/ZcPutakGikOh9yw1S3EYEwFg9VcYIE/4e3v
	StaKms24eYzD9LtaD0ESpTgZpLpTwxN49TM7uX6FdcdVp7QY08WIMQ9w33fz2Foh7c1fs18Ddsu
	5fOPNCBASR5wyjjwhtTQfcx7OhHBwR6RKmA+YHeO/WOKfg4JjfltIpFrP+cWGO5mmKfHszsbQzF
	L27NUnFiNjzfz/G2r0YbL+9cyOmYVHWa9ljk98nQrbPrI54FqpnRMVMWSmhS7LE4FWbT2GPLvO0
	2TRF0zrIm65eWKo+lYgJdOK5N9m1LAZ/l3xCCzCMDLvaHPFSwjs4lr2o9dHC3xF0lGoa1N52IEb
	OTnr5z6irbI976QkzfE7NalBVFJc6VMWjw1xCT2fFzQkeqphol1jKlVP7BmDOrRRgyAoCbhZAyt
	8oH0mrGG7aNFFeUlcLOkL3xh/heZyGrN6XiJHTTkXpVuCAxzG3+p34TptN8jhgB8OYui/L
X-Received: by 2002:a05:620a:454c:b0:94a:8f2c:9ee9 with SMTP id af79cd13be357-9562c5d1dcdmr3795777385a.38.1798492136557;
        Mon, 28 Dec 2026 13:08:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 179/423] libsepol: refuse type bounds that loop or are too deep
Date: Mon, 28 Dec 2026 16:02:10 -0500
Message-ID: <20261228210648.3758819-179-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

checkpolicy compiles a type that is bounded by itself,

    typebounds app_t app_t;

and libsepol reads a binary policy in which the bounds of types form
a loop.  When an access vector is computed for such a type, e.g. by
audit2why or by sepol_compute_av(), the bounds are followed without
an end and the program runs out of stack.

The validation of a type only looks at the type that bounds it.
Follow the bounds from each type, check every step, and fail after
POLICYDB_BOUNDS_MAXDEPTH steps, as the kernel does when it loads a
policy.  The limit is 4 there, so a type can have three types above
it; a policy with more is refused now when it is written by
checkpolicy and when it is read.

Fixes: 7e09f584e1f7 ("libsepol,libselinux,audit2allow: teach audit2why about type bounds failures")
Reference: ANT-2026-DO4XF8NU
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |  1 +
 libsepol/src/policydb_validate.c              | 23 +++++-
 libsepol/src/private.h                        |  6 ++
 libsepol/tests/.gitignore                     |  1 +
 libsepol/tests/Makefile                       | 10 ++-
 .../tests/regression/test_typebounds_depth.c  | 74 +++++++++++++++++++
 6 files changed, 111 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/regression/test_typebounds_depth.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index 8a39019ea6d1..269dc90677e2 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -6,6 +6,7 @@ utils/sepol_compute_relabel
 utils/sepol_validate_transition
 libsepol.map
 tests/regression/test_conditional_count
+tests/regression/test_typebounds_depth
 tests/regression/test_cil_context_cats
 tests/regression/test_cil_empty_allowx
 tests/regression/test_netifcon_order
diff --git a/libsepol/src/policydb_validate.c b/libsepol/src/policydb_validate.c
index 27a6917c19e8..a84c400b1cd0 100644
--- a/libsepol/src/policydb_validate.c
+++ b/libsepol/src/policydb_validate.c
@@ -684,6 +684,9 @@ bad:
 static int validate_type_datum(sepol_handle_t *handle, const type_datum_t *type,
 			       const policydb_t *p, validate_t flavors[])
 {
+	const type_datum_t *upper;
+	int depth = 0;
+
 	if (validate_value(type->s.value, &flavors[SYM_TYPES]))
 		goto bad;
 
@@ -717,9 +720,23 @@ static int validate_type_datum(sepol_handle_t *handle, const type_datum_t *type,
 		   (type->flavor == TYPE_ALIAS)) {
 		if (!ebitmap_is_empty(&type->types))
 			goto bad;
-		if (type->bounds &&
-		    validate_simpletype(type->bounds, p, flavors))
-			goto bad;
+		/*
+		 * The bounds are followed recursively when computing access
+		 * vectors, so like the kernel reject a chain of bounds that
+		 * is too deep or loops.
+		 */
+		upper = type;
+		while (upper->bounds) {
+			if (validate_simpletype(upper->bounds, p, flavors))
+				goto bad;
+			if (++depth == POLICYDB_BOUNDS_MAXDEPTH) {
+				ERR(handle,
+				    "Type %s: too deep or looped bounds",
+				    p->p_type_val_to_name[type->s.value - 1]);
+				goto bad;
+			}
+			upper = p->type_val_to_struct[upper->bounds - 1];
+		}
 		if ((type->flavor == TYPE_TYPE) && type->primary) {
 			if (type->primary > 1)
 				goto bad;
diff --git a/libsepol/src/private.h b/libsepol/src/private.h
index 111be23a999d..80b0fa716a2f 100644
--- a/libsepol/src/private.h
+++ b/libsepol/src/private.h
@@ -45,6 +45,12 @@
 
 #define MAX_ALIAS_REPEATS 32
 
+/*
+ * The maximum depth of a chain of type bounds, as enforced by the kernel
+ * when it loads a policy.
+ */
+#define POLICYDB_BOUNDS_MAXDEPTH 4
+
 /*
  * Whether the binary policy stores filename transitions in the compressed
  * format introduced with POLICYDB_VERSION_COMP_FTRANS. Xen policy versions
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index a9d1bcf5f6bf..7c47bcc77170 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -1,5 +1,6 @@
 libsepol-tests
 /regression/test_conditional_count
+/regression/test_typebounds_depth
 /regression/test_conditional_order
 /regression/test_cil_context_cats
 /regression/test_cil_empty_allowx
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index 6962f41e3741..2faccbdaa763 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -59,6 +59,7 @@ $(EXE): $(objs) $(parserobjs) $(LIBSEPOL)
 clean: 
 	rm -f $(objs) $(EXE) regression/test_conditional_count
 	rm -f regression/test_conditional_order
+	rm -f regression/test_typebounds_depth
 	rm -f regression/test_neverallowxperm_cond
 	rm -f regression/test_cil_deny_tail
 	rm -f regression/test_cil_context_cats
@@ -84,6 +85,13 @@ regression/test_conditional_count: regression/test_conditional_count.c $(LIBSEPO
 test-conditional-count: regression/test_conditional_count
 	./regression/test_conditional_count
 
+regression/test_typebounds_depth: regression/test_typebounds_depth.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test: test-typebounds-depth
+test-typebounds-depth: regression/test_typebounds_depth
+	./regression/test_typebounds_depth
+
 regression/test_neverallowxperm_cond: regression/test_neverallowxperm_cond.c $(LIBSEPOL)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
 
@@ -122,4 +130,4 @@ regression/test_netifcon_order: regression/test_netifcon_order.c $(LIBSEPOL)
 test-netifcon-order: regression/test_netifcon_order
 	./regression/test_netifcon_order
 
-.PHONY: all policies clean test test-conditional-count test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
+.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
diff --git a/libsepol/tests/regression/test_typebounds_depth.c b/libsepol/tests/regression/test_typebounds_depth.c
new file mode 100644
index 000000000000..c80ebf892f84
--- /dev/null
+++ b/libsepol/tests/regression/test_typebounds_depth.c
@@ -0,0 +1,74 @@
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/policydb.h>
+
+#include "../../src/policydb_validate.h"
+
+int main(void)
+{
+	/* t0 bounds t1, t1 bounds t2 and t2 bounds t3; t4 is not bounded. */
+	const char *text =
+		"(handleunknown deny) (mls false) "
+		"(sid kernel) (sidorder (kernel)) "
+		"(sensitivity s0) (sensitivityorder (s0)) "
+		"(user system_u) (role test_r) (type t0) "
+		"(userrole system_u test_r) (roletype test_r t0) "
+		"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+		"(sidcontext kernel (system_u test_r t0 ((s0) (s0)))) "
+		"(class file (read write)) (classorder (file)) "
+		"(allow t0 self (file (read))) "
+		"(type t1) (type t2) (type t3) (type t4) "
+		"(typebounds t0 t1) (typebounds t1 t2) (typebounds t2 t3) ";
+	cil_db_t *db;
+	sepol_policydb_t *compiled, *loaded;
+	type_datum_t *t0, *t1, *t3, *t4;
+	void *image;
+	size_t image_len;
+
+	cil_db_init(&db);
+	assert(cil_add_file(db, "typebounds-depth.cil", text, strlen(text)) ==
+	       0);
+	assert(cil_compile(db) == 0);
+	assert(cil_build_policydb(db, &compiled) == 0);
+
+	/* Three bounds above t3 are as deep as the kernel accepts. */
+	assert(sepol_policydb_to_image(NULL, compiled, &image, &image_len) ==
+	       0);
+	assert(sepol_policydb_create(&loaded) == 0);
+	assert(sepol_policydb_from_image(NULL, image, image_len, loaded) == 0);
+	free(image);
+	assert(policydb_validate(NULL, &loaded->p) == 0);
+
+	t0 = hashtab_search(loaded->p.p_types.table, "t0");
+	t1 = hashtab_search(loaded->p.p_types.table, "t1");
+	t3 = hashtab_search(loaded->p.p_types.table, "t3");
+	t4 = hashtab_search(loaded->p.p_types.table, "t4");
+	assert(t0 && t1 && t3 && t4);
+	assert(!t0->bounds && t1->bounds == t0->s.value && !t4->bounds);
+
+	/* A fourth bound is too deep. */
+	t4->bounds = t3->s.value;
+	assert(policydb_validate(NULL, &loaded->p) == -1);
+
+	/* A type bounded by itself. */
+	t4->bounds = t4->s.value;
+	assert(policydb_validate(NULL, &loaded->p) == -1);
+	t4->bounds = 0;
+
+	/* Two types bounding each other. */
+	t0->bounds = t1->s.value;
+	assert(policydb_validate(NULL, &loaded->p) == -1);
+	t0->bounds = 0;
+
+	assert(policydb_validate(NULL, &loaded->p) == 0);
+
+	sepol_policydb_free(loaded);
+	sepol_policydb_free(compiled);
+	cil_db_destroy(&db);
+	puts("typebounds depth: 1 chain and 3 invalid controls passed");
+	return 0;
+}
-- 
2.56.1

