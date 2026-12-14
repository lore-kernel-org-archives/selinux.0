Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276847;
	b=z8Hl9WhizpjFrFMXkjc+RXcyNlkarbR38znv/6zHMwuby4OS0Uj/tCyQrPyIGNcyiVfH
	 gxPQIx+0CHPSBKu7ccClJgq5kLLtONld4PfUC1XVh3dFPWLEEijN9tN2vDdqbaQRUYFlm
	 xaoI+cAwHA3dLQPcXiIKo6nHc7gOWvCoozdccv2hCvnOcsvCn5oOT/emR50FQU2/9Dz90
	 rrWCWc+siCAPadWngqfDz1a8T4JNTZ+y42t7VYdYpKSTkIBdzY0Lj3s2og637FFLclLqD
	 N8QVCaFNSayD2XML5IQ/5nEGT5PffGEDVh/EdKucQ4EIqs+dF9SqHIlbvd3w6CKxetA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W9wHnvo6yAu086gvNRU707MfIilurpdekYKqZ2KLBcw=;
	b=p3cIYAhEITKY+KV+mS/MjTQYOdDaTOkzT+3qqGQhfPqfyC21Cvco+GZIycqZsQppan6E
	 aenfGB1ZZu5T3c8KXMpcvb11ug3/Z8Pj/uuInQe0p1GMgLJ4L9tI/y9NRIpB8vnVz9nlH
	 C3DUDPbhI9x5pgjI1YNxnU1LSnF4ss439M7Qu3XprnT+B8xN7reeQqRumwtfGn2HueGD5
	 2sPu7w6NL94zrAkZv6M2MVsfrW8+0vwwG8O2eTDvo+9ZXQtGSvZitHg7kEvRBE9K5bzas
	 DJ7LpI2mZadoLVPrBaJJnCXLlgbGZgYSvgmiSEWsEG0z3FnLQs4asTafImuLxLgDBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZTaI6pe;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2790D606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2790D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZTaI6pe
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560203069c7so15532941cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276846; x=1797881646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9wHnvo6yAu086gvNRU707MfIilurpdekYKqZ2KLBcw=;
        b=OZTaI6pernvWFxvRSgzcGQiwb1Qa3TEItTCLO46vYs2DCf7PSsVd4JGLrXCCv74Tum
         YzodGVQ6OhMt6IcxGa7CXghr8wpKEhhnmZWqk0TLHi/O3quLmwoFrdjD7vaRp0nItY27
         47pX+cyCgA/cv9B2JAG6Ts9Phu2r4JB1GzlqObGq2ElnBp+AGbytbxKAg8R1auxQB/T3
         9lf5ofevO1Jbjk6+CISIyi/hksXRC+cj2l+/QbFweuRF+HeD6fxHDe9mL5HuTv7wO1eB
         5zco+tiQ/O1zga3fQRVBM7eozthXR6XiMSz6DAk5MipAJFpxw5Fx25lGnmstWvA6/WLg
         fgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276846; x=1797881646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W9wHnvo6yAu086gvNRU707MfIilurpdekYKqZ2KLBcw=;
        b=cK9dL47/1aIvUYOoD5g0+0cdEzl3KMQu+JAxHacj4Esjj2yK7iy22Bsi8qQ6FxIoJO
         QjQqbhnX/auHKeDMVs0I80J99Q4WwoD9O+yTpnBO3p1gt4iVcorbsw8N3wMVnkCm4klK
         Wmjm4cPoEsvECPJLR3bpR/QeMrYbn591BShdVLG4NIWXa0P6k2Wbb1Gm+iwAEoeDF+QX
         joGvwoonpNuSnUKAb1/XbZmVq+kuwyiiZeowGQE2Z0wQOTfQ26jinQvYNsOGrDlPuNqG
         5/FIPqgiUAibJ4s+7YB2guh+9w7+vHvnY0+j5U4fPcSEcfBtCsDLmojxvf5xOKxZRTzv
         rXwQ==
X-Gm-Message-State: APuU4Z8iy/6/ScIkzJbxr0LJb7B8958vdHnOhDY04M0RQiU3h35JfhU9
	Pr5lAsPKngCLwrwE1qW2gpIkMTNW/eKaFVMYWF8C+M/Pc+iFtRlsL6a9L8wUIBql
