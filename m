Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365419;
	b=oi10TXPROvzdyO8NEi4CqdykxEMqFhOoeTa3RVhJzyCt8Zmh08NSJMtbx9IXmi/LTU+9
	 aSFwKg3S43ASm46eOWKV8jxSm/49RvJosDYq/HE4BlJEkxEqRRQ0aERCdqWbU+m7oqubg
	 cGReUdlr4avusvoUBB/6e2DKTtJZKBo04T4K11sc9ZBQWj7Xu3m+uOcjRaLJn60N2sEw6
	 FmJrV7RuylDzJaLRwTKIUn+na0MPROCCxR20MGvQIdy/wYGoFJTKtLKyQiaFA10skB62A
	 iilaMZA4TjBu4CQeUVsKxZbjyGXv7qqXi89MqRhfO8FmecL5liTX3LODhJHbWvDD9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4vdFSqnePPBkZGaDoLpCdm9RazWMTDGtdFpfpVfUQdo=;
	b=S7tb13G1pixdAVXlaK/zrr77D4vv8Ow7M5X+DskYBR0Q121Nk2VD/wrk/7G77Anmx8W1
	 PMxJ3kzutZtXzBcAHqZz3dOX5Frv5PnHqKCEEhlnIrAu5+f6kZ1hu20z+sYgOPOulATJe
	 CKxZexO9sVm68oRyjhVHUEef0MPfPkvIqLzUrhKq8K8ieLUWKuYOs5GU5jctsEW/TuPy7
	 UOLjP+buNSXLQce1IGJpAtCIAEIPHJdFXCfMk1OANtdwAZZ7zkenvBgvdai99IborqtjV
	 lCx+RvCPvFoTazpv6Rput1zlPKy0pxM4rz9atEFN90UEYkXsXvYgI2iwEtM3ysa22UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Se5LMtY+;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D979606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D979606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Se5LMtY+
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94a7badcc59so103508485a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365418; x=1797970218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vdFSqnePPBkZGaDoLpCdm9RazWMTDGtdFpfpVfUQdo=;
        b=Se5LMtY+6Y6mCf8Re0oNRH4fIcqALjFazth4WTmtRirZiv+mCVZ6qPp+kxECb4dm5V
         +bpP03XkCXJkwee8C2Y7JY2qMMNi3uPsuIreXjzu+NFsD8TLCt7kSZIDQmtKsu2xWCR7
         3JwHxw6P5/rkUbJkwk40NmMAgh9JBYzWf314nL4D6bwelBn8+Vq5ZbdKTOrvAtZIOYZo
         OK6PnboWlHcJZ/3yR4Ea12Ixg0GX7Fw3LBRn3UBF4qR64Kw7i4/4tYXKWwkNUerkiSmx
         aoBbgoEEOKNKP3wGxS4zU1fLzLMrg7tZyatmcA7whNcSHqLEb80gfctAy3Xr1HXJuURw
         KCcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365418; x=1797970218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vdFSqnePPBkZGaDoLpCdm9RazWMTDGtdFpfpVfUQdo=;
        b=YEkJ7e57aslCtsKaz2LI5js/qInb21HyZirwwkcWF91e8wyvpSdmDufDkVFyAaA7i2
         sjQjiqjBfRfzgAlgw9I8FWRfm3RdTpprA2Eyu8Om7ZdrV2kvFDTuAY1W7RK7nRCIUvXQ
         ghylakPHCi9SXoqNUGCqWcX4F1Lit+DzU8pK9I5jU65BN/baXWKZmVrVMNefOap9xCVx
         T9dpuGQyS4SZi2YgUK/EEUBxdBiLOsBVRCYl6m7uYEtU2orh0X8krw3ZNSVPMszGbcz+
         fghmz33nf+YcBl10mOebVi3S1kGEZHu8rJ1c3+j+8/KvdzmlySF+gEpceTMVXg+T0yr/
         c2WQ==
X-Gm-Message-State: AB4q+uFdeuQgyl1MbrUFU5PD1hAab3bj3i6MoH87q46kRfNqmZuYYaiw
	KCH+KArXY6DvgWInbvYb8htTXGPggm8HJumrtMMyCK79ks4gx8X1JbtrFToZlp8u
X-Gm-Gg: AZFdTZd/fxu5WcGI1Bq4r9YuVIRH9MoAy2gbHBI8n+xnIRy3chdgfJmf8vIeWm+g1Vq
	wAaZV4h9jSCqHOwLgE5b2/iI6PVP4fAxPIjwBa6wKiaRuxSDEd2vhhcdRjPR0C2oyNNy0GyZO/f
	9VTlYruqFXZYJABU10Lq28S/rvm6DziJjyUVDwvt60tT6wjgiIlWhd8+IPeTx/rmfjVfMQ22FDm
	vHySG6jZjB21Bc1vwqZ+DxbX+FkyaO9DYYo+arfhOhegERLo6ZvZBLD5vhi2rCONTWrHj+31B2z
	kABfzV2aqdj6MjiWcfuLNo8Tmt5egNo+3pEG7HZCwDTw+vMI1ygJqO3RJdg9h/X+Uz1g43t+uP0
	V1+tcl31ULH7EDTivaDC2fIuRI7B2IVO2nI2/3ioJqazQZBMprrL/C5zk8vGPiWzkNvVRw8RY5Y
	OWPB4pP6JPl3lZUgXmtc+XfeYvCYsfMHbJeLd9Tr5Qbe7kRZdQMd30k+xscQmYyjayht5crjyyO
	99cGlf9BlzjeCe5mXMuOHACqHY/YjGtPo9IiHSgb042eiHtO7kFlPkJkSJRj2sHa0Uusv3oPKpn
	tPNX1z675jZw0xxCv+IWccR95dXW9FuGr5cllr18JbWMS2veS6QgdI+0Fn8dWjg80sNICuW9ViQ
	HFAfIn0j/KPkp8xDJFNHAR2LDlqrM3SBuAIHRNre3G7EnTVUR36THtkzA2CKIeoeFGCdBaDzp3R
	1ab39uTHOO889jmpL2wZ2LHHcLjPhdoUoYMzf3kDi73eWqx/a7nvtnzXLI09Nv1AK856gr
X-Received: by 2002:a05:620a:2a0c:b0:93f:633b:ee1f with SMTP id af79cd13be357-94d487a025fmr49602285a.28.1797365418085;
        Tue, 15 Dec 2026 12:10:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 38/42] checkpolicy: reject an allowxperm rule with no extended permissions
Date: Tue, 15 Dec 2026 15:09:33 -0500
Message-ID: <20261215200938.397364-38-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

