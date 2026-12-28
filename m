Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492074;
	b=fErcgnuMb8gTgpJ9TsbqG8KcSrBZPN7UiK9HouzAR3hxpEF/9nhJSJ62+GtBXUqTjkxC
	 FevEO//r3nrZWmWbr00GaO62HUXQMV73+MeuCDgSvXtJHuUDEKCqg+GI+KeyWqpWRtPpE
	 fddqeTHXrAnaTRoKYgRfKHlhiNlW1CxX3vgSWv1fmxgmww4Gp7cxfh4MZwIyD6e/dMTjU
	 VFQJAUSus6KWs2WIHZsAuO+T4SIEjQbsO+cmcFzVlh2s0lJv5W+DywvhTVrCCk9G4cTBL
	 cUjztVqu+PvJL+I1Ft1H/khJetJJjr90z1sco1QnnBX7o2Xh0I6NDxsdID5JTXSW0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5LAJZuY+KykzkX2/wOPndxefJTh/N5rRArwk8y9spWg=;
	b=49Hfj4NXy3Jz4kFXu2BNCmDRzJkZRtloMahF+Ny2//sNvCGUlMVkxKYFusRl33oAks7G
	 gO3M0zFGuf12qloYzKC+Sgx4Xp5jjvvMeQmhfe8DT4a42Z31fcoaaksyCZOEQW4FjCXrS
	 5ziYN90oOiTOcp1j1mDT4WXlm1dOuTEPPrinzp+AkP7wqLkiqtGhtWEsp9S8pMICI9dMh
	 2g9jwyEHD7FQ2CJi3aOcnJ+BJpyuVixFKKNOrPs9EiZ76dD+ZS2EeqNJZSS1QZaFWk1lx
	 7qmXEzqw3aWMxpwWIuc2nnVljyujR20QAfnChGNJJBDst+OEjCRnaLuR29lQCYEJnoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yma3EYA6;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264AA606A69A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264AA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yma3EYA6
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9543c361cb3so691786885a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492073; x=1799096873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LAJZuY+KykzkX2/wOPndxefJTh/N5rRArwk8y9spWg=;
        b=yma3EYA6sINxs2DKCNOIs/QqUlO8P5KDiMFWB+u1wHW82YtFfGVHtIBO3lXe+ulZb6
         WTUOWOYL/CfToiQGH+rUgrFToPbb1rGwAwwhAXu0pA8mfSQCf5MPmKQrj0BNUGKxZiFg
         E1ivV4F6ml9DO8ud883pAqmiJV4alR3S6xXIk1UNjzb/gZk01BMUiqMQwAsDxgo/+up1
         oAeLoub5LCdMd5S3h7Et+9vyKq0cyjvCEhlgrg/Dx9S4/tziqzrwh0vsV1YNEX2/nq1h
         eWWyWTPXPCzz4KtPXWOFQjbWBpC6hU90elFxbIp6yuqzxzXDqtfkO3El0wuW6WMELxsM
         sRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492073; x=1799096873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LAJZuY+KykzkX2/wOPndxefJTh/N5rRArwk8y9spWg=;
        b=S3yVMf5XJxifahAnlRa8SVqfXSiVwDWLex0IJrR0hP8Fs7gTzmJbEB1MA3Or9ttqts
         rL1VTzJqe1qvu+FBVJwirSDft1p/kET37Z21kckdWkA7xYjfHBI3Z+7AUdb/YOzh1HkH
         TUV0LNHSEXp3nWvylOR/gg4yIvmDPwxPNFKhZ9tmklW7QIDqk1/ayMleHd3kIrC3KtgT
         drR8K+VL/Xjcgib7vCvDlPU6CaVsYdOqAuSQd+hqYqgK+0iRTWkqtlPn2GklQ0nMvatx
         FA6OL58tw/oPbR17xFA5+MpTgI6s5LOUo/3DdTUZ93GjTfOyCKgDlFlE9WaQByBg5d8C
         H2Tw==
X-Gm-Message-State: AB4q+uFlVPSv4tilbjkNC+5bG3cAWQwB6D7gwL/E+Bz/YV50VyeAVMly
	daZNQbdT4XlpHdm7ewrR4RCDXABHIhaIFur2SPq8w33WU+S4sY1WjBtGmu6MaHst
