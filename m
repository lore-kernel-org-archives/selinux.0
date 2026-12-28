Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492080;
	b=IdgzQBHKOX4ZbU2PYllGEEsArrvoIx/8PsdE30PXxXQ6n01yaiOLoKRtl1ZQjjYEYZF8
	 pEoXLw348/h/Bn5ORkdz70r3jHbbvEBWTqFMGI2FVUYiOMkohuU6TJbWfh4PVqThRnixt
	 j7pb0oj2bh74rrZhWoJVOQ5DY1eh20w0o4h2Xtxjvr1ldTyoLkhAOpd5Wkgq11Nfbvxmh
	 4gEeIVIU1NAt7Mkgtf6ocLotvYkUkH+XeB27btu0MWnaS6o+nXs7cgntAqMc1VhD5eIsG
	 44H3Fu9s/MJg3nmhA4IwMuQuxcnMH0hm7utCD6w6zKofhhKw5QSgETMILU/u60d5HtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fe1u3T9p0ffCQK7uTeIsA5EdbOMP/VFya37QVn97Hig=;
	b=tIjr2KD1JQBIeEqNeMxuYcacksVYZke3AIGOQXZfnNO63cXafEfTOIpYflk07tzcLpgk
	 cG90JU4iIryGKbs+f9UZoTioMFNERnKJZvyv+mC004ipoUbUnlsZeArnuVMoG1ZhV3wiu
	 Q+ytnrLCopuYDXEVACUQ64ASmxTT8S8CTzULE8mi/DNgG3Jz4Xj08mI9QhNJggNcM3Yge
	 1biI1nWGpJa74q/LHE5kLc18nGfvoBcLIiKHx676Khjrujh6qqHqvjzGc6I83gSFvbTut
	 fXc/mL/HrK3KeEGQuO6z2OFSOP2oKkKF7mUQCWMpmrjnewSfTFa8DC5YGPR+8sKQ/Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejs2nOfk;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15AD606A69F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15AD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejs2nOfk
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92489d5040fso49346846d6.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492079; x=1799096879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fe1u3T9p0ffCQK7uTeIsA5EdbOMP/VFya37QVn97Hig=;
        b=ejs2nOfk6urYhfdY3od3KAMPqu8ASeiWavbpZt1vWzfYFJorx2Nqk5ma/+9lT8cO1P
         l+CqkxX377GE1QxIwIRjUiB6NHjoWIDwz9Ms1/ZE/6a7nz1zX1ein96ZAGD6KuzrvWzX
         ixIvfqmygdTFS5RyDrkElT2XQXVX9zz2tvbDbWb5QvRaru06eoQxWmmCfQkquU2VR8tN
         D2Nv01UytJmrLieoDCHzuybY6o0mkXr8k2ovScxex1kDKVggAHUc970Tw1Tyi+bHJB2f
         Tq35/v5G+3t8RpS9N04Z0qI1QM5ANlcQ1v4BlN6yRG/mgNxpdFryzd0YcYi3FwF625uj
         +TxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492079; x=1799096879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fe1u3T9p0ffCQK7uTeIsA5EdbOMP/VFya37QVn97Hig=;
        b=fw8WrBHWkpXwSrGl72/9HnHIYUEStNPoiwoVvdub7cJIK1DPbrncCpaSTLLY5fn6qe
         UVj0Y1VFyJm7+N0hztszjYm++sT4Nbdll7gNc+e+Hia+i1GbyOlaZaHLvvqbVazupeRD
         WnMy88QDy9743cfcS7CVLXKxhZiboTS84PN6dyTzhJaFffLAeuf3I9qfRCwgMDC2SEgx
         DrH53MpnKzOW4ohifqw6LFlei4AWrzPZ2UdL+yXj6yzjvACPVyhCiqD2pGdiWUo2gLJk
         gQU8M2sVpTsgJJ55SxJtHIM1pKfZc8uSN/gHrUlyvyyv3owWGZY0+IxLrLh6OXi7Tcle
         O7rQ==
X-Gm-Message-State: AB4q+uGfQnc7yOZfcoKFIopIBzXOY5kKAO1xUhKRBgrtW8tgJ/d8X0NH
	GRJheKbrt080etxu7aXj4PK7kRS4Jj4aiuthMup7CNigd6bkF7uRUSrTk4FeysCU
