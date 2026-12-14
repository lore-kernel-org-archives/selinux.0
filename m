Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275875;
	b=v7F0GkQk6cZaSmFRG1lKtxn0BKTmVhhd6f5iuFvCjlYvyXW+pSLeqYB0jHilfsLoP7or
	 5EOeLR4SJYnb8kCQ8emyIW9mWQ9P1dsHj2lHsCV2d+aJLAyDTQg69EKOPiGple3aOXoz3
	 gDXrQ8/XMLQbh1Pdl8lFBZy2inKRkXp8yg2VFf/LSPorPAiP+li3FqTq4Oc6+XU9ZrQsZ
	 hl3Bnc0iZsvy/KW3H/NPv2d1xXPW7tGqvWaBnOGrTH5adlUs1duKx628cbSMstXCJ1GsX
	 Sk0YQF/aMPESdjN2tF/0VPPA76WM+QvlLY879rQazjvLjfV29/lYotf5vS+UKKBpPWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W9wHnvo6yAu086gvNRU707MfIilurpdekYKqZ2KLBcw=;
	b=VRkZfYx6otSoNZ3XEKHeSsTOskZj9Zn7gKDvmglo6fVtZI7ql2trTqpTvXkzJfrcHikE
	 c5YCFCsO2g2sbHBztJ8uxvpZGNZ17AXdA2EY7hQNHf8iTDTw4hTl7xC8NFrM3piGEVV4i
	 CT9rDGIkzYOP05Zddcx5sR8FdGD4oMcnCAxYiYOVNPo0e7tthpRe28l8DFT/R0PpMiAve
	 TCwJT8Po7eV6c7cjY1/EWkRD9hWCpnRazyyad6SSlKVe8Cl9GQVz+t/MnF5a1+H/Rvh2o
	 rKhPLOZnRSQRbPaGH9uYOBcd8Bd+39JTpNZP7lC0p5Pa2/hfkW9rKCl9L/hbFq3wLsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lISIVWPm;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375C4606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lISIVWPm
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55eba406428so20106361cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275874; x=1797880674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9wHnvo6yAu086gvNRU707MfIilurpdekYKqZ2KLBcw=;
        b=lISIVWPmP+5uG+KZWLFlHp669UTqIF890wtb0CtFsl8Ik7PqJSJchaJytIKGTPE3mH
         PpihXPTH5D6I69eampSp30MGhdhNNUAdoLIJU3F9X/TNH7MOkCSnL+mGpe0so145Ir/d
         BvaWsEgSiqK1RCBuB84Zbc3b5kJf+NkXFIIOCgudEpHNr/JhPMGpj/wqE2Y/IYaswWRi
         Mv11oiAyixAx+11f8kvkMEXKDKjCdNwKKjIxUkZ4VAYUwsAIqy41xtMzuf3EW4bP9HXg
         Ajk7g+WzUKYEkRY3VRRT2xgPdz2rGVkGMB6F1weDAxRTfS6RwcwPiRth23RjMVJuznPh
         c/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275874; x=1797880674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W9wHnvo6yAu086gvNRU707MfIilurpdekYKqZ2KLBcw=;
        b=xp5dQIEyPjg7zm9u3L0ALQFtI6z/qHDKADv+PB82iOzkbhlrolCTf/XSMqQqGvFu6q
         vsOfaXsLB3ebphJBvzE++SAfugzoy+d1G9K/cP2/MwQ/pCsLbrVqAhiy7Rzj0KOdZTMY
         4SyN8jhYihYa9oc0lRd73JUOdh7NSfSINuSZ91QoqKHDokh38YkDq13dAOeM+6m1kF4f
         6byrOG3dFEmTsb3rOu3ZqEc8fZ9VqnovqrnPdRhJrO1od5PTWvPKTVJDn2/M2A7tRI9k
         klN1lpMuPVYgze/hl8s6z+/Xbrl7PAdDtjTTaZEf8cwKEudt8YUaRp3ur+6QibFJxpCF
         GAHQ==
X-Gm-Message-State: APuU4Z+50ec3JeVrHsN9Kyh3i9icwGXnJIAm/8pSM00gZ41FykRqBJHD
	JbTXkufl6C6RigwkIxqgmAS1bxpy9EDL+wRwN/YV6cSGCHHDgHCm7EqEL0IQX0oE
X-Gm-Gg: AZFdTZcgDRwIRna7j8XYwe1saxg1lEMnsVflkMkDZg4jpXVTbxZStZzBgfud8zhiKDU
	8NUoTyALfcHdWTB1hSH/VQ39aynD/UR83UyKQxAsmTLIWrepU9XDGjOexw65/xy9IbiLoZgOnCg
	pkF9Z+4Bph/bxuKYfv9Q0uFcKHuFQiiX3MdFtSN6gTLJlQ7vZqAWTqaL+jLa6nWbkk05Th6Ykim
	avGimEPMXl/tgn2AFfgjSG+zmljB7xkOBbCJnzxQs+65PuvI1ucsJ1qDZh1JZbjdBR4BWbtXai0
	WkDoc0hBa4n7mDx3VbbbBrmU+ar0Ug4XkISyMwjwjZkVTJhPkIBO+cNAvLULjdSBD00WU0fKiGn
	T4Yf9Tv489gtMuabRKTNR9621tZet+Um+xD0WqCRnpBhEAbAttPX3dKWXJjh1TmvA0IjETh/TuC
	29lybV6Q5ZDew6jFDBexdEPkwSjVvfF+sievrLgMivrY+BDNRan5JR0I5Cf/K6HizFVIivSx49a
	Jn0WBSUKqJeApz2inS5OgBgUeD0XZ9q1byfWnzIBuXA3PQeTooEAwE3rNT6kMg4Hht6Oh7b3sz0
	5/K9yhcO+kCU6nvk+XXB3gW1Fspcx0Vp0BhEYXapSM4HdIKOhB0HIe15O4zX/v61u3k/qUtiv5M
	sIWrQGJm9cjd/ODF9n8PY6+z3RInFRyFdDJXt/isBVEG5RaZ4MjwTVJiy/ziB9102/K/5jJF/0P
	RFDWTHHByxOlzfkuIQ4nfcxgIXOS32N8nA72K38h+Dl1eQLnp6xWI9XmZGFj5exEpnL8nn4qA79
	oQCQuX54aFp+F+FFg==
X-Received: by 2002:ac8:5713:0:b0:560:2a21:b90d with SMTP id d75a77b69052e-5602a21bafdmr32700161cf.30.1797275874065;
        Mon, 14 Dec 2026 11:17:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 29/33] checkpolicy: reject an allowxperm rule with no extended permissions
Date: Mon, 14 Dec 2026 14:16:57 -0500
Message-ID: <20261214191702.217800-29-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

