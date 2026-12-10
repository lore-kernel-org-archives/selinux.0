Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920801;
	b=wA6JDYEPydRUaSKaMSJVNuyO1hGyovkgakCbcXxXFiw8fHhtSIRrsYRxP+ErWJj6WHBQ
	 saa8Cj/fbOFsvR2Ij4rnNJZv8onEBEb598rZUBx9k3MdHZHviZaoPl4OsrrWp9qHFgHt9
	 7ARYVk4m1qxc9GmH+aHwb5Ur6VuZoOvoT+8rMYJIexk42YWgBg9wpVtKY0Gv8PgGh4f6/
	 blrg3CRt91yIC0bUyoMAMUZU6l9VI0cdMRYEp0UmGukhwGrFjMt7mi6HDddTWyxJxCHW4
	 DpJwsgD5RueCnwqbAYZDOAe6VRYqmGBnOm8t8uQ4DQvzwUJw01aqu7u43Dl/BFFLz+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NMRbLDKhfJ4KTdtBP4KVcyfMFCkw7ZpQMRh6oQnHjfQ=;
	b=41iGBK3ynKo8jsuCpEdrPf/QMIbfJEd3DzqZ9MwA3nGHRMGvpSZqauk7rEeSWj/h26/a
	 5BFTeP3lWlRTnslfpNVLHB7EN7UjrtzP1O3fbA5bKKFuo2GTtSp5w77+cvqr9dA4Nsf0L
	 tZC7Ei5PgaC/m030jsK5hEbDggZI9aTbIWb4goU7YANTCJEERENoV4xW3/bzCJOZ3W81Y
	 c/1XGn6yeWiRkXWCDfAQ+mwjiS0YsRpOg5dX3xR1zaTWMsTgivd0Qq0s5Tnmo/8k0KcDC
	 OmwSqNEJVkBgdxDGCcgKj3T5oeJI1vBGRMell5Ipj1lAAfZw6myZS5ZckgriwCNrQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WY8LZmYK;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3254C606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3254C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WY8LZmYK
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9213f004a14so223936d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920799; x=1797525599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NMRbLDKhfJ4KTdtBP4KVcyfMFCkw7ZpQMRh6oQnHjfQ=;
        b=WY8LZmYKp0DfW7c0XWuIRZNEQbjMLc1/bv/x0UUVcHawN846nPQwkoJ5DcdJAHVdSe
         JKB2vLbDx2v+doM3aQT0U96HMNUD4ESo8hWFRCv5Y7VwF65X0w+b1GwzcSxOkRtQCLuB
         +jhWfoYNycY7Mu2fR/orrJJ34rz0fhzppsxEjlCtcQmgW4Asd/AabRauigTijZyJxGDQ
         qLQTeaJHlPkcqq8B5NRzhCH4hmA4AHkXVrs3ndNfbqzP5H7yRK5vOa1WSK6BmVmM0DVb
         2gBL0zW+gHIMfi5DG1v7gxmrcKPrtPHUjn+TSm6xJWtSPnUVA5idDzC2bDmpurAEm4Pg
         F8rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920799; x=1797525599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NMRbLDKhfJ4KTdtBP4KVcyfMFCkw7ZpQMRh6oQnHjfQ=;
        b=XHbhDK37I/T6qPCBVUP4uk5bF2LZehysgPZXj4KdugGxtmhBWUec7CTa3ypBkc4188
         6rQ7G6CkZW9LggOq6xkkteavwVIQbnICbAx74Wx8qbpV0EUz4ShwVHuwZ+s82KxenBhG
         ng0Kx0jYOFHIxTXavjFysWIIM9E6/hRIyhX4OIarMlXNmUiUY3MkIPv7fmv2SRm1kYNT
         v1j324UrbFeJ9tJ+8uONY1VDyO3X/yR3XWq2teBzx7jmAzuyE3rzsWYakt0l8H10zso1
         fRBznu4FUNYo6pb7sxMR0IDYK42j+o25EaKHR7VwtCsvakEzl+VKL3uQFDToQOl8CYeM
         UNFw==
X-Gm-Message-State: AB4q+uEZgTMWMUkd580d7qP6ejeeYZIuxpnLfE3fIIpQ1Ttyvdas8STz
	Fs+GjIWrmBfERlLq0qfSqqe54W60d7+SPFT9EPMSM6SZ5U66Qzj1PfMGDbvPZO2a
