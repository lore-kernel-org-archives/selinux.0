Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492150;
	b=aLmYTSP9g/F04VJE5CaIlumOt2/n2FYBwvb0QCSKbYvIIMG53QGuCFp/5jEnlJnM80sP
	 s2bFMbvNqR7cBE6yaBgqWZ4N+RPhXhn067J1kUw3ixWdmCVsFmZsom/sl1YmQBoPfz7+0
	 LEzvGSY3CaevH/YtWrExGD3GIUe5u6eufu/INWXJ57ACSpQIKpL4yMGqczOGmrk4bEfmK
	 pwVh8ZZ9vXnNvKBGqoUg2YeOtQ0UJSfK2+W3zsEWWdvrK6/u/DRv53g3MVc1GnAnvdsnt
	 8VW15CI72q3HmkqnkTH0pJB4PODbJe2nWOeuX65/RVs9rqGie7JAUDC2mcueDSDm3rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T98bGkZGe7yZCmtfwBnGSg0/FCS1i/7SAR3pLtL4LX8=;
	b=rWvZ4OAg+ZZkhsufxYSXfPl0HXfgZydebvT5c/7hOgx5AIkfosVYgAGx0A1kMXO8nI8Q
	 qZrIpMuQrGMjA4b+H5yOTaXOYhZJzqipciJ5MurPADx2VdiNfc67/ucRcbuGfYTktQXAE
	 Ox61D6envWM0U2Qxm6YsuPJXsjVQVvIdHFJvfVeFgH5Bx18ev54AK3opOU48+NtblvODh
	 K0oPHmh7fHNXNbS7PKCM16eqbUjLMP2Q7oVxHQumYBYNZvk+jAmOh4H87CV+ZUd5l7CYy
	 Oq3Wdg1VQkUgH+Lza4z7lluqtHTJ3Re5uWw0+1OiS3g7oJlOkoOuQzHb/YtpjB9U/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ru/fUgkj";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF10606A68E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF10606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ru/fUgkj
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9543c361cb3so691873085a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492149; x=1799096949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T98bGkZGe7yZCmtfwBnGSg0/FCS1i/7SAR3pLtL4LX8=;
        b=ru/fUgkjxBB2L7pD1W6zOa4Q/xNMz5qW7Gn/ACxWIrxYDQjF1VJYupHIyaZ8Lhh64E
         XZxeiGt0j/f2LY6IUK437vivM9rY/G2rndzoSC1MWBjyiHxRq6awP4w58i1m+F5sY9Zz
         DrIWoP85BlavdnqYPhxb4YCS2cSZ6RCTr7e4Bmz1b8C+1SaSCFLexKKGPbfPHQD63dj0
         1cPHslTlGn++xyYlvedgF+0ovD9M9GcpfbWHtVk+atHdA7ayNCd8lkNN2uErc7YwvWmF
         gCLhtk48ws+yVZFKYfhXnpDGpzO0B51+QSHBkAepkkFgc125Yjs/ypw5j0diXGJWd2KU
         2fqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492149; x=1799096949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T98bGkZGe7yZCmtfwBnGSg0/FCS1i/7SAR3pLtL4LX8=;
        b=JM7iFooobz5RjKWuWcRzU42748QynnyWAQEGHAkqbhLOz5wOSpEmXZy8y9rOpB4+8s
         PtYciOhApiOohMa3K78yg7IrjBg6BJdj8HYNUghMQLhyG3mX8FzoQMA8WeFYJ+42H1cO
         C75FtKKa2NUR2NKxlpjHyjyqas/27U/TJJekr5l6RsAH2MYTKE2XAE3Kze8LrX2AQy6I
         MAnLHDK8GmPu36ql/BR9RJ556z2wUtJgQyIuVKAT2GZ+bHOdDujGdrw27jfheuzXFOXF
         xhjj31BAxJ6GeA1J7Ql96TpzqUppSOm1eBmYH8lr5+D+++B8ikQFpjpmofg6mPTcQlGB
         lhvg==
