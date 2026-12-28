Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492175;
	b=47OYCSwjK54P3ZxPRGHXR5w/Ogq2m6EdiVoAx0bRE0kAPOSrj1kg8wYuw+HJ9D3wCNhl
	 6OMOIjnVAdk/qZ5LokpBVXEzryHxo1LofycCyLP6sJ3edHoAoqX7t1JnHzZRbBmEiNJ+N
	 JGKOd8qMP/U5xo49BRWjRNNXxqCXbIQRYxtCCK0k5iwOIWeCwbDBOhYNKuZMgnXq64/fQ
	 F4FWK1cjMc7yToJdiW41geG264NtayWuC86FynO/+14nFqH7BLZEMVrDtUcmuDRenRZej
	 smG62/01C3IIpSIWfqFCgRuYngMUqIP/E8mLsiWW9RJ/wpzwFlMNRGtkppy8mkn/G2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IB6d2Kn9ccOxX54vm5xfkIMfEWvMWAObHOb3e40kFLk=;
	b=wwJt4VNT3BlYM2ML6Vo5I7QjVdAK5zU6F13r+8TGC4zj/OBWrbQKtp4L1f2Yn5bus5DJ
	 pygDcKt9Yhf/Va78+NjY9u7PPyD88NyaUCzNLM08l/BboFAcBo4HZuOY3yg94XHTrugmF
	 7hwLGivPz1+4aR4735KBGbOEYTDjrWycqHHPgGw07OTJ3ivuX8kLndb0J2FWRbpqOp9r5
	 6NsqoFXfcGH8Rp9rM7K/u2MDDpenYjoDbVCcd8S9IXYSloMenhrCUX5G87pPBhmwWF4vh
	 WuaG8V/IueRnP5byC7z7/M7lmmibBDxPdOMAUF2AqSFG1PCeVLgL87F1ltydnfeW09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAxd8LVh;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776D5606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776D5606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAxd8LVh
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95460a4e78cso689628885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492174; x=1799096974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IB6d2Kn9ccOxX54vm5xfkIMfEWvMWAObHOb3e40kFLk=;
        b=aAxd8LVh++1EQasBQfuAiF+U0Bk10TCz5gKgWgij/TfKB373ezf/ehcEbiCON+KETu
         WEWmEmKyTc7kCT77jDWyv3OyLJmkx1ZAeXTn3ZwJRPEEe+EseMnmeQWliMs7s+yhsK8c
         36RGfd4oAN9p/KYGjJp4aC/ZuRzHlmjEj7Sf1rrY8sb5E6QaIcuKSmYpbIp8n74WJRlu
         P6+BNnAW/wjY5yxQA7cb1mcxC2Sw7vffb4fCqtOu1ziNhZ7AB1M8AcWMdQz8k/y8s7ft
         yGV1TmeMfNF4KF6DJUgmlJ1ShayMKRzetuiXupcQHbOBhPeXPZUH0jRt8942YvAjWIbO
         kOTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492174; x=1799096974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IB6d2Kn9ccOxX54vm5xfkIMfEWvMWAObHOb3e40kFLk=;
        b=HGBpdVv/H3z4WN2n6fI92tvzveJMOuoIy4lUOKm1Ogv4hWUB6YVOUbp/qkaQ902vFV
         FnvmiGajq+uttbdwj2fs3kbeCWvNsuQ1ja7RD0on30kPSIZPPNw6g3+4KKU9WtT2ko49
         4536+txmMng/yRzRxzcOpMdDZ+zJN/x9bm/4M/QzPJrERrMk93WjIZ8+t/3DEhKjPVZ6
         pb1hXct0mRlpkPE+KcofiSzZbXqYkpW+5lJwvzlyhO3nH1K0+/fod6tL+77DGyGHG62N
         aBwSqUM1xeAVzqGgoGzZmkRVxhTIMEXH13phPxdP0iaN8+Sa2teTuhGdSIIzI+Dx/ocG
         zUlA==
X-Gm-Message-State: AB4q+uFjazXtPw5D+b3iGaitK6DxNOi/C4FmtSZPfecct4yhacWXysQy
	UNpkLy4XiwDUgBnvSXQTCYS06i+lYTLs16jajvqc5awamf4tDqy/VSCXt6FfX1Jz
