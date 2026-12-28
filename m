Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492151;
	b=KTGNZGlLNmLv+V2FE7yfMz3ePeYmqsr+9oIYdRbCKTlRvJCnkmULPDdpRsy6KXRiEEf3
	 LnUsWDvJTJxIZmc0Ro1yyKUEycKGg1ztubeRCfdyCVa4P3k1ZCpe3T6mad4tKUSi6yNr/
	 yPRdOHSKFpGgaOb8pwktJzEg5x+LBRbAJQbKm/CgwAUAltxnpY0Cp5BXrRlgUzqeRDAff
	 qsS270qZqZuJnhhl6P2mS0K1Dz3+k92dMdzWs7fk79ul+KQp/H7z9pRHwgyCj7KGGwdGE
	 uUUXlnUcuJr3XcvKcKQGxMkWmfCfOwaioevPoxjFEQbE9y1i0Gi5eZOviFkku23s2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R1R6J6/23FirOtdTaYg4tjgXrLjYuMMOm3yl3KWRErk=;
	b=nK9ZVsoVIY/Kt3OA80peA1oxRJ/5ICgtFGtNQx5SAXKtn/6tl2aWa8oavOuCjwoj+xlB
	 gZgD9GdFaBDOCnhl/a96wXbL7pPEkHKXrr08C4TvbFZchLWBHSqpy5+QeZVUiIyMGnEpN
	 Kzkf5gc8zf+x0nJVpVXpazgMGMoOOBIBxeEfsZmn9+HNCRcv9WQafiFUZEmXtRM6Z4v5d
	 vtNsC7JU0WdVs5ToRYEvb4e5nUCSy5HOOpIaRiqoSAWmCSRuSleBRM/OQKd0iuPyQHb64
	 A4wBjREgHdsRi0e8DxpHqs3H1u6HZRF8VCM9XrLKFJzpdThuqomSMpZDQzCyvEh7BeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9vdMYbv;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B50606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B50606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9vdMYbv
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9266a65edb5so27785526d6.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492150; x=1799096950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1R6J6/23FirOtdTaYg4tjgXrLjYuMMOm3yl3KWRErk=;
        b=Q9vdMYbvW4n1o+TUy0K/eUMACak1VUdR2inTRyZmAk0EyRPqJrzWEJpq+4KIMtywIX
         TAB/554fAhaJyPhzsn11t3I8WTo1ofn9gqCvtWuCcycYkSw/D/FfD/RAaH1hBjaJ6+tU
         No63iP9B+BP3Wls6JgUfMYw8mTZ5z4s3MIsMkdJBFwZMlsQ8nC5eBQrpd1WZNyy81cYD
         VU16SLA2pytTGzAq+DXlpxXUQx9GcLvTIi8VwMrdNkrt3Zx8x6iItUQzhTHFc6i0vY/+
         VIZjjlCkZm28VdISVUH8E31Mud0oyely6AVJM9GKn+mhW9O+GT+TidVHyVRgFVLfDqKO
         RXNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492150; x=1799096950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1R6J6/23FirOtdTaYg4tjgXrLjYuMMOm3yl3KWRErk=;
        b=YKpy949/d7GdBs3rhh3phJxKSLiDxz0+OzHwD3FiS1yUx2ZqwJVw7vmRtmTtw7siRW
         0OKycZYGsqjQQv7wNSRVrZXPFn+SHir+p1U/dHENwIjHefy/JBXgaCYvUGaPAFdMKHeA
         kRP51o04x1WQS2fKckkrSoIu8NU2A9LDkC7dKrQboP2so4bfUToTP+Ipp21aF5pcMkG/
         39Vybb/TMhluz+dWDQeqsa8kB7xzNcpEkTxfBszfDCEDqpdeganme5c8OtsOyjeQIzS3
         L0M/76x1LnqPxCFJby/LXcxs2eAn4tZBnw8caHxP2EV9AmkX70LNCsRnukxDMRfE2iZ+
         Aihg==
X-Gm-Message-State: AB4q+uFyP/Hhiahx7j88ELEKSNI46P8F08QNJH9rgjJOTBRWD44absYL
	LjFx6oqOdLWd5xJI6/j4RfkGI3zQXdghgv/WQbh0rGrMTpXB2PJwRL1Y1OOQ1FKQ
