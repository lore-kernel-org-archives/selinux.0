Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492081;
	b=cx5gPUUURojTNdgHmkMHqkJvJYDZNH+SOIL6d1jU/mnVYe2YNBVC4ib4BCvK5ID0IWE4
	 huYli/wnn8+qfrWUduFrBcATE+waRzy+BN0CBvYOdP74SFMyf10enQbGdqqoQ/PVmygxs
	 KMfydi+TavfO3eXwwpmQhRJsJCYVe6pj22ztXh25IjWs/KsrZ5gMhqeGf2EVfLfi1JlIn
	 Yw1xFlO5UIYS0/K1L0ZnNdbyAfDqWcPILYdZX2EANkvO4oPezeKgt4VYGrb2anNhl9GwG
	 k8Y/hAYMxiHgvkQh8G7UN3gkUw4lUqiedaxBo3UPTciHT+r0e7pIBLbNjEa72ZNS2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4VpTjnbVHd7NTVC9CseURSKiqHw2mHUmqN1jn26O2Ww=;
	b=Q52H/gS41hzTT0ouu/XtZsoyyGKENYUuZHUg0ovaHIdt+KQkZtlGpEfGpDUkzvJ/mIlh
	 fRPk3MRQ1Ek0bnijLSeb/WdNWblLNf9d+Qu2f161a01sqB/mXIh9TJfrTzl0htdtnrw3G
	 5gfmHRMV6sf8j3shf6fOwnKIyGDBfepogoVcgLmTNb0FStY0gqAVjm1EzJOrDg4GTVsLP
	 lKpmKJ8ZhfD9OMuegbgGkk6FvgpW6gGQ8BIcyca2VYKFZ6QtzOwaZHY+Vc/2NjOs3IOem
	 u6ic4gZV93SypPJI0xXKWLC/LXhqNwv3eRU//4XAmloOHI/xi5x/vxLibyhOk0vW+3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhZtp4Mp;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351F9606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351F9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhZtp4Mp
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-953020da262so852515585a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492080; x=1799096880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VpTjnbVHd7NTVC9CseURSKiqHw2mHUmqN1jn26O2Ww=;
        b=OhZtp4MpPJ2lsft4t6of1Yd3k+1xQCSbSuf5uJV6Qj5H3gMI7sFoG3dyxT59zqHzjj
         J1e4VuukOvsDEmzM+zDhfG0qn69WQ4cdGvEck4wpUWSZ49KaE9PmOeBRHq2buVdwznar
         0jFjXDjUPsFASI8aCsFR8N+CjUuCeU+ekQDyGxsRQ9eIgYV11wXgK2AHj4xR0iIb2+YZ
         /1xB61rgQsfqt/KWAlStoRn1H0FLcKzSdcjuug3M+Rhyz0/d+gELy/Oi678BTyJGEq56
         zRCnQFrfkTXzRjmA/8ZP8MzdyaS6PCjtBsK3S4/hacNOH5p1v05qvTosYkBG79bwvqx7
         pYsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492080; x=1799096880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4VpTjnbVHd7NTVC9CseURSKiqHw2mHUmqN1jn26O2Ww=;
        b=D4vWDaDxnv7FVv5/SwwgZYUwhNDCKzgrwIm7mT27OH4P2ajbNhAVH8cu9XTNdMwFj2
         pAG5on7vopdEjRNVa1G8SZ/gbSrUfMi1QdwkvbtnpdsdpeogGuFsClXDHAV66UvmK9G8
         1mtEvBk/Gk9uti7v34hwMJnISFKEHTU0o70EigfJrBDww7vGaeWhi4RCAzukTcWfTByu
         BRQb5+vL/VupcDFtn9cT/HkmJX9+0z7xhSmjufULCrqD1vZ1acFFH3yMZQiW2TN3LzYD
         djsaXaFe2epdRUAysjKqPX6gj4pcsJ4SUibMMxc7yK3/zwot8obfwooWTlLpEH84QVNA
         CAyQ==
X-Gm-Message-State: AB4q+uHbBxbMyCOjpPC+umPrI9zmFZaBC72RK3v6kqA/BMMkEC0zr62+
	KkuzdFh1Qxg0wyQwvpH8oCIpHchFTgDFDg79idHg/duUYSs0iihLWQWaARNQns+A