X-Gm-Gg: AZFdTZchT3oMqeOUo8PphLr6dCSpQyqqAP6wbVIm5q1M3BEM6wUHwpsfDY8AOHoSV3N
	JoPQyZ1OlpP6f7czv2es14hCvOgPlHDpMlXj0+aVmlHgH1QhuLNasFpeeOG2jPZ+2CuGA7D4+I7
	x9Si0utO/TyO0N1HIrw46z59IYWEJkbxzm1UD4P8QewZHZMWhVlekJ7S2lJ/bohH06NAUDLHvGW
	bY8v7dhdPU4XXu9BFFngtftGeU44ZS2mbwlW6ktu2Jqlz0a8osh+z/tvpHYnN8i4XKomFjXx0s6
	uoDRQzO/qacZtdIFXR6pJIngSv/erAeg6lMiS4ZC26308/bEENEncTkFeZfixvA2e8EmH1LLkcf
	ukS9g113X9BkzjLZuVtJr6xx6cl7hnVFtlVUbdMcErOUZamEY8xHGfUiHjP2QqCnSRV7jFezerX
	dh+ybtN2jO3Wp1RwUPPZcY6koaULWsjQxz/Rc8J78ZnW7kueHYcItC9WOYFnVrhYLjj//1sIr5I
	9G+1Wrh2Tv5KmzIzk4grzUB/Jvo5NzfGbS+JKwxjqbrOZt2Terp2/K6LXSoQLpWs7KpX+E7u9+y
	lS1Gmw0OuS1xpzOzjRpYXLZ+g0vWPNSnnuF4BqxHO/FRrbg/HFg0kAgqFQ+HYNOCQWshrmvJ06/
	3qlnKYVU6MqXKFUZW4TPCFrzR5RoToNOq3K1m2uIMx1FsTMxow/Sp98UFLQY/UgOp8gcUFb5PwZ
	C2sxAgkHhpobeI13inhW+BvVCNTWEuAGMgB67EwASOfWhMHLRizlMkAXH3nD/tbnkM4oF0
X-Received: by 2002:a05:620a:408c:b0:94e:c1dc:dfb8 with SMTP id af79cd13be357-9562c2eca82mr3698755585a.61.1798492174480;
        Mon, 28 Dec 2026 13:09:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 244/423] libsepol/cil: do not free uninitialized type attribute maps after a failure
Date: Mon, 28 Dec 2026 16:03:15 -0500
Message-ID: <20261228210648.3758819-244-stephen.smalley.work@gmail.com>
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

When memory runs out while the maps between types and attributes of
a binary policy are filled in, the policy is destroyed with the
entries that were not reached yet holding what malloc() returned, and
freeing those as bitmaps ends with a segmentation fault.

Each entry was initialized just before it was filled in.  Allocate
the two arrays zeroed, which is an empty bitmap, so that every entry
is valid from the start.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-Z4UQ1XPP
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |  1 +
 libsepol/cil/src/cil_binary.c                 |  6 +-
 libsepol/tests/.gitignore                     |  1 +
 libsepol/tests/Makefile                       | 10 +-
 .../tests/regression/test_cil_typeattr_oom.c  | 91 +++++++++++++++++++
 5 files changed, 104 insertions(+), 5 deletions(-)
 create mode 100644 libsepol/tests/regression/test_cil_typeattr_oom.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index afee05969f4b..eb0ea6de7098 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -13,3 +13,4 @@ tests/regression/test_cil_permissionx_range
 tests/regression/test_netifcon_order
 tests/regression/test_neverallowxperm_cond
 tests/regression/test_cil_deny_tail
+tests/regression/test_cil_typeattr_oom
diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 5a158c1c6d23..a5fec6feadc8 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -700,12 +700,10 @@ static int __cil_typeattr_bitmap_init(policydb_t *pdb)
 	int rc = SEPOL_ERR;
 	uint32_t i;
 
-	pdb->type_attr_map = cil_malloc(pdb->p_types.nprim * sizeof(ebitmap_t));
-	pdb->attr_type_map = cil_malloc(pdb->p_types.nprim * sizeof(ebitmap_t));
+	pdb->type_attr_map = cil_calloc(pdb->p_types.nprim, sizeof(ebitmap_t));
+	pdb->attr_type_map = cil_calloc(pdb->p_types.nprim, sizeof(ebitmap_t));
 
 	for (i = 0; i < pdb->p_types.nprim; i++) {
-		ebitmap_init(&pdb->type_attr_map[i]);
-		ebitmap_init(&pdb->attr_type_map[i]);
 		if (ebitmap_set_bit(&pdb->type_attr_map[i], i, 1)) {
 			rc = SEPOL_ERR;
 			goto exit;
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index ac53817c1efc..24b73d814e1b 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -10,3 +10,4 @@ libsepol-tests
 /regression/test_cil_rangetransition
 /regression/test_neverallowxperm_cond
 /regression/test_cil_deny_tail
+/regression/test_cil_typeattr_oom
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index 5d30ffc49bcf..d411290e247a 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -62,6 +62,7 @@ clean:
 	rm -f regression/test_typebounds_depth
 	rm -f regression/test_neverallowxperm_cond
 	rm -f regression/test_cil_deny_tail
+	rm -f regression/test_cil_typeattr_oom
 	rm -f regression/test_cil_context_cats
 	rm -f regression/test_cil_empty_allowx
 	rm -f regression/test_cil_permissionx_range
@@ -109,6 +110,13 @@ test: test-cil-deny-tail
 test-cil-deny-tail: regression/test_cil_deny_tail
 	./regression/test_cil_deny_tail
 
+regression/test_cil_typeattr_oom: regression/test_cil_typeattr_oom.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) -I../cil/include $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL) -Wl,--wrap=malloc
+
+test: test-cil-typeattr-oom
+test-cil-typeattr-oom: regression/test_cil_typeattr_oom
+	./regression/test_cil_typeattr_oom
+
 regression/test_conditional_order: regression/test_conditional_order.c $(LIBSEPOL)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
 