X-Gm-Gg: AZFdTZfX+nkC1R0h93ghJ/lBFjKDy3UvCwc0p71ThawfbUJAb+RCm8VEImwRB1eco1N
	IPeJ8sTB758hoxewYJxSYKRywycFPBNkBk5XUwoMvuCuJKBJw7G/9ao9FAzDdq0LrSJkgCeIu3b
	4El3psOQyyyGb86wmxj52iZ8OaAhfB41l/H0p6+y2bIEAZs98klN2S25c+AStNlS9DVq/BpbPpe
	Mg+VFLoBedep1NYNecXKJkVI4vMZSJkyFRIVWaTH/7zhFvJ4WyBJ6BdtxPAraGgMGM/P4CSFh19
	FDmb86czlbjrMdok8NH7dnD/8t1X++4L8SLvCxfk+zBkcHn07w79EZmwYKVRCVdAXb6lc4v7Mk0
	2Q4JiA0OCcPVQ/k8Fv9LuTs+E7hYzB4abNKPQWIGvI47RlFewwqARAG27gSskAa+VYKf/wpOKED
	IwGKn6nraglvgBn9MCqNjHSLNrUptFBeeX5FbPmRyBZ6EYkcnuw4BAUXlhVGKELmLi+i4wa0j+z
	byACTkI5CwCWglI65s3dwwC21Xg5TJZ2oHW5+MiHAi9cfbLQOw4H/6kmQvLdSfhlwFVj4FfeW/F
	K7uOkriQpAwZ9oz2hTn1Ugaa01HYo8AIBYDKgwyCe2F5wHFrk8HZJkJPOkbUwvyUTAMpDwRwhAO
	zK7GaAeX7vDMZk296m3VzRQwKeUaETL8c+xZipWTVuW82/i4FNsjVwXLm7iZMM7i5CUp33VZv1X
	/aaU5Pp2EMJGsCY/3DN4KYPTFIYNsmgHvaMHDaXaPUiPgUeshfS7aOj3xDrYaoCZ7aLOz2
X-Received: by 2002:ac8:5a4e:0:b0:560:21d5:72b8 with SMTP id d75a77b69052e-56021d57c20mr79399451cf.3.1797276846158;
        Mon, 14 Dec 2026 11:34:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 29/33] checkpolicy: reject an allowxperm rule with no extended permissions
Date: Mon, 14 Dec 2026 14:32:48 -0500
Message-ID: <20261214193253.234257-29-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

checkpolicy and checkmodule drop an allowxperm rule whose set of
extended permissions is empty, e.g.

    allowxperm app_t dev_t:chr_file ioctl ~{ 0x0-0xffff };

because avrule_xperm_ranges() finds no range to add a rule for. The
result is a policy without the rule, in which every ioctl is allowed,
the opposite of what an empty allowlist means. CIL had the same
problem.

Fail in avrule_xperm_ranges(), which computes the complement and is
shared by ioctl and nlmsg rules, conditional or not, if no range is
left for an allowxperm rule. It gets the rule template as a parameter
for that. Empty auditallowxperm, dontauditxperm and neverallowxperm
rules stay valid.

Add test_empty_allowxperm.sh to "make -C checkpolicy test".

Reference: ANT-2026-Q1ORRWHW
Fixes: 54fc5a5328a5 ("checkpolicy: fix xperm complement at range boundaries")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                       |  1 +
 checkpolicy/policy_define.c                | 17 ++++--
 checkpolicy/tests/test_empty_allowxperm.sh | 63 ++++++++++++++++++++++
 3 files changed, 78 insertions(+), 3 deletions(-)
 create mode 100644 checkpolicy/tests/test_empty_allowxperm.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index c26081ded1df..bf31faeae92b 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -63,6 +63,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_neverallow_notself.sh
 	sh ./tests/test_empty_complement.sh
 	sh ./tests/test_permissive_optional.sh
+	sh ./tests/test_empty_allowxperm.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 023e51bfdae6..5d97c37d95bd 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2237,7 +2237,8 @@ error:
 	return -1;
 }
 
-static int avrule_xperm_ranges(struct av_xperm_range_list **rangelist)
+static int avrule_xperm_ranges(const avrule_t *avrule_template,
+			       struct av_xperm_range_list **rangelist)
 {
 	struct av_xperm_range_list *rangehead;
 	uint8_t omit;
@@ -2259,6 +2260,16 @@ static int avrule_xperm_ranges(struct av_xperm_range_list **rangelist)
 		if (avrule_omit_xperms(&rangehead))
 			return -1;
 	}