X-Gm-Gg: AZFdTZdc8OiwPQWJ2bi2j3i2K58ZcJKl8WsiSvJvSMSmzegY58JtBC1OVq5Fer9Dmz5
	hjVdbbDIiIdwVtr3EzzCTdfE46TlDqVFX/ADaslfcrYOB1dB0/k4pB3mFbfAQ7Lf1sgsXnkmQ7x
	lnHyUNoUG3wr5I4FhTrCgXEIjldxlZK0zJ3DJvxHT5XuVEUxV5zLKKdjZLHaZxugfT/4idPEXpF
	LPxpInkQ2I09gaKVKmHCG7Zwmf2lpuFjWPAzPS1WDQiEnX095FN8kko1wdSIREoYAxnbYiAH4Tf
	eWecW5KZWDekqWZvEWeDqbmIQ3XpLcke5YpYvCzKedp5Jpey0fWIA2lvLS0af7hV0PnIVyqR1DD
	xPWkyYV7SsLLHIyg11IEGMiertdG6+fAz2ltDs2Yhkn+IrM+0xPYmlcHFB++ZMRpVlp64z7BQG6
	GQIpJRL4T0IAsR+k8/TvFMmzW83R6oEG9BtpZ9RRGtauj5rZpDcvYyfpB3acUJLJoS5V2e4Lrfu
	+5nVtlbCagP9xOLAVmQY5UE/Tu/l4CxI/xXusDQs1TORSkT1smT9XjH11gcVFlawf/+LFK/1ryO
	JS0Ebp9bICyawF9PgD8ByH45nAT2ozNdKyJPvx+nbaFx0mnYLMk2bjbScdQdhx7jBmZmcrncoGj
	qMCeQRAkb/2cGjWzPfvJV0zANMcR6rmi5scjcfjKrrALNGvegAXdOCFIr/btLIkPiS8A+568wSQ
	sib5Kod9B9/vVtJJhc2Y+VZE3IHzVsedZzjMESg20bU+ZzAJuL9rbwUhWMUrJchMNTJYAs
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2674781785a.1.1798492072887;
        Mon, 28 Dec 2026 13:07:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 073/423] libsepol,checkpolicy: expand nested attributes in the types of a role
Date: Mon, 28 Dec 2026 16:00:24 -0500
Message-ID: <20261228210648.3758819-73-stephen.smalley.work@gmail.com>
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

A type attribute can be a member of another attribute.  When a role
names the outer attribute, checkpolicy and checkmodule check the
contexts of the policy against the wrong types.  With

    attribute domain;
    attribute daemon;
    typeattribute daemon domain;
    type init_t, domain;
    type httpd_t, daemon;
    role system_r types domain;

the statement "sid kernel system_u:system_r:httpd_t" is refused as an
invalid security context, although the kernel policy that is built
with init_t in that statement allows httpd_t for system_r.  When the
role excludes the attribute,

    attribute web;
    typeattribute web daemon;
    type httpd_t, domain, web;
    role system_r types { domain -daemon };

the same statement is accepted, and the kernel policy that checkpolicy
writes cannot be read: "context_read_and_validate: invalid security
context".

The contexts are checked while the policy is parsed, against the types
that policydb_role_cache() gets from type_set_expand().  That function
replaces an attribute by its members once.  The members can be
attributes until expand_module() has replaced them in the kernel
policy, so the cache of system_r has init_t and the attribute daemon
in the first policy, and in the second one the set to exclude has web
and not httpd_t.

Replace the attributes that are left in the two sets by their types in
type_set_expand(), however deep they are.  An attribute is followed
once, so that a loop of attributes ends there and is reported by
expand_module() as before.  A kernel policy has no such members and is
not looked at.

define_role_trans() and define_filename_trans() expand their type sets
with the same function, to refuse a second rule for the same type
while parsing.  For the same reason they refused

    role_transition staff_r { domain -daemon }:process sysadm_r;
    role_transition staff_r httpd_t:process system_r;

in the second policy as a duplicate role transition for httpd_t.  With
the sets expanded in full they would also refuse two rules that share
a type only through a nested attribute.  Such rules are accepted today
when they agree or are in the two branches of an optional block, and
expand_module() reports them when they conflict.  So these two
functions now use a helper that compares what was compared before, the
types named in the set and the members of the attributes named in it,
without the types that the set excludes.  A member that is an attribute
is compared as long as the set has all of its types.

A base module with a context that its role excludes through a nested
attribute, as checkmodule wrote it so far, is now refused when it is
read.

Not changed: a type that an optional block adds to an attribute is not
known when a context is parsed, with nested attributes as without.
type_set_expand() called without alwaysexpand returns the members of
an attribute with the expandattribute flag as they are; only the
expansion to a kernel policy calls it like that.

