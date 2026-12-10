Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933668;
	b=QXvnIErSB8md12MhKxrT1KOZtzyWmv6CUz2geRHc5fiiHzNgSh0w7pSFhrw7uQp27nwi
	 YvPWIAtPlSjqhkhbZ1wXTY/FMVpgUJMLO6lcwQjlbdzuK9ZFILothD0fNKAHRB5xdUrrY
	 EGfqaqIPatZc2OUbIO2sSn3P6ELVfGJy3TViC//uTMNlK9anRDjxdXnjb6K3RQSrq3os9
	 tCe5DbtU/Oom/+7ARW8TjsSIbrsES6TZ1PFbLGz6ZnegGcgcdUytjzaiylOQISnMwqG/j
	 grrRzWWJe8Fg2Pgr+vHQElDeYeU+0ARiZHlgB29/TEkgR5t+EIS9KjR4RdEMC7PbYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NtyCQL1XHofSavd977Qo+YkX0aNczWpxvrb+birC7k0=;
	b=E3mqK1ZnXctPjJW7/IYtlFP5EFXTo7i5XNcerY3fltoxWjtf+7DUk/Wn49305qIvJQOh
	 GNqSMjOq1BJvXKOHKrB37le8B44UpEpdtwdZVnSAqlM4c7+UWHuL5xfYS6S13nY2nGMjY
	 wBMqSTwxVR2IvC/aepjrhzJ4A8Cu9sXZzYAbs7JZ8zQUPiy0EEnLuPStWbstGkWhMHcme
	 8DrlJuOm/Pi81Fy5oTu+X76+BfGW+R75gP2MRQbgqZWkJ09vEQN5MS9yxYmgcUFo2GfEZ
	 EkMzjW091VcQqpUXpaifmjJt5cLIK6oh16p7X55F0RyCDKV2qwWBqDoidBAjLkp/5uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhBMPfKm;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C9C606A336
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C9C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhBMPfKm
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d2f3d65dso1937076d6.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933666; x=1797538466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NtyCQL1XHofSavd977Qo+YkX0aNczWpxvrb+birC7k0=;
        b=AhBMPfKm7SP1MHSg+4x2T9zBkV5NqlV6s7Qy9SKroZZw6WjBF+LNZdhwWW7Kr+h80V
         Ku+gYjbwtQub0GjmHCZlG8pYN/XqmT3qH5dUamw83Bpm2iU8uhWt4gi6s4npHeDjcIW7
         UjO0GuXyJOjDwdxFvm8sbeVu3G6Ok7OkkaRdCV3WqyaxsWcb3MoeGOJqM+vBdadF8VD7
         l4A+JY+4dixzsUuvOiSOyCqI+4YRv6nurvm9roBPDT/j566fiVWj/IXgRhIlXbsKohGc
         boCvAslozt5fBTPZVDiGmVmixpMbIS9ilVUYDXogBgiHncJRUiFLCgnGpCmIZebDESN6
         cIAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933666; x=1797538466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NtyCQL1XHofSavd977Qo+YkX0aNczWpxvrb+birC7k0=;
        b=i5iHkvIBRMW3tkaG4aAVPP+Xt3BUXYdR7uYVjX5+BfgS/1ey6qdTmW/dqDiujRJCDz
         ShiTqTwHRX/nk7ekDz3ROjX6ILUBB8D/Mij8kXmn6D1sYrNsVBOhbdTQpi81ciekevTj
         lGg4RV6yZd2ymM/YAl3VXlKJa/aog8Ivw5Rv0sRJnRDdsj8WRMtsVsI6PJIomMcjrQBG
         fnQvcJReqxePTya0jkkD6ov2J3DZy0+KRIKlq7snoOR67gktbLh7weuHDJnI9X884xB+
         WVPFjTqWZfY03t3KApHc6Ar3YBznoNu/L7J8aIpubg/sKfL3LAPWiXATwaCCzbo2Tq1X
         tgEg==
X-Gm-Message-State: AB4q+uFv5itxjnVIMapTWeJ3GyQ7FmzGO90/3BQLruwgxECiHFEKT50o
	p/7POci95VYvNjr7Lpsu9tTJKcg+Vgk+TEetO0G3DqTtmyX3Fb7/V6k95GONC5gJ
X-Gm-Gg: AZFdTZcAh5g24EQswFouzUoQ9yvmUJ7g9sDuddTdrbT+3JLT16xJgxcpAxo5BHIl8lT
	aHn6y5E6dGyAu7SZ5HpMo0Jf2ff8+3TIYR3T4zpeXXA0wsujybW3mzStaCCHbpD2k+YeBl9S2ks
	3ycKNHgSxxNV78KKiNcFZgeVMqdPtW2fS+g42w7CkBy2FJJGt6AvSn7AMMofQBj4ev7R4HkKkqK
	jd7ENDRvYNBnYC82MLSxerlgYQvDzmIAiB1YEOEDDFQhX11N+z1HVsIpC47gT/jOR7at9bHUvY4
	qyuvA5jSYwJUNe5xPZ1Diuv/3WxtwpX3P5+3vw8ifbufiz73Oei0+tDUsqsyWA+ygxW//CdBIHT
	K4IMnPMQSxQJjEGheV0mjjAsT/0h4pfANB/0G3CSDklEKBeP/qY53dlFCfgPPeNMK/JgQfL+6b9
	6gIHVdJRK+MKvDGCjm0e1cmQ7G8c7IdawHbgUz8njfUCi/6zxOlesrF/41YJu9Jqu3Q2z1E8sYx
	B1TUOjgVaOvvGn2hASre60yVzbS2MTHG1LllkFFB6Wjl7iMPmLl5hMblxHQuVSpKQrTLJDti9uW
	lZW8XA/TQA3WW/+mP6r9xc5/8G4fVTuJ35SWEz1hxM/0OeO46nM2taSDQOWapv8ODPKJhjLcPqW
	CBrwNj3oKuGhl1YqW9DpG9cBKtqOMxYeAU6rQATPIps7xBcs4/TxbmYtIvaU200M95aI9af+/aP
	llBHa3DFMX08zKmbLoIiEHYrIMJnlLq4+l1AHGwyMfm0lgaw==
X-Received: by 2002:ad4:574f:0:b0:920:fc19:1215 with SMTP id 6a1803df08f44-923e52cfd55mr3917216d6.15.1796933666394;
        Thu, 10 Dec 2026 12:14:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm3120206d6.32.2026.12.10.12.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:14:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 4/4] libsepol: test binary tunable assertions in both expansion modes
Date: Thu, 10 Dec 2026 15:14:11 -0500
Message-ID: <20261210201411.28389-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
References: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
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
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

