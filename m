Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437748;
	b=gu6MA1XVsX2DKvkqUXtUmiV77hPS6J0yGooztZ7MN90FD1fjBfNwuyMZDLXZ44X4+fZB
	 fJgiVj8AONxJ/fH03AWkL3UQ7WhuD2MDi8VQaC5Vu9GqlWKr+9KfhG0P+tds0mTGQDZle
	 DIEImrvysg+4auXkOt8iyclWK12PQHdlUjfkCYwPESWCfRQZkxbFH602pucm3UoZ0zfou
	 TKueWlWWV/AhNKDZ+ZtLo29yBV20eUp66W+HeEJUmHgfAGFX1jPmWXw4MsdbQOIlxk2aK
	 evWmBX2VheqOG78XdH/yH863y4O/6druIQ7CPom7ROOkc9vGgzvblClslJdHXXrpgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4vdFSqnePPBkZGaDoLpCdm9RazWMTDGtdFpfpVfUQdo=;
	b=OMzqsPTT4icy7w5YMcCuP+XZ/7oANzgl2QkKm4Go01ZK+J3hKv9bLAk98lH8wHKp4Z3o
	 XTa3dv+Kq/6CanP8TNuqvC7qSyRMblo4ChvSqMr42zbvWNDXLy58sI4UEIaCO9tnurE4Q
	 WDC/0K+iftACHVe1Pcdgh4kzz7llJAmXC+A5RJ8qRuBOb6kZi7jSsQdR8mP6PFX1kJozl
	 X2djfhFKDf4HL+wIt7mIv/6gpU1kOLoROSoTIWzW+mYtFBLf6MSqquIMWtyhg9rhOczye
	 UxmDohEDC3zkHi5FQae34OHxT6sk5Fuu5DgMRFu9imgXM+4SuwGg9d+dnSDJASpwH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDaRWhUC;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028D1606A327
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDaRWhUC
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921cf98f9e4so11666396d6.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437747; x=1798042547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vdFSqnePPBkZGaDoLpCdm9RazWMTDGtdFpfpVfUQdo=;
        b=LDaRWhUCws79jbQArNNhM9dNNKamOi49WRlAbdXqOwelMMtiyLkn3syo3z4FYQfKEp
         D5lqT2sN/A31ls+jXj5tJDg/PxeAESsY2YZ7V0JMOfhH72YhGikbTaEgTyjxnN0556S1
         GonX4NxUChv06lfWG3o5EOWXmQsFl6WY4nq5QXMFNWFZRUuv54xaO2JfYTBlkbpaUcEW
         OQYyJPZp9UWrqDurUJ6hdNNydgsrtRnbJDMwoxJLYpx1f24IN1GdaAprmfsdy0+ZmDNU
         Bvcr5l0mhpMlsGmMPSmFzu1hMIfJL7CcR40lVqiPDyKztTg3/lpgPINmDWDimHxDh7PH
         U9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437747; x=1798042547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vdFSqnePPBkZGaDoLpCdm9RazWMTDGtdFpfpVfUQdo=;
        b=0lqFjNs7W33//RnVkYq20rQcNnyHptB/DJwM3OuZEeOblcu2+uZAc6mAW8o59UO2Vh
         eSf27a3CPW8NVn2OSyivjQnCt79F/u4U+4SVZK8LBf4gHb4Xuwuh8OOUNm6QNOJpDVzP
         S7yvEVKGYXA3/k1Qlj0rHZX8B6ZZRQArKy9PLpSD8+bDw+jZtpHL9KcET+hWv7qAmMLc
         OBLBUdvWulMAmb1QfUsBAX01ILsDMSCZh9hVZJnwH43YI/YJhnHnwd1orJeLr/YtG/c6
         L66yHzfA3RvvuoDig3JlNbgcQgsMw5jil5w/GkuCcTC/sGcODqJ+YgrWkcfBqSVF4Eky
         uIcA==