X-Gm-Gg: AZFdTZdLKgGgJBfcQ1Jpx4aip99MOzNQQBE+XB5Q9MDAtBfo90dZsA/JnJTZLC5Q96i
	WXKSeHrN3EGXplAKuQi/9bhF7G6uujRGIP57TiTLvARfMK/pVQE6BB/kk2l2XKGTvGedVkx6Ne8
	fiI37O40EVdf+m8PHKiGiD4thdvw83RuqkZ9ugs0AFr+l1UAYPdDafI+tvUQI/MkqK+Z6p6fT1W
	cvsCBXEqxxMiiPDStRmLIPd3c6CGzqG+6UjOD6sK1fLmukYnjbsduBVdCXJwB6MzI4aEbgHWu9j
	ZpjlXrxY0tXFyuSpOjfW5eryrfFzPL06PhnBfy46Kv8cXNhuKYe+h3jx04/GExEioQl28zVfrsQ
	HIAf0ho7gkElWqLtUEUKI3KCJUl1ltryFZ2su2lyM8RmT2XX0CKmkqfxyhv6mjU6MbtYFqeuG/R
	+gXPM7QDTTE7fCfwTpxVuCXi9zr2jCmwUn0EQkRzsE3Qsw9f4cxkqQ/FUf7Kpx5AV09X0O04/fH
	dkm4s4PfqdCM8hFQZfNTgj3SSWcYOGQWu3q2ro3nRGYRCOT1XwcFqEFOG4ln+2bpgTztCkKxgdA
	Ip7sYRV2EM7Ghog/TDXYvHRLXV8zOVenyWUuRwV1juqplM2Gd/CkS7oqQU02LTgyPlhmcPNpeeX
	mpoq4iNs//aKpospQ5MkTzb8tzo70zpnkXWSDmyHp6POKmS3x0aIRWYPXNNwvCbLOjYlAxqPfk3
	pLiipyqV5Hrf7J8Mr1lKO71D4H4gVdXvH/VM4joPufWrvswbjACFvRdzqonIfqmRH4NIn9czd4T
	M3AK5toFGBYxBjWrg==
X-Received: by 2002:a05:620a:690d:b0:954:1230:ead3 with SMTP id af79cd13be357-9562a7bddf4mr3952390585a.27.1798492080099;
        Mon, 28 Dec 2026 13:08:00 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:59 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 086/423] checkpolicy: keep the middle of an nlmsg range that covers several blocks
Date: Mon, 28 Dec 2026 16:00:37 -0500
Message-ID: <20261228210648.3758819-86-stephen.smalley.work@gmail.com>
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

checkpolicy and checkmodule compile an nlmsg extended permission rule
into one rule per block of 256 values, as for the driver codes of an
ioctl rule.  For a range that covers more than two blocks they only wrote
the rules of the first and of the last one:

    neverallowxperm app_t self:netlink_audit_socket nlmsg { 0x0-0x44b };

became 0x0-0xff and 0x400-0x44b, so that a policy which also has

    allowxperm app_t self:netlink_audit_socket nlmsg 0x3e9;

was built without an error, while the smaller range { 0x300-0x44b } was
rejected.  The same holds for allowxperm, auditallowxperm and
dontauditxperm rules, with or without a conditional, and for a
complement: ~0x10 kept 0x0-0xf, 0x11-0xff and 0xff00-0xffff.  Nothing
was added to a rule and nothing warned.  secilc compiles the whole range.

avrule_xperm_partialdriver() marks the first and the last block of each
range as the ones that need a rule.  That is right for ioctl, where
avrule_ioctl_completedriver() has made one rule for all the blocks that
a range covers as a whole.  There is no such rule for nlmsg, and
avrule_xperm_func() left out every block that is neither the first nor
the last of a range.

Mark every block of a range where there is no rule for whole blocks, and
have avrule_xperm_func() take the part of a range that lies within the
block, wherever in the range that is.  For ioctl it is still called for
the first and the last block only, since ranges are merged before, with
the same result as before.

A wide nlmsg range now gives one rule per block, as with secilc, and a
policy with a neverallowxperm rule that missed an allowed value no
longer builds.

Add test_nlmsg_ranges.sh to "make -C checkpolicy test".