X-Gm-Message-State: AB4q+uETjNC83pgQhZXQ2X64K/YdH+SUGOnOJyvvakLqtlpstvmYkyhL
	Xc3131WuPo11PmTgCZcRGahtMmtNOZiL8PLEoPhC5mRxxUKfLVzgYdfCa6YHi/x4
X-Gm-Gg: AZFdTZfhXiTqpS9Vf6wMTpMPhnRF8oRfZDIJ90FU2QrTni9M1nU2Hm+hN0P6R2cfbn1
	/mcbfgdNVRPceKmQ9V9TWWKcS44vPTildayNq6ypCUEjKoQPyVNL6QV9fg79TKJpfQuTq20m+BH
	gfvu2jVtKYYN5klR/VVpK1X/dbAoBYKbiJEIE0UTnENSuGG5fN9mu4IwOI64BdxDqHSxR4Ugzap
	VkQPrlXMDTB/efSyzoC/BCu2j/qPfmsM6bGPd7OMGpEbnr2u4KAn6+Z1dgyFPwo1iS1cnZg8I+V
	XPUry5EQJWC1k48nc7ac6+ky3qZYEdibdKica2gSkc8weLh1EtzBHapBKQs2PaWUnBCqW+fYkey
	gAv4qCklIDaDTzjrCp6f4kncg/9tC5cjKE3ssNmEu3470pGr0byvZSgJUWXH+D9ih2KaJq4d8UD
	xpZ2BT2GuIR0pOsjnB5hzyxbbnCYmRHDCBX1do71acEu8/AkeSY1X3PvS4Yq09KA5wR1K3ep+c8
	kBg+p78+ous43sfz4/Pt4MUg10T2DEJr+Xmc0dTfSV7Dbn2hBZZu/eiWqatRvZdKsGryYspmswn
	uaQVgjFx1/uQpsWtxGYAfIR1fOiEqxePUq4IPvp2KHI60Ombmu/7mhYNJW3ZKS2FpiW3oVLL5HO
	TE6ojakqkscE3zUiBNc57fZ/ZvdbbgTNw9FTEWIQLDp4qopr3/SSzqm1/GtYgNiyGm7nOB71hG/
	Jsz28aAbN0JYUmQ5OVtxgLOUPFxEFGccW2yTqj2QwlZbSHptp/35DHBQkoD67aIsPxmebSyGXB4
	Jr73yY3tzKO6cw2kg==
X-Received: by 2002:a05:620a:7009:b0:93e:bcbe:f709 with SMTP id af79cd13be357-9562c002d97mr4009835985a.16.1798492148584;
        Mon, 28 Dec 2026 13:09:08 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:08 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 199/423] libsepol/cil: reject an extended permission range with its ends swapped
Date: Mon, 28 Dec 2026 16:02:30 -0500
Message-ID: <20261228210648.3758819-199-stephen.smalley.work@gmail.com>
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

A range of extended permissions whose first value is the higher one, as
in

    (neverallowx app_t dev_t (ioctl chr_file (range 0x6420 0x6400)))

was compiled as the empty set.  secilc and "semodule -i" print "Failed to
set permissionx bits", without a file or a line, and succeed.  A
neverallowx rule with such a range checks nothing, an auditallowx or
dontauditx rule is left out, and where the range is excluded, every
value is in the set:

    (allowx app_t dev_t (ioctl chr_file (not (range 0x6420 0x6400))))

allows 0x0-0xffff.  The same holds for a named permissionx and for nlmsg
values.  Only an allowx rule that has nothing but such a range is
rejected, since 5fe517a80c6b, as a rule without extended permissions.
checkpolicy does not accept such a range ("must be in ascending order"),
and CIL does not accept it for categories.

ebitmap_init_range() fails for such a range, but
__cil_permissionx_expr_range_to_bitmap_helper() then returns the status
of the conversion of the second value, which is SEPOL_OK.  Return an
error when ebitmap_init_range() fails, which it also does without memory,
and check the order of the two values before, to name them in the
message.