Reference: ANT-2026-QWJZYEHD
Fixes: 1c1631b16d1c ("Allow type attributes to be associated with other type attributes")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                          |   1 +
 checkpolicy/policy_define.c                   |  79 +++++-
 checkpolicy/tests/test_nested_attributes.sh   | 238 ++++++++++++++++++
 libsepol/src/expand.c                         |  79 ++++++
 .../test-expander/nested-attr-base.conf       |  52 ++++
 libsepol/tests/test-expander-nested-attr.c    | 118 +++++++++
 libsepol/tests/test-expander-nested-attr.h    |   6 +
 libsepol/tests/test-expander.c                |   6 +
 8 files changed, 576 insertions(+), 3 deletions(-)
 create mode 100644 checkpolicy/tests/test_nested_attributes.sh
 create mode 100644 libsepol/tests/policies/test-expander/nested-attr-base.conf
 create mode 100644 libsepol/tests/test-expander-nested-attr.c
 create mode 100644 libsepol/tests/test-expander-nested-attr.h

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 0c4430a33de4..e837f9098c65 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -65,6 +65,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_permissive_optional.sh
 	sh ./tests/test_empty_allowxperm.sh
 	sh ./tests/test_typebounds_alias.sh
+	sh ./tests/test_nested_attributes.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index c851d19cabc0..541ac37edec9 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -3372,6 +3372,79 @@ static int set_roles(role_set_t *set, char *id)
 	return 0;
 }
 