X-Gm-Gg: AZFdTZcybOnpYauobzp9yoqaroXFv4IuN4JR6McnDMSGjQpJr53oku13QBNmOQbFSPX
	qXiX8SjLBndS2BA0nVnWqmkxR6rlqXox8inoVuE0GJ6Niy6rmlaHe0V7/wq7AjW92q65hb1dQS0
	g7xKVcQo9QiGjG3NkvbDaxKF93YJZa4g0WWGm3OwcJfXh6GG8QZMbpa63G9C97zMxoekHu3hQFe
	wIuInwzzbL+s6KeYtgZSOlGdsHrHTTEQrmNGLfSBHbbtU2JI1q++eaeNwtDMNpE0/XABqL3n8Hn
	QRz0on1UpRQf+tlKoafQee/nKBPvqnJQ1TG9+gtK3Xui+y96jYDu7eKlzPbNT9Blv0btC7YatSl
	u2G6gBxKKNSAHrQRHM11ViPwjk2CV7anzrqrmQ1vUrDCp4oAta77OIvHHtedJs8kkSXqrN7YACv
	ZnMxJSqpNAkW5WD+iD1oLD2T2cuFyip5pVglMc7DsJdJ5zLXTGVjxJ4AImZOXXuS81eeD6BryqK
	FvolciWbzkPzsD9lqt1acuGJxhmYWCxnfkpNC/+ithkN/LXTY23Inw6s2tavqrpZXBh1th2xEE2
	aaQXOfOUZzUM55HEzJ1+GM7YWuP6vjoOH5wQb9eLo/s55XeSCzNWLQHLqf9pRfRDj3DJE/2BoMH
	gZE4vsG0Nc/rc5/1OAPvLIeSeGc78nbpWc9q74SGLBNT3DKmyZmK24AqD3R2tRfHNbisrkY6m+8
	WOA2fVWCmH0UjIJegUmQeheZAcF2vU0PJPOqV4/jp2FLx4KFrlKIwVQDfxASZ5gwMOtTP+y9q9Y
	2VjSDaf8WaQD/ScZA==
X-Received: by 2002:a05:620a:4084:b0:94c:e7d6:dce6 with SMTP id af79cd13be357-9562ba3935cmr3764384785a.40.1798492149685;
        Mon, 28 Dec 2026 13:09:09 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:09 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 201/423] libsepol/cil: fail when a table for the binary policy cannot be made
Date: Mon, 28 Dec 2026 16:02:32 -0500
Message-ID: <20261228210648.3758819-201-stephen.smalley.work@gmail.com>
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

When hashtab_create() fails for lack of memory while CIL writes the
binary policy, cil_build_policydb() returns success.  secilc exits
with 0 and semodule installs what was built: a policy without rules
when it is one of the tables for the whole policy, or without the
rules of a booleanif when it is one of the tables for its branches.

The seven branches log the failure and go to the exit label with rc as
the last successful call left it.

Set rc to SEPOL_ERR in each of them.

The test makes each hashtab_create() call of a build fail in turn.  It
is left out of a build with -flto, where the calls inside libsepol.a
are not wrapped.