Add test_cil_permissionx_range to "make -C libsepol test".

Reference: ANT-2026-5U2ZC0TM
Fixes: ef93dfe0393c ("libsepol/cil: add ioctl whitelist support")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |   1 +
 libsepol/cil/src/cil_post.c                   |   7 +
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  11 +-
 .../regression/test_cil_permissionx_range.c   | 173 ++++++++++++++++++
 5 files changed, 191 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/regression/test_cil_permissionx_range.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index 269dc90677e2..afee05969f4b 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -9,6 +9,7 @@ tests/regression/test_conditional_count
 tests/regression/test_typebounds_depth
 tests/regression/test_cil_context_cats
 tests/regression/test_cil_empty_allowx
+tests/regression/test_cil_permissionx_range
 tests/regression/test_netifcon_order
 tests/regression/test_neverallowxperm_cond
 tests/regression/test_cil_deny_tail
diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index 2660c15a0345..22dcb1d4165a 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -1517,9 +1517,16 @@ static int __cil_permissionx_expr_range_to_bitmap_helper(
 		goto exit;
 	}
 
+	if (v1 > v2) {
+		cil_log(CIL_ERR, "Invalid permissionx range %s %s\n", p1, p2);
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	if (ebitmap_init_range(bitmap, v1, v2)) {
 		cil_log(CIL_ERR, "Failed to set permissionx bits\n");
 		ebitmap_destroy(bitmap);
+		rc = SEPOL_ERR;
 		goto exit;
 	}
 
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index 7c47bcc77170..7337cdf3ebe3 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -4,6 +4,7 @@ libsepol-tests
 /regression/test_conditional_order
 /regression/test_cil_context_cats
 /regression/test_cil_empty_allowx
+/regression/test_cil_permissionx_range
 /regression/test_netifcon_order
 /regression/test_neverallowxperm_cond
 /regression/test_cil_deny_tail
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index 2faccbdaa763..790637c73b4c 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -64,6 +64,7 @@ clean:
 	rm -f regression/test_cil_deny_tail
 	rm -f regression/test_cil_context_cats
 	rm -f regression/test_cil_empty_allowx
+	rm -f regression/test_cil_permissionx_range
 	rm -f regression/test_netifcon_order
 	rm -f $(policies)
 	rm -f policies/test-downgrade/policy.hi policies/test-downgrade/policy.lo
@@ -74,7 +75,7 @@ clean:
 #   you should either link runtime to your application or manually preload it with LD_PRELOAD
 #
 # when the source code is built with ASan
-test: $(EXE) $(policies) test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
+test: $(EXE) $(policies) test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order
 	$(ENV) -i $(MKDIR) -p policies/test-downgrade
 	../../checkpolicy/checkpolicy -M policies/test-cond/refpolicy-base.conf -o policies/test-downgrade/policy.hi	
 	./$(EXE)
@@ -124,10 +125,16 @@ regression/test_cil_empty_allowx: regression/test_cil_empty_allowx.c $(LIBSEPOL)
 test-cil-empty-allowx: regression/test_cil_empty_allowx
 	./regression/test_cil_empty_allowx
 
+regression/test_cil_permissionx_range: regression/test_cil_permissionx_range.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test-cil-permissionx-range: regression/test_cil_permissionx_range
+	./regression/test_cil_permissionx_range
+
 regression/test_netifcon_order: regression/test_netifcon_order.c $(LIBSEPOL)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
 
 test-netifcon-order: regression/test_netifcon_order
 	./regression/test_netifcon_order
 
-.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
+.PHONY: all policies clean test test-conditional-count test-typebounds-depth test-cil-deny-tail test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-cil-permissionx-range test-netifcon-order
diff --git a/libsepol/tests/regression/test_cil_permissionx_range.c b/libsepol/tests/regression/test_cil_permissionx_range.c
new file mode 100644
index 000000000000..1555074bd967
--- /dev/null
+++ b/libsepol/tests/regression/test_cil_permissionx_range.c
@@ -0,0 +1,173 @@
+#include <assert.h>
+#include <stdio.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/policydb.h>
+
+/* What becomes of a policy, other than the values that it allows. */
+#define INVALID_RANGE (-1) /* not compiled: a range is the wrong way round */
+#define NEVERALLOW (-2) /* compiled, but a neverallowx rule is violated */
+
+static char reported[64];
+
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	if (!strncmp(msg, "Invalid permissionx range", 25))
+		snprintf(reported, sizeof(reported), "%s", msg);
+}
+
+/* Mark the ioctl and nlmsg values that the allowx rules of a table allow. */
+static void collect(const avtab_t *avtab, unsigned char *values)
+{
+	const avtab_extended_perms_t *xperms;
+	avtab_ptr_t node;
+	uint32_t i, v;
+
+	for (i = 0; i < avtab->nslot; i++) {
+		for (node = avtab->htable[i]; node; node = node->next) {
+			if (!(node->key.specified & AVTAB_XPERMS_ALLOWED))
+				continue;
+			xperms = node->datum.xperms;
+			for (v = 0; v <= 0xffff; v++) {
+				if (xperms->specified ==
+				    AVTAB_XPERMS_IOCTLDRIVER) {
+					if (xperm_test(v >> 8, xperms->perms))
+						values[v] = 1;
+				} else if (xperms->driver == v >> 8 &&
+					   xperm_test(v & 0xff,
+						      xperms->perms)) {
+					values[v] = 1;
+				}
+			}
+		}
+	}
+}
+
+/*
+ * Compile a policy that allows app_t every ioctl on dev_t and every nlmsg on
+ * itself, plus the given rules. Returns the number of values that the allowx
+ * rules of the binary policy allow, which must then be the values from
+ * @first on, or why there is no policy. @range is what the message about a
+ * range that is the wrong way round has to name.
+ */
+static int check(const char *rules, uint16_t first, const char *range)
+{
+	const char *base =
+		"(handleunknown deny) (mls false) "
+		"(sid kernel) (sidorder (kernel)) "
+		"(sensitivity s0) (sensitivityorder (s0)) "
+		"(user system_u) (role test_r) (type app_t) (type dev_t) "
+		"(userrole system_u test_r) "
+		"(roletype test_r app_t) (roletype test_r dev_t) "
+		"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+		"(sidcontext kernel (system_u test_r app_t ((s0) (s0)))) "
+		"(class chr_file (read ioctl)) (class netlink_socket (nlmsg)) "
+		"(classorder (chr_file netlink_socket)) "
+		"(allow app_t dev_t (chr_file (read ioctl))) "
+		"(allow app_t self (netlink_socket (nlmsg))) "
+		"(boolean b true) ";
+	static unsigned char values[0x10000];
+	char text[2048], message[sizeof(reported)];
+	cil_db_t *db;
+	sepol_policydb_t *policy = NULL;
+	uint32_t value;
+	int n, count = 0;
+
+	n = snprintf(text, sizeof(text), "%s%s", base, rules);
+	assert(n > 0 && (size_t)n < sizeof(text));
+	reported[0] = '\0';
+	cil_db_init(&db);
+	assert(cil_add_file(db, "permissionx-range.cil", text, (size_t)n) == 0);
+	if (cil_compile(db) != 0) {
+		snprintf(message, sizeof(message),
+			 "Invalid permissionx range %s\n", range);
+		if (strcmp(reported, message))
+			fprintf(stderr, "%s: expected %sgot %s\n", rules,
+				message, reported);
+		assert(!strcmp(reported, message));
+		count = INVALID_RANGE;
+	} else if (cil_build_policydb(db, &policy) != 0) {
+		assert(!reported[0]);
+		count = NEVERALLOW;
+	} else {
+		assert(!reported[0]);
+		memset(values, 0, sizeof(values));
+		collect(&policy->p.te_avtab, values);
+		collect(&policy->p.te_cond_avtab, values);
+		for (value = 0; value <= 0xffff; value++) {
+			if (!values[value])
+				continue;
+			/* one run of values, which starts at @first */
+			assert(value == (uint32_t)first + count);
+			count++;
+		}
+		sepol_policydb_free(policy);
+	}
+	cil_db_destroy(&db);
+	return count;
+}
+
+#define RULE(kind, set) "(" kind " app_t dev_t (ioctl chr_file (" set ")))"
+#define ALLOWX(set) RULE("allowx", set)
+#define NEVER(set) RULE("neverallowx", set)
+#define SWAPPED "range 0x6420 0x6400"
+
+int main(void)
+{
+	static const char *const kinds[] = { "allowx", "auditallowx",
+					     "dontauditx", "neverallowx" };
+	char rules[256];
+	size_t i;
+
+	cil_set_log_handler(log_handler);
+
+	/* Without an allowx rule in the policy, every ioctl is allowed. */
+	assert(check("", 0, "") == 0);
+	assert(check(ALLOWX("range 0x6400 0x6420"), 0x6400, "") == 33);
+	assert(check(ALLOWX("range 0x6410 0x6410"), 0x6410, "") == 1);
+	assert(check(ALLOWX("range 0 65535"), 0, "") == 0x10000);
+	/* A neverallowx rule with a range checks the values of the range. */
+	assert(check(ALLOWX("0x6410") NEVER("range 0x6500 0x65ff"), 0x6410,
+		     "") == 1);
+	assert(check(ALLOWX("0x6410") NEVER("range 0x6400 0x6420"), 0, "") ==
+	       NEVERALLOW);
+	/* A macro that is not called is not looked at. */
+	assert(check("(macro m () " ALLOWX(SWAPPED) ")", 0, "") == 0);
+
+	/*
+	 * A range that is the wrong way round is not the empty set: that
+	 * would be a rule that is left out, a neverallowx rule that checks
+	 * nothing, and every value where the range is excluded.
+	 */
+	for (i = 0; i < sizeof(kinds) / sizeof(kinds[0]); i++) {
+		snprintf(rules, sizeof(rules),
+			 "(%s app_t dev_t (ioctl chr_file (" SWAPPED ")))",
+			 kinds[i]);
+		assert(check(rules, 0, "0x6420 0x6400") == INVALID_RANGE);
+		snprintf(rules, sizeof(rules),
+			 "(permissionx swapped (ioctl chr_file (" SWAPPED ")))"
+			 "(%s app_t dev_t swapped)",
+			 kinds[i]);
+		assert(check(rules, 0, "0x6420 0x6400") == INVALID_RANGE);
+	}
+	assert(check("(permissionx unused (ioctl chr_file (" SWAPPED ")))", 0,
+		     "0x6420 0x6400") == INVALID_RANGE);
+	assert(check(ALLOWX("not (" SWAPPED ")"), 0, "0x6420 0x6400") ==
+	       INVALID_RANGE);
+	assert(check(ALLOWX("and (range 0x6400 0x6420) "
+			    "(not (range 0x6410 0x6405))"),
+		     0, "0x6410 0x6405") == INVALID_RANGE);
+	assert(check(ALLOWX("range 65535 0"), 0, "65535 0") == INVALID_RANGE);
+	assert(check("(allowx app_t self (nlmsg netlink_socket "
+		     "(range 0x20 0x10)))",
+		     0, "0x20 0x10") == INVALID_RANGE);
+	assert(check("(booleanif b (true " ALLOWX(SWAPPED) "))", 0,
+		     "0x6420 0x6400") == INVALID_RANGE);
+	assert(check("(macro m () " ALLOWX(SWAPPED) ") (call m)", 0,
+		     "0x6420 0x6400") == INVALID_RANGE);
+
+	puts("cil permissionx range: 15 rejections and 7 controls passed");
+	return 0;
+}
-- 
2.56.1