+	/*
+	 * Extended permissions are only filtered where an allowxperm rule
+	 * exists. Without any left no rule would be generated, which allows
+	 * all of them instead of none.
+	 */
+	if (rangehead == NULL &&
+	    avrule_template->specified == AVRULE_XPERMS_ALLOWED) {
+		yyerror("no extended permissions in allowxperm rule");
+		return -1;
+	}
 
 	*rangelist = rangehead;
 	return 0;
@@ -2649,7 +2660,7 @@ static int define_te_avtab_ioctl(const avrule_t *avrule_template,
 	unsigned int i;
 
 	/* organize ioctl ranges */
-	if (avrule_xperm_ranges(&rangelist))
+	if (avrule_xperm_ranges(avrule_template, &rangelist))
 		return -1;
 
 	/* create rule for ioctl driver types that are entirely enabled */
@@ -2736,7 +2747,7 @@ static int define_te_avtab_netlink(const avrule_t *avrule_template,
 	unsigned int i;
 
 	/* organize ranges */
-	if (avrule_xperm_ranges(&rangelist))
+	if (avrule_xperm_ranges(avrule_template, &rangelist))
 		return -1;
 
 	/* flag driver codes that are partially enabled */
diff --git a/checkpolicy/tests/test_empty_allowxperm.sh b/checkpolicy/tests/test_empty_allowxperm.sh
new file mode 100644
index 000000000000..267732f026d5
--- /dev/null
+++ b/checkpolicy/tests/test_empty_allowxperm.sh
@@ -0,0 +1,63 @@
+#!/bin/sh
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/empty-allowxperm.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+# A policy that allows test_t every ioctl and every nlmsg on itself, plus
+# the given rule.
+write_policy() {
+    printf '%s\n' 'class file' 'class netlink_socket' 'sid kernel' \
+        'class file { read ioctl }' 'class netlink_socket { nlmsg }' \
+        'bool b true;' 'type test_t;' 'allow test_t self:file { read ioctl };' \
+        'allow test_t self:netlink_socket nlmsg;' "$1" 'role test_r;' \
+        'role test_r types test_t;' 'user system_u roles test_r;' \
+        'sid kernel system_u:test_r:test_t' > "$OUTDIR/policy.conf"
+}
+
+# The rule compiles and the policy has the given number of allowxperm rules.
+accepted() {
+    write_policy "$2"
+    "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf"
+    "$CHECKPOLICY" -b -F -o "$OUTDIR/roundtrip.conf" "$OUTDIR/policy.bin"
+    count=$(grep -c '^ *allowxperm ' "$OUTDIR/roundtrip.conf" || :)
+    if [ "$count" -ne "$1" ]; then
+        printf 'FAIL: %s allowxperm rules instead of %s from: %s\n' \
+            "$count" "$1" "$2" >&2
+        exit 1
+    fi
+}
+
+# The rule is an error, because leaving it out would allow everything.
+rejected() {
+    write_policy "$1"
+    if "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" \
+        > "$OUTDIR/output" 2>&1; then
+        printf 'FAIL: compiled without error: %s\n' "$1" >&2
+        exit 1
+    fi
+    if ! grep -q 'no extended permissions in allowxperm rule' \
+        "$OUTDIR/output"; then
+        printf 'FAIL: rejected for another reason: %s\n' "$1" >&2
+        cat "$OUTDIR/output" >&2
+        exit 1
+    fi
+}
+
+accepted 0 ''
+accepted 1 'allowxperm test_t self:file ioctl ~{ 0x0-0x641f 0x6421-0xffff };'
+accepted 1 'allowxperm test_t self:netlink_socket nlmsg ~{ 0x1-0xffff };'
+accepted 1 'if (b) { allowxperm test_t self:file ioctl ~{ 0x1-0xffff }; }'
+
+rejected 'allowxperm test_t self:file ioctl ~{ 0x0-0xffff };'
+rejected 'allowxperm test_t self:file ioctl ~{ 0x0-0x6420 0x6421-0xffff };'
+rejected 'allowxperm test_t self:netlink_socket nlmsg ~{ 0x0-0xffff };'
+rejected 'if (b) { allowxperm test_t self:file ioctl ~{ 0x0-0xffff }; }'
+
+accepted 0 'auditallowxperm test_t self:file ioctl ~{ 0x0-0xffff };'
+accepted 0 'dontauditxperm test_t self:file ioctl ~{ 0x0-0xffff };'
+accepted 0 'neverallowxperm test_t self:file ioctl ~{ 0x0-0xffff };'
+
+printf '%s\n' 'empty allowxperm: 4 rejections and 7 controls passed'
-- 
2.56.1