Reference: ANT-2026-2JFCOAPQ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c                 |  7 ++
 libsepol/tests/.gitignore                     |  1 +
 libsepol/tests/Makefile                       | 14 +++-
 .../regression/test_cil_hashtab_failure.c     | 78 +++++++++++++++++++
 4 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/regression/test_cil_hashtab_failure.c

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index c5e99cf30c99..72114d6d84ec 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -2877,6 +2877,7 @@ int cil_booleanif_to_policydb(policydb_t *pdb, const struct cil_db *db,
 		if (!avrulex_ioctl_table) {
 			cil_log(CIL_INFO,
 				"Failure to create hashtab for avrulex\n");
+			rc = SEPOL_ERR;
 			goto exit;
 		}
 
@@ -2885,6 +2886,7 @@ int cil_booleanif_to_policydb(policydb_t *pdb, const struct cil_db *db,
 		if (!avrulex_nlmsg_table) {
 			cil_log(CIL_INFO,
 				"Failure to create hashtab for avrulex\n");
+			rc = SEPOL_ERR;
 			goto exit;
 		}
 
@@ -2931,6 +2933,7 @@ int cil_booleanif_to_policydb(policydb_t *pdb, const struct cil_db *db,
 		if (!avrulex_ioctl_table) {
 			cil_log(CIL_INFO,
 				"Failure to create hashtab for avrulex\n");
+			rc = SEPOL_ERR;
 			goto exit;
 		}
 
@@ -2939,6 +2942,7 @@ int cil_booleanif_to_policydb(policydb_t *pdb, const struct cil_db *db,
 		if (!avrulex_nlmsg_table) {
 			cil_log(CIL_INFO,
 				"Failure to create hashtab for avrulex\n");
+			rc = SEPOL_ERR;
 			goto exit;
 		}
 
@@ -6149,6 +6153,7 @@ int cil_binary_create_allocated_pdb(const struct cil_db *db,
 					  ROLE_TRANS_TABLE_SIZE);
 	if (!role_trans_table) {
 		cil_log(CIL_INFO, "Failure to create hashtab for role_trans\n");
+		rc = SEPOL_ERR;
 		goto exit;
 	}
 
@@ -6156,6 +6161,7 @@ int cil_binary_create_allocated_pdb(const struct cil_db *db,
 					     AVRULEX_TABLE_SIZE);
 	if (!avrulex_ioctl_table) {
 		cil_log(CIL_INFO, "Failure to create hashtab for avrulex\n");
+		rc = SEPOL_ERR;
 		goto exit;
 	}
 
@@ -6163,6 +6169,7 @@ int cil_binary_create_allocated_pdb(const struct cil_db *db,
 					     AVRULEX_TABLE_SIZE);
 	if (!avrulex_nlmsg_table) {
 		cil_log(CIL_INFO, "Failure to create hashtab for avrulex\n");
+		rc = SEPOL_ERR;
 		goto exit;
 	}
 
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index 7337cdf3ebe3..bcd37a18a702 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -6,5 +6,6 @@ libsepol-tests
 /regression/test_cil_empty_allowx
 /regression/test_cil_permissionx_range
 /regression/test_netifcon_order
+/regression/test_cil_hashtab_failure
 /regression/test_neverallowxperm_cond
 /regression/test_cil_deny_tail
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index 790637c73b4c..891e6791d9b7 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -66,6 +66,7 @@ clean:
 	rm -f regression/test_cil_empty_allowx
 	rm -f regression/test_cil_permissionx_range
 	rm -f regression/test_netifcon_order
+	rm -f regression/test_cil_hashtab_failure
 	rm -f $(policies)
 	rm -f policies/test-downgrade/policy.hi policies/test-downgrade/policy.lo
 
@@ -137,4 +138,15 @@ regression/test_netifcon_order: regression/test_netifcon_order.c $(LIBSEPOL)
 test-netifcon-order: regression/test_netifcon_order
 	./regression/test_netifcon_order
 
-.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order
+regression/test_cil_hashtab_failure: regression/test_cil_hashtab_failure.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< -Wl,--wrap=hashtab_create $(LIBSEPOL)
+
+test-cil-hashtab-failure: regression/test_cil_hashtab_failure
+	./regression/test_cil_hashtab_failure
+
+# With link time optimization the calls inside libsepol.a are not wrapped.
+ifeq (,$(findstring -flto,$(CFLAGS) $(LDFLAGS)))
+test: test-cil-hashtab-failure
+endif
+
+.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order test-cil-hashtab-failure
diff --git a/libsepol/tests/regression/test_cil_hashtab_failure.c b/libsepol/tests/regression/test_cil_hashtab_failure.c
new file mode 100644
index 000000000000..e0c8dcc2f4a0
--- /dev/null
+++ b/libsepol/tests/regression/test_cil_hashtab_failure.c
@@ -0,0 +1,78 @@
+#undef NDEBUG
+#include <assert.h>
+#include <stdio.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/hashtab.h>
+
+typedef unsigned int (*hash_fn)(hashtab_t h, const_hashtab_key_t key);
+typedef int (*cmp_fn)(hashtab_t h, const_hashtab_key_t key1,
+		      const_hashtab_key_t key2);
+
+static unsigned int calls;
+static unsigned int fail_at;
+
+hashtab_t __real_hashtab_create(hash_fn hash, cmp_fn cmp, unsigned int size);
+hashtab_t __wrap_hashtab_create(hash_fn hash, cmp_fn cmp, unsigned int size);
+
+hashtab_t __wrap_hashtab_create(hash_fn hash, cmp_fn cmp, unsigned int size)
+{
+	if (++calls == fail_at)
+		return NULL;
+	return __real_hashtab_create(hash, cmp, size);
+}
+
+static const char policy[] =
+	"(handleunknown deny) (mls false) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(user system_u) (role test_r) (type test_t) "
+	"(userrole system_u test_r) (roletype test_r test_t) "
+	"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+	"(sidcontext kernel (system_u test_r test_t ((s0) (s0)))) "
+	"(class file (read write getattr)) (classorder (file)) "
+	"(allow test_t self (file (read))) "
+	"(boolean b false) "
+	"(booleanif b "
+	"  (true (allow test_t self (file (write)))) "
+	"  (false (allow test_t self (file (getattr)))))";
+
+int main(void)
+{
+	cil_db_t *db;
+	sepol_policydb_t *pdb;
+	unsigned int first, last;
+
+	cil_db_init(&db);
+	assert(cil_add_file(db, "hashtab-failure.cil", policy,
+			    strlen(policy)) == 0);
+	assert(cil_compile(db) == 0);
+
+	/* Skip the tables a new policydb sets up before CIL fills it. */
+	calls = 0;
+	assert(sepol_policydb_create(&pdb) == 0);
+	first = calls + 1;
+	sepol_policydb_free(pdb);
+
+	calls = 0;
+	assert(cil_build_policydb(db, &pdb) == 0);
+	last = calls;
+	sepol_policydb_free(pdb);
+
+	/* Three policy-wide tables plus two per branch of the booleanif. */
+	assert(last - first + 1 >= 7);
+
+	for (fail_at = first; fail_at <= last; fail_at++) {
+		calls = 0;
+		pdb = NULL;
+		assert(cil_build_policydb(db, &pdb) != 0);
+		assert(pdb == NULL);
+	}
+
+	cil_db_destroy(&db);
+	printf("cil hashtab failure: %u failed allocations reported\n",
+	       last - first + 1);
+	return 0;
+}
-- 
2.56.1