X-Gm-Message-State: AB4q+uFNbCt51+xoZn8dRi59/qJrbIPXLIsf7EHAMcgBVbomURZgF8UI
	YNG7cJQJGrELhBHhIRDncenVRKz1S5kp7bl3WZbfCLaCZZhX+fsni5/buYm7T01S
X-Gm-Gg: AZFdTZfZHm7hDR3B7mwko4dLlF/C95QoZT2f3UPO5NcypejpH4f8KjAukeBONCeok6Z
	uLzkshLP3UBEb9HvxcDmAP13mS3Wr4jzysb+T4dgxpamqQYW6JpKw3NomQ6lCHq1Q9W1v5YCeux
	t2NJlZgkBSwXuQqXq1NX57EtiYL6rhL9Y/0FAEWH8LH7vDR7tX21WfOiFAzJkI3FLPoEE2O4j06
	GAviKVevT6SYYsCw9zVV0Xl1Gh4pU2i+u54jsrvxVQkdCRpuyaBeRK5vMmQ43LHF8+IjwKnmUsO
	jNHP1waJUY/BH00PKgh94hgvrUDGJ5hNvxwHHzLmsjHIjCfdRS+ZGNsx3c9owVdY56Aq3/UrOwb
	p6c7GHKT24D+77eA7JTno2SJN5UTUM7WHzZv7iMGM23J55L1jfVI3QxjHz21jgTQ6GYVgFuhLr6
	vgGRnwC6SRdcYwIOxd9Bue5ZZib8LZLFAumHKQBq7FMduBtBdlfZn4kMVsWB2e0FHE7/Wk8UH+F
	HAmWrKMPxD1TuSSOC3nlrtcl7Jd0cTwJYVwjjw5dr6Y2hro7FzHnR4YT3LlCZ4n+3wWIS/fz+n2
	h3Byfzf0G5IiIIjjqllk+jlR52mnNnc0sU8XmvmPMXJ2ENzdXmLHBvYzVzU0t1Mem06oUVCEe6X
	Xg1z3REyGzZq6Ctw9Ls0oYtSBQ/xoTFrsZb7ka2HA2QNMFbK2Q3hDW/qfkEb7muRbpGipoKHKH3
	bV+HhJgAyxmx3xJqwc3WYFIOtfoAe8Y/27RywZ5wAL5dBaYMQxsppqvgxYFtuj2mDPsNfCIjv6+
	6dZspo5lE09JhvCVQ==
X-Received: by 2002:a05:6214:dc7:b0:923:f861:400d with SMTP id 6a1803df08f44-924486de59dmr7592016d6.28.1797437746776;
        Wed, 16 Dec 2026 08:15:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 31/34] checkpolicy: reject an allowxperm rule with no extended permissions
Date: Wed, 16 Dec 2026 11:15:06 -0500
Message-ID: <20261216161510.920406-31-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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
index d2e0bd81c339..f447853d7059 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2239,7 +2239,8 @@ error:
 	return -1;
 }
 
-static int avrule_xperm_ranges(struct av_xperm_range_list **rangelist)
+static int avrule_xperm_ranges(const avrule_t *avrule_template,
+			       struct av_xperm_range_list **rangelist)
 {
 	struct av_xperm_range_list *rangehead;
 	uint8_t omit;
@@ -2261,6 +2262,16 @@ static int avrule_xperm_ranges(struct av_xperm_range_list **rangelist)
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
@@ -2651,7 +2662,7 @@ static int define_te_avtab_ioctl(const avrule_t *avrule_template,
 	unsigned int i;
 
 	/* organize ioctl ranges */
-	if (avrule_xperm_ranges(&rangelist))
+	if (avrule_xperm_ranges(avrule_template, &rangelist))
 		return -1;
 
 	/* create rule for ioctl driver types that are entirely enabled */
@@ -2738,7 +2749,7 @@ static int define_te_avtab_netlink(const avrule_t *avrule_template,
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