X-Gm-Gg: AZFdTZcCPrwonatoRbAJTiYuCDnp7g3nO9HtZgvX5lwhp0Z4oP5WkiZxZVI/W8PZ0zs
	u5o5KjLF+MNWQdkcWEXfFSHS0OgjpH8lIEsbR4aH0aByQaG8GtJklr33YtfJrltPRBwuT3uNWZi
	Rmm55CB93FqrIRJdDIcFmNhJiS4DbOw9E6tzX6CGCT2fj0KEBRcGpnTYISE7EoW13R1+VH54EFO
	GLctWvfVzn9oySEGqh9NgTawWLenWQDOkcuBo0wu+KLZI4L+tneLxlLJSKnvAZ7gc22YB0kcYwI
	Aq3xQvBashRJpV8P5c2BvLuUoAoP6HQOwWugt6tnkMs5KCQBTXqfjSrHqrJekID2GUcrQf3n/jo
	Z20zJNJss7jK7GdtVLVIo84oZ3e7/uW4/UyBmdzQBkJ76sQqHhxyMazlUe4j+lNSl+Yl0Dlt98U
	ub2xJFaIdIW3nuczBnKldsNcIIhc9xmBURszVrzAKWzeh0quqB0m/I8UswSiLlBMgcdDSTyMXmI
	TEn8scbfPPzZYMe3aP9pAO+DIo8Yp7Uo8TvEY7xXhn2iAZrJIh9bR+pf3mk+yR7dcUYImFhOwmZ
	DIC6rB4MRnZfSbQuUFKKDI/Pupo0D8NPZ+rctIN8UGfNi+oJJYkrgDPlj4H8OLnmrbRmt3rl3aP
	xkYt1dGIy9sOaXPDYznyflc0OtS+BigwWteolL33qCmDfmneAlO7PQ5lyY+0LwK53zWC9fmuIEV
	sV2PXthsJX9r9lWAYXc7tCKJK3LKRbzq0HZX1XlI1sO/SuxZA3D86bNTK97CQq++iF7Gx9
X-Received: by 2002:a05:620a:28d3:b0:951:df61:9d27 with SMTP id af79cd13be357-9562c6c9f83mr3817850185a.40.1798492079018;
        Mon, 28 Dec 2026 13:07:59 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 084/423] libsepol: keep the order of genfscon patterns when writing policy.conf
Date: Mon, 28 Dec 2026 16:00:35 -0500
Message-ID: <20261228210648.3758819-84-stephen.smalley.work@gmail.com>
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

With the genfs_seclabel_wildcard policy capability the paths of the
genfscon statements are patterns, and of the entries of one file
system whose patterns have the same length the first that matches a
path gives its label.  checkpolicy keeps such statements in the order
in which they are written.  For a policy built from

    genfscon debugfs "/usb/xhci" system_u:object_r:xhci_debugfs_t
    genfscon debugfs "/usb/?hci" system_u:object_r:usb_debugfs_t

"checkpolicy -b -F" writes the /usb/?hci statement first, because
sepol_kernel_policydb_to_conf() sorts the lines that it writes, and
compiling its output gives, without any diagnostic, a policy in which
/usb/xhci and what is below it are usb_debugfs_t.

Write the statements in the order of the policy when it has the
capability.  The file systems are in the order of their names there,
and the entries of each from the longest pattern to the shortest.

Not changed: without the capability the lines are sorted as before;
the order has no effect there.  "checkpolicy -b -C" writes the
statements sorted, and secilc orders them itself.

Reference: ANT-2026-OQLM4H2L
Reference: ANT-2026-B55Z3PV5
Fixes: c007eb2d1684 ("libsepol: Support genfs_seclabel_wildcard")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/kernel_to_conf.c                 | 11 +++-
 .../test-kernel-to-conf/genfs-wildcard.conf   | 39 +++++++++++++
 libsepol/tests/test-kernel-to-conf.c          | 57 +++++++++++++++++++
 3 files changed, 106 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/policies/test-kernel-to-conf/genfs-wildcard.conf

diff --git a/libsepol/src/kernel_to_conf.c b/libsepol/src/kernel_to_conf.c
index 9a0d06368f15..525b04fef36a 100644
--- a/libsepol/src/kernel_to_conf.c
+++ b/libsepol/src/kernel_to_conf.c
@@ -2843,7 +2843,16 @@ static int write_genfscon_rules_to_conf(FILE *out, struct policydb *pdb)
 		}
 	}
 
-	strs_sort(strs);
+	/*
+	 * With genfs_seclabel_wildcard the paths are patterns, and of the
+	 * entries of a file system whose patterns have the same length the
+	 * first one that matches is used: checkpolicy keeps such statements
+	 * in the order in which they are written, so write them in the order
+	 * of the policy.
+	 */
+	if (!wildcard) {
+		strs_sort(strs);
+	}
 	strs_write_each(strs, out);
 
 exit:
diff --git a/libsepol/tests/policies/test-kernel-to-conf/genfs-wildcard.conf b/libsepol/tests/policies/test-kernel-to-conf/genfs-wildcard.conf
new file mode 100644
index 000000000000..5399d133117d
--- /dev/null
+++ b/libsepol/tests/policies/test-kernel-to-conf/genfs-wildcard.conf
@@ -0,0 +1,39 @@
+class process
+class file
+class dir
+
+sid kernel
+
+class process { transition }
+class file { read }
+class dir { search }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+policycap genfs_seclabel_wildcard;
+
+type sys_isid;
+type wide_t;
+type narrow_t;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types { sys_isid wide_t narrow_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
+
+# Of the patterns of one length the first that matches is used: /usb/xhci
+# and what is below it belong to narrow_t, and so do the directories below
+# /sys/fs.
+genfscon debugfs "/usb/xhci" gen_context(sys_user:sys_role:narrow_t, s0)
+genfscon debugfs "/usb/?hci" gen_context(sys_user:sys_role:wide_t, s0)
+genfscon debugfs "/usb" gen_context(sys_user:sys_role:wide_t, s0)
+
+genfscon proc "/sys/fs" -d gen_context(sys_user:sys_role:narrow_t, s0)
+genfscon proc "/sys/*s" gen_context(sys_user:sys_role:wide_t, s0)
diff --git a/libsepol/tests/test-kernel-to-conf.c b/libsepol/tests/test-kernel-to-conf.c
index 6081f5296faf..f8bea316a805 100644
--- a/libsepol/tests/test-kernel-to-conf.c
+++ b/libsepol/tests/test-kernel-to-conf.c
@@ -198,6 +198,58 @@ static void test_kernel_to_conf_hidden_ocontext(void)
 	policydb_destroy(&again);
 }
 
+/* The entries of a file system in their order, separated by spaces */
+static void genfs_names(const policydb_t *p, const char *fstype, char *names,
+			size_t size)
+{
+	const genfs_t *genfs;
+	const ocontext_t *c;
+
+	names[0] = '\0';
+	for (genfs = p->genfs; genfs; genfs = genfs->next) {
+		if (strcmp(genfs->fstype, fstype) != 0)
+			continue;
+		for (c = genfs->head; c; c = c->next) {
+			if (names[0])
+				strncat(names, " ", size - strlen(names) - 1);
+			strncat(names, c->u.name, size - strlen(names) - 1);
+		}
+	}
+}
+
+/*
+ * With genfs_seclabel_wildcard the first of the patterns of one length that
+ * matches a path is used, and checkpolicy keeps the statements in the order
+ * in which they are written: the policy.conf writer must not reorder them.
+ */
+static void test_kernel_to_conf_genfs_wildcard_order(void)
+{
+	static const char debugfs[] = "/usb/xhci* /usb/?hci* /usb*";
+	static const char proc[] = "/sys/fs* /sys/*s*";
+	policydb_t base, kern, again;
+	char names[128];
+
+	if (test_load_policy(&base, POLICY_BASE, mls, TEST_NAME,
+			     "genfs-wildcard.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+	expand_policy(&base, &kern);
+
+	genfs_names(&kern, "debugfs", names, sizeof(names));
+	CU_ASSERT_STRING_EQUAL(names, debugfs);
+	genfs_names(&kern, "proc", names, sizeof(names));
+	CU_ASSERT_STRING_EQUAL(names, proc);
+
+	roundtrip_policy(&kern, &again);
+
+	genfs_names(&again, "debugfs", names, sizeof(names));
+	CU_ASSERT_STRING_EQUAL(names, debugfs);
+	genfs_names(&again, "proc", names, sizeof(names));
+	CU_ASSERT_STRING_EQUAL(names, proc);
+
+	policydb_destroy(&kern);
+	policydb_destroy(&again);
+}
+
 int kernel_to_conf_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "kernel_to_conf_ocontext_order",
@@ -205,6 +257,11 @@ int kernel_to_conf_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "kernel_to_conf_genfs_wildcard_order",
+				test_kernel_to_conf_genfs_wildcard_order)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "kernel_to_conf_hidden_ocontext",
 				test_kernel_to_conf_hidden_ocontext)) {
 		CU_cleanup_registry();
-- 
2.56.1