X-Gm-Gg: AZFdTZfEq/2da1oaNKm37AmbrR3bkMEJsjf8gInm8+OBe/jRWf9JMJsYthvI5xVcSQD
	u02IHjSskdJtrAd2t3oNIJ04bG38YuS0zrecS3FRJXxawSWnuW1zHCjNJY02n4ZxRPEXAFXNEF9
	H1zVc9lIFMD0BvwWniX55Bl1c3oSBlxTfjwdqscn/V9oPJsAu0KM80aTFel+wASaVAGNpVw5rlE
	JVuEUC2pE+ZDXYUDaUYeBvLn1lpDda91vIdeCLAY5EsSoQt42/t5EyYTh3TCKaTz5cWC0HyNrH2
	bWNquu9gx//94Mt3k/NTMfl1ecsQ8sASk44YKFUKVc5IUvtD9YBIfhJ9SiFpDINZxzCCuob8xGt
	0YCtr6F4LFWDPikhU5B1CL1ZhcR9+saqY5qxD0dtOMSJ78Ec11NH0L7LwSVqHJdzYy298nmO1IA
	ef5i2do5eoHyvBXD0pW6PRZ5WQ1xWDxG5ztQ8uiKJdjD0hAfg7b/Ybl0OVM2FtxEloeakOtAH+O
	SFl3psJcaNMNnVooq6+8Mjq0I8m+DfdRLGtvAOVdayHRpoSEGXcj7OGZp9ZulUV56c+3p8tGlPV
	BtQzOo9Hzlb0eZOyGVTcsZLAWR5Jw7WwHMVeB5uurR8ACARQyafW2e+3rkq+MvZgTjNXXoRMc1e
	KDeIqcfVhr0lY6WiZmektiiEeT+ABg3Umr2hv70Qvn6pjGQCFHhUExCJ5m2pmP8oiipKnxZbF9o
	3Gjm5z4RxGlFwj6pcDYha73vNdOWZG1p2AYXlN/wIsX3EC
X-Received: by 2002:a05:6214:f23:b0:921:27c2:3f89 with SMTP id 6a1803df08f44-923c36f30a2mr99862456d6.17.1796920792727;
        Thu, 10 Dec 2026 08:39:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 32/35] libsepol: test binary tunable assertions in both expansion modes
Date: Thu, 10 Dec 2026 11:39:16 -0500
Message-ID: <20261210163920.26034-32-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Serialize a base with an ordinary or ioctl assertion in either branch.
Check rejection only when the conflicting branch is selected, reuse the
same base, and inspect the expanded assertion in the rule-only API.

Reference: ANT-2026-NANC8E68
---
 .../test-expander/tunable-assert.conf         | 29 ++++++
 libsepol/tests/test-expander-tunables.c       | 94 +++++++++++++++++++
 libsepol/tests/test-expander-tunables.h       |  1 +
 libsepol/tests/test-expander.c                |  5 +
 4 files changed, 129 insertions(+)
 create mode 100644 libsepol/tests/policies/test-expander/tunable-assert.conf

diff --git a/libsepol/tests/policies/test-expander/tunable-assert.conf b/libsepol/tests/policies/test-expander/tunable-assert.conf
new file mode 100644
index 000000000000..07e347c4d96d
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/tunable-assert.conf
@@ -0,0 +1,29 @@
+class file
+sid kernel
+class file { read ioctl }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+mlsconstrain file read ( h1 dom h2 );
+')
+
+tunable test_tunable true;
+type subject_t;
+type object_t;
+allow subject_t object_t:file { read ioctl };
+allowxperm subject_t object_t:file ioctl 0x1201;
+if (test_tunable) {
+	allow subject_t object_t:file read;
+	allowxperm subject_t object_t:file ioctl 0x1201;
+} else {
+	allow subject_t object_t:file read;
+	allowxperm subject_t object_t:file ioctl 0x1201;
+}
+
+role sys_role;
+role sys_role types { subject_t object_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:subject_t, s0)
diff --git a/libsepol/tests/test-expander-tunables.c b/libsepol/tests/test-expander-tunables.c
index 4684dda27784..4e3b256facf5 100644
--- a/libsepol/tests/test-expander-tunables.c
+++ b/libsepol/tests/test-expander-tunables.c
@@ -165,3 +165,97 @@ void test_expander_tunables_base_intact(void)
 	policydb_destroy(&expanded);
 	policydb_destroy(&preserved);
 }