Reference: ANT-2026-G444NC1P
Fixes: ba7945a250c0 ("libsepol: Support nlmsg extended permissions")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                   |   1 +
 checkpolicy/policy_define.c            |  22 ++---
 checkpolicy/tests/test_nlmsg_ranges.sh | 116 +++++++++++++++++++++++++
 3 files changed, 128 insertions(+), 11 deletions(-)
 create mode 100644 checkpolicy/tests/test_nlmsg_ranges.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index e837f9098c65..45f73adc0e25 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -64,6 +64,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_empty_complement.sh
 	sh ./tests/test_permissive_optional.sh
 	sh ./tests/test_empty_allowxperm.sh
+	sh ./tests/test_nlmsg_ranges.sh
 	sh ./tests/test_typebounds_alias.sh
 	sh ./tests/test_nested_attributes.sh
 
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 541ac37edec9..ae86f6a162d9 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2482,8 +2482,11 @@ static int avrule_xperm_partialdriver(struct av_xperm_range_list *rangelist,
 			if (!xperm_test(high, complete_driver->perms))
 				xperm_set(high, xperms->perms);
 		} else {
-			xperm_set(low, xperms->perms);
-			xperm_set(high, xperms->perms);
+			/*
+			 * No rule covers a whole driver code here, so each
+			 * one within the range needs a rule of its own.
+			 */
+			avrule_xperm_setrangebits(low, high, xperms);
 		}
 		r = r->next;
 	}