+/*
+ * Expand the type set of a role or filename transition rule for the check
+ * that refuses two such rules on the same types. That check runs at parse
+ * time: it cannot tell which optional blocks will be enabled, and it does not
+ * look at whether the two rules agree. Conflicting rules are still caught
+ * when the policy is expanded.
+ *
+ * The check covers the types named in the set and the direct members of the
+ * attributes named in it, and nothing deeper: looking into attributes that
+ * are members of attributes too would reject policies that compile to a
+ * correct result. A type is returned only if the expanded set contains it,
+ * and an attribute that is a direct member is returned in place of its types
+ * only if the expanded set contains every one of them.
+ *
+ * The flags of the set are not looked at, since * and ~ are not accepted in
+ * the type sets of these rules.
+ */
+static int expand_trans_types(type_set_t *set, ebitmap_t *types)
+{
+	ebitmap_t expanded, direct, members;
+	ebitmap_node_t *node;
+	const type_datum_t *type;
+	type_set_t attr;
+	unsigned int i;
+	int whole, rc = -1;
+
+	ebitmap_init(&direct);
+	type_set_init(&attr);
+
+	if (type_set_expand(set, &expanded, policydbp, 1))
+		goto out;
+
+	ebitmap_for_each_positive_bit(&set->types, node, i) {
+		type = policydbp->type_val_to_struct[i];
+		if (type->flavor == TYPE_ATTRIB) {
+			if (ebitmap_union(&direct, &type->types))
+				goto out;
+		} else if (ebitmap_set_bit(&direct, i, TRUE)) {
+			goto out;
+		}
+	}
+
+	if (ebitmap_and(types, &expanded, &direct))
+		goto out;
+
+	ebitmap_for_each_positive_bit(&direct, node, i) {
+		type = policydbp->type_val_to_struct[i];
+		if (!type || type->flavor != TYPE_ATTRIB)
+			continue;
+
+		ebitmap_destroy(&attr.types);
+		if (ebitmap_set_bit(&attr.types, i, TRUE))
+			goto out;
+		if (type_set_expand(&attr, &members, policydbp, 1)) {
+			ebitmap_destroy(&members);
+			goto out;
+		}
+		whole = !ebitmap_is_empty(&members) &&
+			ebitmap_contains(&expanded, &members);
+		ebitmap_destroy(&members);
+		if (whole && ebitmap_set_bit(types, i, TRUE))
+			goto out;
+	}
+
+	rc = 0;
+
+out:
+	type_set_destroy(&attr);
+	ebitmap_destroy(&expanded);
+	ebitmap_destroy(&direct);
+	return rc;
+}
+
 int define_role_trans(int class_specified)
 {
 	char *id;
@@ -3462,7 +3535,7 @@ int define_role_trans(int class_specified)
 	if (role_set_expand(&roles, &e_roles, policydbp, NULL, NULL))
 		goto bad;
 
-	if (type_set_expand(&types, &e_types, policydbp, 1))
+	if (expand_trans_types(&types, &e_types))
 		goto bad;
 
 	ebitmap_for_each_positive_bit(&e_roles, rnode, i) {
@@ -3667,10 +3740,10 @@ int define_filename_trans(void)
 	/* We expand the class set into separate rules.  We expand the types
 	 * just to make sure there are not duplicates.  They will get turned
 	 * into separate rules later */
-	if (type_set_expand(&stypes, &e_stypes, policydbp, 1))
+	if (expand_trans_types(&stypes, &e_stypes))
 		goto bad;
 
-	if (type_set_expand(&ttypes, &e_ttypes, policydbp, 1))
+	if (expand_trans_types(&ttypes, &e_ttypes))
 		goto bad;
 
 	ebitmap_for_each_positive_bit(&e_tclasses, cnode, c) {
diff --git a/checkpolicy/tests/test_nested_attributes.sh b/checkpolicy/tests/test_nested_attributes.sh
new file mode 100644
index 000000000000..451f7b8c1e01
--- /dev/null
+++ b/checkpolicy/tests/test_nested_attributes.sh
@@ -0,0 +1,238 @@
+#!/bin/sh
+set -eu
+
+# A type attribute may be made a member of another type attribute. Its types
+# only take its place when the policy is expanded, yet the types of a role are
+# already needed while parsing, to check the contexts, and so are the type sets
+# of the rules that must not be given twice for the same types.
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+CHECKMODULE=${CHECKMODULE:-"${BASEDIR}/../checkmodule"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/nested-attributes.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+# With -C, checkpolicy and checkmodule exit without freeing the policy they
+# parsed. Keep the leak check of a sanitizer build from failing the test for it.
+ASAN_OPTIONS="${ASAN_OPTIONS:+$ASAN_OPTIONS:}detect_leaks=0"
+export ASAN_OPTIONS
+
+CONF="$OUTDIR/policy.conf"
+ERR="$OUTDIR/stderr.txt"
+PASS=0
+
+# ATTR_MID is a member of ATTR_OUT, and ATTR_IN is a member of ATTR_MID and of
+# ATTR_SIDE. TYPE_BOTH gets into ATTR_OUT twice: directly and through ATTR_IN.
+write_conf() {
+	context_type=$1
+	statements=$2
+
+	cat > "$CONF" <<EOF
+class CLASS1
+sid kernel
+class CLASS1 { PERM1 }
+attribute ATTR_OUT;
+attribute ATTR_MID;
+attribute ATTR_IN;
+attribute ATTR_SIDE;
+attribute ATTR_LATE;
+typeattribute ATTR_MID ATTR_OUT;
+typeattribute ATTR_IN ATTR_MID, ATTR_SIDE;
+type TYPE_OUT, ATTR_OUT;
+type TYPE_MID, ATTR_MID;
+type TYPE_IN, ATTR_IN;
+type TYPE_BOTH, ATTR_OUT, ATTR_IN;
+type TYPE_NONE;
+type TYPE_NEW1;
+type TYPE_NEW2;
+allow TYPE_NONE self:CLASS1 PERM1;
+role ROLE1;
+role ROLE_NEW1;
+role ROLE_NEW2;
+$statements
+user USER1 roles { ROLE1 ROLE_NEW1 ROLE_NEW2 };
+sid kernel USER1:ROLE1:$context_type
+EOF
+}
+
+fail() {
+	echo "FAIL ($1)" >&2
+	cat "$CONF" "$ERR" >&2
+	exit 1
+}
+
+# The policy is compiled to a kernel policy, to a base module and to CIL, and
+# both binary results are read back.
+expect_accepted() {
+	desc=$1
+
+	write_conf "$2" "$3"
+	"$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$CONF" > /dev/null 2> "$ERR" ||
+		fail "$desc: checkpolicy"
+	"$CHECKPOLICY" -b "$OUTDIR/policy.bin" > /dev/null 2> "$ERR" ||
+		fail "$desc: reading the kernel policy"
+	"$CHECKPOLICY" -C -o "$OUTDIR/policy.cil" "$CONF" > /dev/null 2> "$ERR" ||
+		fail "$desc: checkpolicy -C"
+	"$CHECKMODULE" -o "$OUTDIR/base.mod" "$CONF" > /dev/null 2> "$ERR" ||
+		fail "$desc: checkmodule"
+	"$CHECKMODULE" -b -o "$OUTDIR/copy.mod" "$OUTDIR/base.mod" \
+		> /dev/null 2> "$ERR" || fail "$desc: reading the base module"
+	"$CHECKMODULE" -C -o "$OUTDIR/base.cil" "$CONF" > /dev/null 2> "$ERR" ||
+		fail "$desc: checkmodule -C"
+
+	PASS=$((PASS + 1))
+}
+
+# The policy is rejected with the given message. "parsing" means that the error
+# comes before the policy is expanded, so writing CIL has to fail as well;
+# "expanding" means that it only comes from the expansion.
+expect_refused() {
+	desc=$1
+	pattern=$2
+	when=$3
+
+	write_conf "$4" "$5"
+	for tool in "$CHECKPOLICY" "$CHECKMODULE"; do
+		if "$tool" -o "$OUTDIR/refused" "$CONF" > /dev/null 2> "$ERR"; then
+			fail "$desc: not refused"
+		fi
+		grep -Fq "$pattern" "$ERR" || fail "$desc: expected '$pattern'"
+
+		[ "$when" = "parsing" ] || continue
+		if "$tool" -C -o "$OUTDIR/refused" "$CONF" > /dev/null 2> "$ERR"; then
+			fail "$desc: not refused with -C"
+		fi
+		grep -Fq "$pattern" "$ERR" ||
+			fail "$desc: expected '$pattern' with -C"
+	done
+
+	PASS=$((PASS + 1))
+}
+
+# The types of a role: the context of the initial SID is checked against them.
+INVALID="invalid security context"
+
+for type in TYPE_OUT TYPE_MID TYPE_IN TYPE_BOTH; do
+	expect_accepted "$type in ATTR_OUT" "$type" \
+		"role ROLE1 types ATTR_OUT;"
+done
+expect_refused "TYPE_NONE not in ATTR_OUT" "$INVALID" parsing TYPE_NONE \
+	"role ROLE1 types ATTR_OUT;"
+
+expect_accepted "type left after excluding another type" TYPE_IN \
+	"role ROLE1 types { ATTR_OUT -TYPE_MID };"
+expect_refused "excluded type" "$INVALID" parsing TYPE_IN \
+	"role ROLE1 types { ATTR_OUT -TYPE_IN };"
+
+expect_accepted "type left after excluding ATTR_MID" TYPE_OUT \
+	"role ROLE1 types { ATTR_OUT -ATTR_MID };"
+for type in TYPE_MID TYPE_IN TYPE_BOTH; do
+	expect_refused "$type excluded with ATTR_MID" "$INVALID" parsing \
+		"$type" "role ROLE1 types { ATTR_OUT -ATTR_MID };"
+done
+
+expect_accepted "type left after excluding ATTR_SIDE" TYPE_MID \
+	"role ROLE1 types { ATTR_OUT -ATTR_SIDE };"
+expect_refused "named type excluded with ATTR_SIDE" "$INVALID" parsing \
+	TYPE_BOTH "role ROLE1 types { TYPE_BOTH TYPE_OUT -ATTR_SIDE };"
+
+expect_refused "loop of attributes" "Found loop in type attributes" expanding \
+	TYPE_IN "typeattribute ATTR_OUT ATTR_IN;
+role ROLE1 types ATTR_OUT;"
+
+# The rules that the parser compares, so that a second rule for the same types
+# is refused. Each helper prints one rule for the given set of types; the
+# number selects the result of the rule.
+role_trans() {
+	printf '%s\n' "role_transition ROLE1 $1:CLASS1 ROLE_NEW$2;"
+}
+
+source_trans() {
+	printf '%s\n' "type_transition $1 TYPE_NONE:CLASS1 TYPE_NEW$2 \"NAME1\";"
+}
+
+target_trans() {
+	printf '%s\n' "type_transition TYPE_NONE $1:CLASS1 TYPE_NEW$2 \"NAME1\";"
+}
+
+self_trans() {
+	printf '%s\n' "type_transition $1 self:CLASS1 TYPE_NEW$2 \"NAME1\";"
+}
+
+ROLE_TYPES="role ROLE1 types TYPE_NONE;"
+
+for rule in role_trans source_trans target_trans self_trans; do
+	# The two sets have no type in common.
+	expect_accepted "$rule: member excluded with ATTR_MID" TYPE_NONE \
+		"$ROLE_TYPES
+$($rule "{ ATTR_OUT -ATTR_MID }" 1)
+$($rule TYPE_BOTH 2)"
+	expect_accepted "$rule: ATTR_IN excluded from one set" \
+		TYPE_NONE "$ROLE_TYPES
+$($rule "{ ATTR_MID -ATTR_IN }" 1)
+$($rule ATTR_SIDE 2)"
+	expect_accepted "$rule: each member of ATTR_IN in one set" TYPE_NONE \
+		"$ROLE_TYPES
+$($rule "{ ATTR_MID -TYPE_IN }" 1)
+$($rule "{ ATTR_SIDE -TYPE_BOTH }" 2)"
+	expect_accepted "$rule: attribute without types in both sets" \
+		TYPE_NONE "$ROLE_TYPES
+attribute ATTR_EMPTY;
+attribute ATTR_ONE;
+attribute ATTR_TWO;
+typeattribute ATTR_EMPTY ATTR_ONE, ATTR_TWO;
+typeattribute TYPE_OUT ATTR_ONE;
+typeattribute TYPE_MID ATTR_TWO;
+$($rule ATTR_ONE 1)
+$($rule ATTR_TWO 2)"
+
+	# Types that two sets only share through ATTR_MID are not compared by
+	# the parser: an optional block may still take them out of a set.
+	expect_accepted "$rule: member excluded in an optional block" \
+		TYPE_NONE "$ROLE_TYPES
+optional {
+	require { type TYPE_IN; attribute ATTR_LATE; }
+	typeattribute TYPE_IN ATTR_LATE;
+}
+$($rule "{ ATTR_OUT -ATTR_LATE }" 1)
+$($rule TYPE_IN 2)"
+	expect_accepted "$rule: one of two branches" TYPE_NONE "$ROLE_TYPES
+optional {
+	require { type TYPE_MISSING; }
+	$($rule ATTR_OUT 1)
+} else {
+	$($rule TYPE_IN 2)
+}"
+	expect_accepted "$rule: same result" TYPE_NONE "$ROLE_TYPES
+$($rule ATTR_OUT 1)
+$($rule TYPE_MID 1)"
+	expect_refused "$rule: other result" "Conflicting" expanding \
+		TYPE_NONE "$ROLE_TYPES
+$($rule ATTR_OUT 1)
+$($rule TYPE_MID 2)"
+	expect_refused "$rule: other result for a member left" "Conflicting" \
+		expanding TYPE_NONE "$ROLE_TYPES
+$($rule "{ ATTR_MID -TYPE_BOTH }" 1)
+$($rule ATTR_SIDE 2)"
+
+	# The parser does compare the types that a set names, the members of
+	# the attributes that it names, and an attribute among those members.
+	expect_refused "$rule: named type" "duplicate" parsing TYPE_NONE \
+		"$ROLE_TYPES
+$($rule "{ TYPE_IN TYPE_NONE }" 1)
+$($rule TYPE_IN 2)"
+	expect_refused "$rule: member" "duplicate" parsing TYPE_NONE \
+		"$ROLE_TYPES
+$($rule ATTR_OUT 1)
+$($rule TYPE_BOTH 2)"
+	expect_refused "$rule: attribute that is a member" "duplicate" \
+		parsing TYPE_NONE "$ROLE_TYPES
+$($rule ATTR_MID 1)
+$($rule ATTR_SIDE 2)"
+	expect_refused "$rule: attribute that is a member, another type excluded" \
+		"duplicate" parsing TYPE_NONE "$ROLE_TYPES
+$($rule "{ ATTR_MID -TYPE_MID }" 1)
+$($rule ATTR_SIDE 2)"
+done
+
+echo "PASS $PASS nested type attribute cases"
diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index 644604f04019..3b3f47561cbe 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -2890,6 +2890,79 @@ bad:
 	return -1;
 }
 
+/* Turn a bitmap of types and attributes into a bitmap of types only. In a
+ * policy that has not been expanded yet, an attribute may have other
+ * attributes among its members, so those are resolved down to their types.
+ * Every attribute is visited at most once: a cycle of attributes therefore
+ * terminates here, and it is expand_module() that reports it later on.
+ */
+static int expand_nested_attributes(ebitmap_t *types, const policydb_t *p)
+{
+	unsigned int i, nattrs = 0;
+	ebitmap_t expanded;
+	ebitmap_node_t *tnode;
+	const ebitmap_t *members = types;
+	const type_datum_t *type, **attrs;
+	unsigned char *seen;
+	int nested = 0, rc = -1;
+
+	/* In a kernel policy the members of an attribute are always types. */
+	if (p->policy_type == POLICY_KERN)
+		return 0;
+
+	/* The usual case: no attribute in the bitmap, so leave it as it is. */
+	ebitmap_for_each_positive_bit(types, tnode, i) {
+		/* an invalid policy may have bits beyond the known types */
+		if (i >= p->p_types.nprim)
+			return -1;
+
+		type = p->type_val_to_struct[i];
+		if (type && type->flavor == TYPE_ATTRIB) {
+			nested = 1;
+			break;
+		}
+	}
+	if (!nested)
+		return 0;
+
+	ebitmap_init(&expanded);
+	attrs = calloc(p->p_types.nprim, sizeof(*attrs));
+	seen = calloc(p->p_types.nprim, sizeof(*seen));
+	if (!attrs || !seen)
+		goto out;
+
+	while (members) {
+		ebitmap_for_each_positive_bit(members, tnode, i) {
+			if (i >= p->p_types.nprim)
+				goto out;
+
+			if (seen[i])
+				continue;
+			seen[i] = 1;
+
+			type = p->type_val_to_struct[i];
+			if (type && type->flavor == TYPE_ATTRIB) {
+				attrs[nattrs++] = type;
+			} else if (ebitmap_set_bit(&expanded, i, 1)) {
+				goto out;
+			}
+		}
+		members = nattrs ? &attrs[--nattrs]->types : NULL;
+	}
+
+	ebitmap_destroy(types);
+	*types = expanded;
+	ebitmap_init(&expanded);
+	rc = 0;
+
+out:
+	ebitmap_destroy(&expanded);
+	free(attrs);
+	free(seen);
+
+	return rc;
+}
+
 /* Expand a type set into an ebitmap containing the types. This
  * handles the negset, attributes, and flags.
  * Attribute expansion depends on several factors:
@@ -2938,6 +3011,9 @@ int type_set_expand(type_set_t *set, ebitmap_t *t, policydb_t *p,
 		}
 	}
 
+	if (expand && expand_nested_attributes(&types, p))
+		goto err_types;
+
 	/* Now do the same thing for negset */
 	ebitmap_init(&neg_types);
 	ebitmap_for_each_positive_bit(&set->negset, tnode, i) {
@@ -2961,6 +3037,9 @@ int type_set_expand(type_set_t *set, ebitmap_t *t, policydb_t *p,
 		}
 	}
 
+	if (expand_nested_attributes(&neg_types, p))
+		goto err_neg;
+
 	if (set->flags & TYPE_STAR) {
 		/* set all types not in neg_types */
 		for (i = 0; i < p->p_types.nprim; i++) {
diff --git a/libsepol/tests/policies/test-expander/nested-attr-base.conf b/libsepol/tests/policies/test-expander/nested-attr-base.conf
new file mode 100644
index 000000000000..e95f76d9b745
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/nested-attr-base.conf
@@ -0,0 +1,52 @@
+class process
+class file
+
+sid kernel
+
+class process { fork }
+class file { read }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { read } ( h1 dom h2 );
+')
+
+# nest_middle is a member of nest_outer, and nest_inner is a member of
+# nest_middle and of nest_other.
+attribute nest_outer;
+attribute nest_middle;
+attribute nest_inner;
+attribute nest_other;
+typeattribute nest_middle nest_outer;
+typeattribute nest_inner nest_middle, nest_other;
+
+type nest_outer_t, nest_outer;
+type nest_middle_t, nest_middle;
+type nest_inner_t, nest_inner;
+# a member of nest_outer itself, and once more by way of nest_inner
+type nest_both_t, nest_outer, nest_inner;
+type nest_plain_t;
+
+allow nest_inner_t self : process fork;
+allow nest_outer nest_plain_t : file read;
+
+role nest_all_r;
+role nest_all_r types nest_outer;
+
+role nest_no_type_r;
+role nest_no_type_r types { nest_outer -nest_inner_t };
+
+role nest_no_attr_r;
+role nest_no_attr_r types { nest_outer -nest_middle };
+
+role nest_no_other_r;
+role nest_no_other_r types { nest_both_t nest_plain_t nest_outer_t -nest_other };
+
+# This context is checked as soon as it is parsed. The role names nest_outer,
+# and nest_inner_t is two attributes further in.
+gen_user(nest_user,, nest_all_r nest_no_type_r nest_no_attr_r nest_no_other_r, s0, s0 - s0:c0)
+sid kernel gen_context(nest_user:nest_all_r:nest_inner_t, s0)
diff --git a/libsepol/tests/test-expander-nested-attr.c b/libsepol/tests/test-expander-nested-attr.c
new file mode 100644
index 000000000000..1fad4de57e85
--- /dev/null
+++ b/libsepol/tests/test-expander-nested-attr.c
@@ -0,0 +1,118 @@
+#include "test-expander-nested-attr.h"
+#include "test-common.h"
+#include "helpers.h"
+
+#include <sepol/policydb/policydb.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <CUnit/Basic.h>
+
+extern int mls;
+
+static type_datum_t *find_type(policydb_t *p, const char *name)
+{
+	type_datum_t *type = hashtab_search(p->p_types.table, name);
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+	return type;
+}
+
+/* Exactly the named types have to be set in the bitmap, and no other bit. */
+static void check_types(policydb_t *p, const ebitmap_t *types,
+			const char **names, unsigned int num)
+{
+	const type_datum_t *type;
+	unsigned int i;
+
+	CU_ASSERT_EQUAL(ebitmap_cardinality(types), num);
+	for (i = 0; i < num; i++) {
+		type = find_type(p, names[i]);
+		CU_ASSERT(ebitmap_get_bit(types, type->s.value - 1));
+	}
+}
+
+/* The cached types of a role: a base policy checks its contexts with them. */
+static void check_role_cache(policydb_t *p, const char *name,
+			     const char **types, unsigned int num)
+{
+	const role_datum_t *role = hashtab_search(p->p_roles.table, name);
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(role);
+	check_types(p, &role->cache, types, num);
+}
+
+/*
+ * As long as a policy has not been expanded, attributes can be members of
+ * attributes. A role must have the same types in the base policy as in the
+ * kernel policy made from it, including when the role names or excludes an
+ * attribute that gets part of its types from other attributes.
+ */
+void test_expander_nested_attr(void)
+{
+	const char *all[] = { "nest_outer_t", "nest_middle_t", "nest_inner_t",
+			      "nest_both_t" };
+	const char *no_type[] = { "nest_outer_t", "nest_middle_t",
+				  "nest_both_t" };
+	const char *no_attr[] = { "nest_outer_t" };
+	const char *no_other[] = { "nest_outer_t", "nest_plain_t" };
+	policydb_t base, expanded;
+	type_datum_t *outer, *inner;
+	type_set_t set;
+	ebitmap_t types;
+	int rc;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-expander",
+			     "nested-attr-base.conf"))
+		CU_FAIL_FATAL("Failed to load base policy");
+
+	check_role_cache(&base, "nest_all_r", all, 4);
+	check_role_cache(&base, "nest_no_type_r", no_type, 3);
+	check_role_cache(&base, "nest_no_attr_r", no_attr, 1);
+	check_role_cache(&base, "nest_no_other_r", no_other, 2);
+
+	if (link_modules(NULL, &base, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base policy");
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &base, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	test_role_type_set(&expanded, "nest_all_r", NULL, all, 4, 0);
+	test_role_type_set(&expanded, "nest_no_type_r", NULL, no_type, 3, 0);
+	test_role_type_set(&expanded, "nest_no_attr_r", NULL, no_attr, 1, 0);
+	test_role_type_set(&expanded, "nest_no_other_r", NULL, no_other, 2, 0);
+
+	policydb_destroy(&expanded);
+
+	/*
+	 * Attributes that contain each other are an error that the expansion
+	 * of the policy reports. Before that, expanding a type set that names
+	 * one of them must still terminate.
+	 */
+	outer = find_type(&base, "nest_outer");
+	inner = find_type(&base, "nest_inner");
+	rc = ebitmap_set_bit(&inner->types, outer->s.value - 1, 1);
+	CU_ASSERT_FATAL(rc == 0);
+
+	type_set_init(&set);
+	rc = ebitmap_set_bit(&set.types, inner->s.value - 1, 1);
+	CU_ASSERT_FATAL(rc == 0);
+
+	rc = type_set_expand(&set, &types, &base, 1);
+	CU_ASSERT_FATAL(rc == 0);
+	check_types(&base, &types, all, 4);
+	ebitmap_destroy(&types);
+
+	/* an attribute member just beyond the highest type value is refused */
+	rc = ebitmap_set_bit(&outer->types, base.p_types.nprim, 1);
+	CU_ASSERT_FATAL(rc == 0);
+
+	rc = type_set_expand(&set, &types, &base, 1);
+	CU_ASSERT(rc < 0);
+	ebitmap_destroy(&types);
+
+	type_set_destroy(&set);
+	policydb_destroy(&base);
+}
diff --git a/libsepol/tests/test-expander-nested-attr.h b/libsepol/tests/test-expander-nested-attr.h
new file mode 100644
index 000000000000..32682b301971
--- /dev/null
+++ b/libsepol/tests/test-expander-nested-attr.h
@@ -0,0 +1,6 @@
+#ifndef TEST_EXPANDER_NESTED_ATTR_H__
+#define TEST_EXPANDER_NESTED_ATTR_H__
+
+void test_expander_nested_attr(void);
+
+#endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index e82e18baa14a..e8500e4592ed 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -39,6 +39,7 @@
 #include "test-expander-attr-map.h"
 #include "test-expander-alias.h"
 #include "test-expander-tunables.h"
+#include "test-expander-nested-attr.h"
 
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/expand.h>
@@ -372,5 +373,10 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (!CU_add_test(suite, "expander_nested_attr",
+			 test_expander_nested_attr)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