@@ -158,4 +166,4 @@ ifeq (,$(findstring -flto,$(CFLAGS) $(LDFLAGS)))
 test: test-cil-hashtab-failure
 endif
 
-.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order test-cil-hashtab-failure test-cil-rangetransition
+.PHONY: all policies clean test test-conditional-count test-cil-typeattr-oom test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order test-cil-hashtab-failure test-cil-rangetransition
diff --git a/libsepol/tests/regression/test_cil_typeattr_oom.c b/libsepol/tests/regression/test_cil_typeattr_oom.c
new file mode 100644
index 000000000000..51170128f0f8
--- /dev/null
+++ b/libsepol/tests/regression/test_cil_typeattr_oom.c
@@ -0,0 +1,91 @@
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/policydb.h>
+
+#include "../../cil/src/cil_binary.h"
+
+static const char base[] =
+	"(handleunknown deny) (mls false) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(user system_u) (role test_r) (type test_t) (type a_t) (type b_t) "
+	"(userrole system_u test_r) (roletype test_r test_t) "
+	"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+	"(sidcontext kernel (system_u test_r test_t ((s0) (s0)))) "
+	"(class file (read)) (classorder (file)) "
+	"(allow test_t self (file (read))) ";
+
+/* Used in a rule and not empty, so it is kept and pass 2 sets up the maps. */
+static const char attr[] = "(typeattribute attr) "
+			   "(typeattributeset attr (a_t b_t)) "
+			   "(allow test_t attr (file (read))) ";
+
+static sepol_policydb_t *pdb;
+static unsigned int calls, fail_at;
+
+void *__real_malloc(size_t size);
+void *__wrap_malloc(size_t size);
+
+void *__wrap_malloc(size_t size)
+{
+	void *ptr;
+
+	/* Count from the moment both maps exist: next come their nodes. */
+	if (pdb && pdb->p.attr_type_map && ++calls == fail_at) {
+		errno = ENOMEM;
+		return NULL;
+	}
+
+	/* Poison the block so that an unset pointer in it is a bad one. */
+	ptr = __real_malloc(size);
+	if (ptr)
+		memset(ptr, 0xa5, size);
+	return ptr;
+}
+
+static int build(cil_db_t *db, unsigned int n)
+{
+	int rc;
+
+	calls = 0;
+	fail_at = n;
+	assert(sepol_policydb_create(&pdb) == 0);
+	assert(sepol_policydb_set_typevers(pdb, POLICY_KERN) == 0);
+	rc = cil_binary_create_allocated_pdb(db, pdb);
+	sepol_policydb_free(pdb);
+	pdb = NULL;
+	return rc;
+}
+
+static void check(const char *extra, unsigned int nodes)
+{
+	cil_db_t *db;
+	unsigned int n;
+
+	cil_db_init(&db);
+	assert(cil_add_file(db, "base.cil", base, strlen(base)) == 0);
+	if (extra)
+		assert(cil_add_file(db, "extra.cil", extra, strlen(extra)) ==
+		       0);
+	assert(cil_compile(db) == 0);
+
+	assert(build(db, 0) == SEPOL_OK);
+	for (n = 1; n <= nodes; n++)
+		assert(build(db, n) == SEPOL_ERR);
+
+	cil_db_destroy(&db);
+}
+
+int main(void)
+{
+	/* A type takes a node in each of the two maps, an attribute in one. */
+	check(NULL, 6);
+	check(attr, 7);
+	puts("CIL type/attribute map out of memory: 13 cases passed");
+	return 0;
+}
-- 
2.56.1