@@ -2558,19 +2561,16 @@ static int avrule_xperm_func(struct av_xperm_range_list *rangelist,
 	while (r) {
 		low = r->range.low;
 		high = r->range.high;
-		if ((driver != IOC_DRIV(low)) && (driver != IOC_DRIV(high))) {
+		if ((driver < IOC_DRIV(low)) || (driver > IOC_DRIV(high))) {
 			r = r->next;
 			continue;
 		}
 
-		if (driver == IOC_DRIV(low)) {
-			if (high > IOC_CMD(driver, 0xff))
-				high = IOC_CMD(driver, 0xff);
-
-		} else {
-			if (low < IOC_CMD(driver, 0))
-				low = IOC_CMD(driver, 0);
-		}
+		/* the part of the range that is within this driver code */
+		if (low < IOC_CMD(driver, 0))
+			low = IOC_CMD(driver, 0);
+		if (high > IOC_CMD(driver, 0xff))
+			high = IOC_CMD(driver, 0xff);
 
 		low = IOC_FUNC(low);
 		high = IOC_FUNC(high);
diff --git a/checkpolicy/tests/test_nlmsg_ranges.sh b/checkpolicy/tests/test_nlmsg_ranges.sh
new file mode 100644
index 000000000000..a2286c40cb1c
--- /dev/null
+++ b/checkpolicy/tests/test_nlmsg_ranges.sh
@@ -0,0 +1,116 @@
+#!/bin/sh
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/nlmsg-ranges.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+# An nlmsg range that covers more than two blocks of 256 values has every
+# value of the blocks in between as well.
+
+# A policy with the given rules for test_t.
+write_policy() {
+    {
+        printf '%s\n' 'class netlink_audit_socket' 'sid kernel' \
+            'class netlink_audit_socket { nlmsg }' 'policycap netlink_xperm;' \
+            'bool b true;' 'type test_t;' \
+            'allow test_t self:netlink_audit_socket nlmsg;'
+        printf '%s\n' "$@"
+        printf '%s\n' 'role test_r;' 'role test_r types test_t;' \
+            'user system_u roles test_r;' 'sid kernel system_u:test_r:test_t'
+    } > "$OUTDIR/policy.conf"
+}
+
+# The rule of the given kind compiles to the given ranges, one per block.
+compiled() {
+    kind=$1
+    range=$2
+    shift 2
+    write_policy \
+        "$PREFIX $kind test_t self:netlink_audit_socket nlmsg $range; $SUFFIX"
+    "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf"
+    "$CHECKPOLICY" -b -F -o "$OUTDIR/roundtrip.conf" "$OUTDIR/policy.bin"
+    sed -n "s/^ *$kind test_t self:netlink_audit_socket nlmsg { \(.*\) };/\1/p" \
+        "$OUTDIR/roundtrip.conf" | LC_ALL=C sort > "$OUTDIR/actual"
+    printf '%s\n' "$@" | LC_ALL=C sort > "$OUTDIR/expected"
+    if ! cmp -s "$OUTDIR/expected" "$OUTDIR/actual"; then
+        printf 'FAIL: %s nlmsg %s was compiled to:\n' "$kind" "$range" >&2
+        cat "$OUTDIR/actual" >&2
+        exit 1
+    fi
+}
+
+# A neverallowxperm rule for the range is, or is not, violated by an
+# allowxperm rule for each of the values.
+count=0
+neverallow() {
+    range=$1
+    expected=$2
+    shift 2
+    for value; do
+        write_policy \
+            "allowxperm test_t self:netlink_audit_socket nlmsg $value;" \
+            "neverallowxperm test_t self:netlink_audit_socket nlmsg $range;"
+        if "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" \
+            > "$OUTDIR/output" 2>&1; then
+            result=accepted
+        elif grep -q 'neverallowxperm on line .* violated by' \
+            "$OUTDIR/output"; then
+            result=rejected
+        else
+            result=failed
+        fi
+        if [ "$result" != "$expected" ]; then
+            printf 'FAIL: %s, not %s: allowxperm nlmsg %s with neverallowxperm nlmsg %s\n' \
+                "$result" "$expected" "$value" "$range" >&2
+            cat "$OUTDIR/output" >&2
+            exit 1
+        fi
+        count=$((count + 1))
+    done
+}
+
+PREFIX=
+SUFFIX=
+for kind in allowxperm auditallowxperm dontauditxperm; do
+    compiled "$kind" '{ 0x0-0x44b }' 0x0-0xff 0x100-0x1ff 0x200-0x2ff \
+        0x300-0x3ff 0x400-0x44b
+    compiled "$kind" '{ 0x3e8-0xbb7 }' 0x3e8-0x3ff 0x400-0x4ff 0x500-0x5ff \
+        0x600-0x6ff 0x700-0x7ff 0x800-0x8ff 0x900-0x9ff 0xa00-0xaff \
+        0xb00-0xbb7
+    compiled "$kind" '{ 0x10 0x1f0-0x310 0x312 }' 0x10 0x1f0-0x1ff \
+        0x200-0x2ff '0x300-0x310 0x312'
+    # Up to two blocks, which have always been whole
+    compiled "$kind" '{ 0x1f0-0x210 }' 0x1f0-0x1ff 0x200-0x210
+    compiled "$kind" '~{ 0x0-0xfbff 0xfe01-0xffff }' 0xfc00-0xfcff \
+        0xfd00-0xfdff 0xfe00
+done
+
+neverallow '{ 0x0-0x44b }' rejected 0x0 0xff 0x100 0x3e9 0x3ff 0x400 0x44b
+neverallow '{ 0x0-0x44b }' accepted 0x44c 0xffff
+neverallow '{ 0x1ff-0x3ff }' rejected 0x1ff 0x200 0x2ff 0x300 0x3ff
+neverallow '{ 0x1ff-0x3ff }' accepted 0x1fe 0x400
+neverallow '{ 0x10 0x1f0-0x310 0xfe80-0xffff }' rejected 0x10 0x2aa 0xfe80 \
+    0xff00 0xffff
+neverallow '{ 0x10 0x1f0-0x310 0xfe80-0xffff }' accepted 0x11 0x1ef 0x311 \
+    0xfe7f
+neverallow '~0x10' rejected 0x0 0xf 0x11 0xff 0x100 0x1234 0xfeff 0xff00 \
+    0xffff
+neverallow '~0x10' accepted 0x10
+neverallow '~{ 0x100-0xfeff }' rejected 0x0 0xff 0xff00 0xffff
+neverallow '~{ 0x100-0xfeff }' accepted 0x100 0x1234 0xfeff
+# The wide range is the allowed one.
+neverallow 0x3e9 rejected '{ 0x0-0x44b }' '~0x10'
+neverallow 0x44c accepted '{ 0x0-0x44b }'
+
+# In a conditional as well
+PREFIX='if (b) {'
+SUFFIX='}'
+compiled allowxperm '{ 0x0-0x44b }' 0x0-0xff 0x100-0x1ff 0x200-0x2ff \
+    0x300-0x3ff 0x400-0x44b
+PREFIX='if (b) { } else {'
+compiled allowxperm '~{ 0x0-0xfbff 0xfe01-0xffff }' 0xfc00-0xfcff \
+    0xfd00-0xfdff 0xfe00
+
+printf 'nlmsg ranges: %s neverallowxperm checks passed\n' "$count"
-- 
2.56.1