+
+/* The module format admits assertions in branches that the source grammar
+ * restricts to access and type rules. Read the serialized form before link. */
+static void check_tunable_assertion(int xperm, int true_branch, int value)
+{
+	policydb_t src, base, out;
+	cond_node_t *cond;
+	avrule_t *r;
+	cond_bool_datum_t *tun;
+	void *image;
+	size_t len;
+	const int selected = true_branch == value;
+	const uint32_t allow = xperm ? AVRULE_XPERMS_ALLOWED : AVRULE_ALLOWED;
+	const uint32_t assertion = xperm ? AVRULE_XPERMS_NEVERALLOW :
+					   AVRULE_NEVERALLOW;
+
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&src, POLICY_BASE, mls,
+					       "test-expander",
+					       "tunable-assert.conf"),
+			      0);
+	tun = hashtab_search(src.p_bools.table, "test_tunable");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tun);
+	tun->state = value;
+	cond = src.global->branch_list->cond_list;
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cond);
+	r = true_branch ? cond->avtrue_list : cond->avfalse_list;
+	while (r && r->specified != allow)
+		r = r->next;
+	CU_ASSERT_PTR_NOT_NULL_FATAL(r);
+	r->specified = assertion;
+	CU_ASSERT_EQUAL_FATAL(policydb_to_image(NULL, &src, &image, &len), 0);
+	policydb_destroy(&src);
+	CU_ASSERT_EQUAL_FATAL(policydb_init(&base), 0);
+	CU_ASSERT_EQUAL_FATAL(policydb_from_image(NULL, image, len, &base), 0);
+	free(image);
+	CU_ASSERT_EQUAL_FATAL(link_modules(NULL, &base, NULL, 0, 0), 0);
+	CU_ASSERT_EQUAL_FATAL(policydb_init(&out), 0);
+	CU_ASSERT_EQUAL(expand_module(NULL, &base, &out, 0, 1) < 0, selected);
+	policydb_destroy(&out);
+
+	/* Reuse the same base; construct the identity type map for the
+	 * rule-only API from names rather than assuming numbering survives. */
+	CU_ASSERT_EQUAL_FATAL(policydb_init(&out), 0);
+	CU_ASSERT_EQUAL_FATAL(expand_module(NULL, &base, &out, 0, 0), 0);
+	r = out.global->branch_list->avrules;
+	CU_ASSERT_EQUAL(!!r, selected);
+	if (r)
+		CU_ASSERT_EQUAL(r->specified, assertion);
+	uint32_t *map = calloc(base.p_types.nprim, sizeof(*map));
+	CU_ASSERT_PTR_NOT_NULL_FATAL(map);
+	for (uint32_t i = 0; i < base.p_types.nprim; i++) {
+		type_datum_t *type = hashtab_search(out.p_types.table,
+						    base.p_type_val_to_name[i]);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+		map[i] = type->s.value;
+	}
+	avtab_destroy(&out.te_avtab);
+	avtab_destroy(&out.te_cond_avtab);
+	CU_ASSERT_EQUAL_FATAL(expand_module_avrules(NULL, &base, &out, map,
+						    NULL, NULL, NULL, 0, 1),
+			      0);
+	CU_ASSERT_EQUAL(!!out.unsupported_format, selected);
+	avtab_key_t key = {
+		.source_type = ((type_datum_t *)hashtab_search(
+					out.p_types.table, "subject_t"))
+				       ->s.value,
+		.target_type = ((type_datum_t *)hashtab_search(
+					out.p_types.table, "object_t"))
+				       ->s.value,
+		.target_class = ((class_datum_t *)hashtab_search(
+					 out.p_classes.table, "file"))
+					->s.value,
+		.specified = xperm ? AVTAB_XPERMS_NEVERALLOW : AVTAB_NEVERALLOW,
+	};
+	avtab_datum_t *datum = avtab_search(&out.te_avtab, &key);
+	CU_ASSERT_EQUAL(!!datum, selected);
+	if (datum && xperm) {
+		CU_ASSERT_PTR_NOT_NULL_FATAL(datum->xperms);
+		CU_ASSERT_EQUAL(datum->xperms->driver, 0x12);
+		CU_ASSERT_EQUAL(datum->xperms->perms[0], 2);
+	}
+	free(map);
+	policydb_destroy(&out);
+	policydb_destroy(&base);
+}
+
+void test_expander_tunable_assertions(void)
+{
+	for (int xperm = 0; xperm <= 1; xperm++)
+		for (int true_branch = 0; true_branch <= 1; true_branch++)
+			for (int value = 0; value <= 1; value++)
+				check_tunable_assertion(xperm, true_branch,
+							value);
+}
diff --git a/libsepol/tests/test-expander-tunables.h b/libsepol/tests/test-expander-tunables.h
index 8f4e861a171c..b333c029edd5 100644
--- a/libsepol/tests/test-expander-tunables.h
+++ b/libsepol/tests/test-expander-tunables.h
@@ -18,5 +18,6 @@
 #define __TEST_EXPANDER_TUNABLES_H__
 
 void test_expander_tunables_base_intact(void);
+void test_expander_tunable_assertions(void);
 
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index eb2a381fe10a..e82e18baa14a 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -367,5 +367,10 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (!CU_add_test(suite, "expander_tunable_assertions",
+			 test_expander_tunable_assertions)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

