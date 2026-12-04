Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391080;
	b=bglM1SBSrVKy5lSHQWLcB96vutjpK1/ZUMqnMF8kHqL43mMMfBAjxyvagld4rKpFt1GC
	 y+nceua/OjaDM8bUe9rtHE1Bsy3tCornrXX3Xs/0dOa2t8ZPd/oCTbymY6m09CxxGulsT
	 SFaJZrv3wMdKuHluMZ7DSusT9fuDhxsLw8WH7C7d/8Ejp09fJRwNr6YKqOx3Y7j/jjgM2
	 +gXF8i2An6JiqvRiD8J2F+foNphnU1/TuEyir4Grizcj1uEzUMlXD/5TkZOXzpZbt9gUw
	 MSZm7i0XKld36qwX5Jnp1PLeGl8OkgUfHs/H6w2kIPk/Us/1QxsKKwvC/zOHbQzbuQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391080;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=YXgsJolJKfRo6p2JUKO1314g0FxEaAEt6hzEBsZoEtc=;
	b=08PCXcFRrPztqDqKjzAUjcfCObq60UwGwobYS92XxLNdMXrhUc1yaO7HUJPL/1TcFahy
	 z801EPum+9gmcbIh3Xq+YlR8xCch4yK9mIlrXh6EdYzlVyuXiBgdR9iadLrVaX8ufFBSf
	 uhyYnSLvv3OqhqTSU4NercDaLHf0fZPOCI/mZ992VEkmayIsH4JkO7vQJBS6cJ4M1Zs7P
	 CtW4vuUNyPfDQkkDyMzsGHn2tA+C0xKF/09Zn8vliEwnOHO5P47EGIRUl/vJxbY9XohHa
	 +R84FgvkFsypw3t9AeiHpiyW2LbupYQc1pZELRB+dFaBAUR+FxfAp5aqfs54Iuaw6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KJ7qVbp5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FCF606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FCF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KJ7qVbp5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796391079;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YXgsJolJKfRo6p2JUKO1314g0FxEaAEt6hzEBsZoEtc=;
	b=KJ7qVbp5w/NZTGc9R/Hjf9HjV4+BNTvwSTPMh/9MTQ1TvpiRXYzJi+YJUuonT4C6gsV1jN
	Ic7qwSg2kn+BvicwrCmmgc7J5VMAJpdM0m+PVQLyJvu2bq4HVDns0sXe4+D3eHomjw17oL
	mO/ivVIJoZIrvee9HCdLJ5tQcDFGSiA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-637-THWof9EaOSmjbRKOWPObmw-1; Fri,
 4 Dec 2026 13:31:16 +0000
X-MC-Unique: THWof9EaOSmjbRKOWPObmw-1
X-Mimecast-MFC-AGG-ID: THWof9EaOSmjbRKOWPObmw_1796391075
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AD95618A9C71
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:31:15 +0000 (UTC)
Received: from vmojzis-thinkpadt14gen4.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 02E7F18019C3
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:31:14 +0000 (UTC)
From: Vit Mojzis <vmojzis@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH 2/2] checkpolicy,libsepol: add type alias enablement regression tests
Date: Fri,  4 Dec 2026 14:30:18 +0100
Message-ID: <20261204133043.1270852-2-vmojzis@redhat.com>
In-Reply-To: <20261204133043.1270852-1-vmojzis@redhat.com>
References: <20261204133043.1270852-1-vmojzis@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Extend the is_id_enabled() unit test so that an alias uses a distinct
s.value from its primary type.  The previous test always gave the alias
the primary's value, so it did not exercise the alias lookup.

Add a link-time regression test that reuses the small base policy from
the checkpolicy tests and a set of modules that require or use a type
alias declared by another module.  It covers four cases: a global alias
requirement, an optional block guarded by an alias requirement, the else
branch of such a block, and a neverallow inside it.  The policy modules
are kept as source files under typealias-link/modules/.

Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
Co-authored-by: DeepSeek V4.1 Flash
---
 checkpolicy/tests/test_type_enabled.c         |   5 +-
 libsepol/tests/Makefile                       |   8 +-
 .../typealias-link/modules/typealias_hard.te  |  11 +
 .../modules/typealias_neverallow.te           |  19 ++
 .../modules/typealias_optional.te             |  17 ++
 .../modules/typealias_optional_else.te        |  21 ++
 .../modules/typealias_primary.te              |  12 ++
 libsepol/tests/typealias-link/run.sh          | 190 ++++++++++++++++++
 8 files changed, 281 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_hard.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_neverallow.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_optional.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_optional_else.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_primary.te
 create mode 100755 libsepol/tests/typealias-link/run.sh

diff --git a/checkpolicy/tests/test_type_enabled.c b/checkpolicy/tests/test_type_enabled.c
index c05feb13..6f867efc 100644
--- a/checkpolicy/tests/test_type_enabled.c
+++ b/checkpolicy/tests/test_type_enabled.c
@@ -25,9 +25,12 @@ int main(void)
 	assert(hashtab_insert(p.p_types.table, name, &type) == 0);
 	p.decl_val_to_struct = index;
 	/* Types, attributes, and aliases use the declared bitmap, not merely
-	 * the presence of an enabled block in the mixed scope list. */
+	 * the presence of an enabled block in the mixed scope list.  An alias
+	 * has its own s.value while its declaration is recorded under the
+	 * primary type's value. */
 	for (unsigned int flavor = TYPE_TYPE; flavor <= TYPE_ALIAS; flavor++) {
 		type.flavor = flavor;
+		type.s.value = (flavor == TYPE_ALIAS) ? 2 : 1;
 		for (unsigned int enabled = 0; enabled < 8; enabled++)
 			for (unsigned int declared = 0; declared < 8;
 			     declared++) {
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index a47b452d..309c7f9e 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -78,4 +78,10 @@ regression/test_conditional_count: regression/test_conditional_count.c $(LIBSEPO
 test-conditional-count: regression/test_conditional_count
 	./regression/test_conditional_count
 
-.PHONY: all policies clean test test-conditional-count
+# Regression test for type alias enablement in linked modular policy.
+# Needs checkmodule, checkpolicy, semodule_package, semodule_link and
+# semodule_expand, so it is not part of the CUnit test run.
+test-typealias-link:
+	./typealias-link/run.sh
+
+.PHONY: all policies clean test test-conditional-count test-typealias-link
diff --git a/libsepol/tests/typealias-link/modules/typealias_hard.te b/libsepol/tests/typealias-link/modules/typealias_hard.te
new file mode 100644
index 00000000..9cafbc9b
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_hard.te
@@ -0,0 +1,11 @@
+module typealias_hard 1.0;
+
+# A global requirement on an alias.  Without the fix this requirement is
+# reported as unmet and semodule_link refuses to link the module, even though
+# the alias is declared by typealias_primary.
+require {
+	type typealias_alias_t;
+	class CLASS1 { PERM1 };
+}
+
+allow typealias_alias_t typealias_alias_t:CLASS1 PERM1;
diff --git a/libsepol/tests/typealias-link/modules/typealias_neverallow.te b/libsepol/tests/typealias-link/modules/typealias_neverallow.te
new file mode 100644
index 00000000..e0f1c645
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_neverallow.te
@@ -0,0 +1,19 @@
+module typealias_neverallow 1.0;
+
+require {
+	class CLASS1 { PERM1 };
+}
+
+type typealias_nv_t;
+
+# This allow violates the neverallow below.  The neverallow only applies if
+# the optional block is enabled, which it must be because the alias exists.
+allow typealias_nv_t typealias_nv_t:CLASS1 PERM1;
+
+optional {
+	require {
+		type typealias_alias_t;
+	}
+
+	neverallow typealias_nv_t self:CLASS1 PERM1;
+}
diff --git a/libsepol/tests/typealias-link/modules/typealias_optional.te b/libsepol/tests/typealias-link/modules/typealias_optional.te
new file mode 100644
index 00000000..8166cf8f
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_optional.te
@@ -0,0 +1,17 @@
+module typealias_optional 1.0;
+
+require {
+	class CLASS1 { PERM1 };
+}
+
+# The alias requirement is met, so this block must stay enabled and
+# typealias_opt_t and its rule must be present in the expanded policy.
+optional {
+	require {
+		type typealias_alias_t;
+		class CLASS1 { PERM1 };
+	}
+
+	type typealias_opt_t;
+	allow typealias_opt_t typealias_opt_t:CLASS1 PERM1;
+}
diff --git a/libsepol/tests/typealias-link/modules/typealias_optional_else.te b/libsepol/tests/typealias-link/modules/typealias_optional_else.te
new file mode 100644
index 00000000..436479b4
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_optional_else.te
@@ -0,0 +1,21 @@
+module typealias_optional_else 1.0;
+
+require {
+	class CLASS1 { PERM1 };
+}
+
+type typealias_else_t;
+
+# The optional requirement on the alias is met, so the optional branch must be
+# taken and the else branch must not be.
+optional {
+	require {
+		type typealias_alias_t;
+		class CLASS1 { PERM1 };
+	}
+
+	type typealias_optelse_t;
+	allow typealias_optelse_t typealias_optelse_t:CLASS1 PERM1;
+} else {
+	allow typealias_else_t typealias_else_t:CLASS1 PERM1;
+}
diff --git a/libsepol/tests/typealias-link/modules/typealias_primary.te b/libsepol/tests/typealias-link/modules/typealias_primary.te
new file mode 100644
index 00000000..578f6bf7
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_primary.te
@@ -0,0 +1,12 @@
+module typealias_primary 1.0;
+
+require {
+	class CLASS1 { PERM1 };
+}
+
+# The primary type and its alias.  Other modules refer to the alias, which is
+# what the regression fails to resolve.
+type typealias_primary_t;
+typealias typealias_primary_t alias typealias_alias_t;
+
+allow typealias_primary_t typealias_primary_t:CLASS1 PERM1;
diff --git a/libsepol/tests/typealias-link/run.sh b/libsepol/tests/typealias-link/run.sh
new file mode 100755
index 00000000..861f1e2a
--- /dev/null
+++ b/libsepol/tests/typealias-link/run.sh
@@ -0,0 +1,190 @@
+#!/bin/sh
+#
+# Regression test for type alias enablement when linking modular policy.
+#
+# The modules in modules/ require a type alias declared by another module.
+# is_id_enabled() must look the alias up under the primary type's value, so
+# that the requirement is met and optional blocks guarded by it stay enabled.
+#
+# The base policy is the small MLS policy used by the checkpolicy tests.
+#
+set -u
+
+BASEDIR=$(dirname -- "$0")
+ABS_BASEDIR=$(CDPATH= cd -- "${BASEDIR}" 2>/dev/null && pwd) || ABS_BASEDIR=
+if [ -n "${ABS_BASEDIR}" ]; then
+	BASEDIR="${ABS_BASEDIR}"
+fi
+
+TOP=$(CDPATH= cd -- "${BASEDIR}/../../.." && pwd)
+
+# Base policy from another test suite; BASE_CONF can override it.
+BASE_CONF=${BASE_CONF:-${TOP}/checkpolicy/tests/policy_minimal_mls.conf}
+
+CHECKMODULE=${CHECKMODULE:-checkmodule}
+CHECKPOLICY=${CHECKPOLICY:-checkpolicy}
+SEMODULE_PACKAGE=${SEMODULE_PACKAGE:-semodule_package}
+SEMODULE_LINK=${SEMODULE_LINK:-semodule_link}
+SEMODULE_EXPAND=${SEMODULE_EXPAND:-semodule_expand}
+
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/typealias-link.XXXXXX")
+PASS=0
+FAIL=0
+
+cleanup() {
+	rm -rf "${OUTDIR}"
+}
+trap cleanup EXIT
+
+pass()
+{
+	echo "==== $*"
+	PASS=$((PASS + 1))
+	echo ""
+}
+
+fail()
+{
+	echo "FAIL: $*" >&2
+	FAIL=$((FAIL + 1))
+}
+
+fatal()
+{
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+show_log()
+{
+	[ -f "$1" ] && sed 's/^/    /' "$1"
+}
+
+build()
+{
+	if [ ! -f "${BASE_CONF}" ]; then
+		fatal "base policy not found: ${BASE_CONF}"
+	fi
+
+	if ! "${CHECKMODULE}" -M -U allow "${BASE_CONF}" \
+		-o "${OUTDIR}/base.mod" >"${OUTDIR}/build.log" 2>&1 ||
+	   ! "${SEMODULE_PACKAGE}" -o "${OUTDIR}/base.pp" \
+		-m "${OUTDIR}/base.mod" >>"${OUTDIR}/build.log" 2>&1; then
+		show_log "${OUTDIR}/build.log"
+		fatal "could not build the base policy"
+	fi
+
+	for module in typealias_primary typealias_hard typealias_optional \
+		      typealias_optional_else typealias_neverallow; do
+		if ! "${CHECKMODULE}" -M -m "${BASEDIR}/modules/${module}.te" \
+			-o "${OUTDIR}/${module}.mod" >>"${OUTDIR}/build.log" 2>&1 ||
+		   ! "${SEMODULE_PACKAGE}" -o "${OUTDIR}/${module}.pp" \
+			-m "${OUTDIR}/${module}.mod" >>"${OUTDIR}/build.log" 2>&1; then
+			show_log "${OUTDIR}/build.log"
+			fatal "could not build module ${module}"
+		fi
+	done
+}
+
+link()
+{
+	out=$1
+	shift
+	"${SEMODULE_LINK}" -o "${out}" "${OUTDIR}/base.pp" "$@" \
+		>"${out}.log" 2>&1
+}
+
+expand()
+{
+	"${SEMODULE_EXPAND}" "$1" "$2" >"$2.log" 2>&1
+}
+
+dump()
+{
+	"${CHECKPOLICY}" -b -M -F -o "$2" "$1" >"$2.log" 2>&1
+}
+
+# expect_line <dump> <extended regex> <message>
+expect_line()
+{
+	if grep -qE -- "$2" "$1"; then
+		pass "$3"
+	else
+		fail "$3"
+	fi
+}
+
+# refute_line <dump> <extended regex> <message>
+refute_line()
+{
+	if grep -qE -- "$2" "$1"; then
+		fail "$3"
+	else
+		pass "$3"
+	fi
+}
+
+build
+
+# 1. A module with a global requirement on an alias must link, even though
+#    the module declaring the alias comes later on the command line.
+if link "${OUTDIR}/global.lnk" "${OUTDIR}/typealias_hard.pp" \
+	"${OUTDIR}/typealias_primary.pp"; then
+	pass "global requirement on a type alias was resolved"
+else
+	fail "global requirement on a type alias was not resolved"
+	show_log "${OUTDIR}/global.lnk.log"
+fi
+
+# 2. An optional block guarded by an alias requirement must stay enabled.
+if link "${OUTDIR}/optional.lnk" "${OUTDIR}/typealias_primary.pp" \
+	"${OUTDIR}/typealias_optional.pp" &&
+   expand "${OUTDIR}/optional.lnk" "${OUTDIR}/optional.bin" &&
+   dump "${OUTDIR}/optional.bin" "${OUTDIR}/optional.conf"; then
+	expect_line "${OUTDIR}/optional.conf" '^type typealias_opt_t;' \
+		"optional block guarded by an alias requirement was kept"
+	expect_line "${OUTDIR}/optional.conf" '^allow typealias_opt_t ' \
+		"rules in the alias-guarded optional block were kept"
+else
+	fail "optional block guarded by an alias requirement was dropped"
+	show_log "${OUTDIR}/optional.lnk.log"
+	show_log "${OUTDIR}/optional.bin.log"
+	show_log "${OUTDIR}/optional.conf.log"
+fi
+
+# 3. The optional branch must be taken and the else branch must not be.
+if link "${OUTDIR}/else.lnk" "${OUTDIR}/typealias_primary.pp" \
+	"${OUTDIR}/typealias_optional_else.pp" &&
+   expand "${OUTDIR}/else.lnk" "${OUTDIR}/else.bin" &&
+   dump "${OUTDIR}/else.bin" "${OUTDIR}/else.conf"; then
+	expect_line "${OUTDIR}/else.conf" '^type typealias_optelse_t;' \
+		"optional branch guarded by an alias requirement was kept"
+	refute_line "${OUTDIR}/else.conf" '^allow typealias_else_t ' \
+		"else branch of an alias-guarded optional block was not taken"
+else
+	fail "optional/else policy mishandled an alias requirement"
+	show_log "${OUTDIR}/else.lnk.log"
+	show_log "${OUTDIR}/else.bin.log"
+	show_log "${OUTDIR}/else.conf.log"
+fi
+
+# 4. A neverallow in the alias-guarded optional block must still be enforced.
+if ! link "${OUTDIR}/neverallow.lnk" "${OUTDIR}/typealias_primary.pp" \
+	"${OUTDIR}/typealias_neverallow.pp"; then
+	fail "could not link the neverallow modules"
+	show_log "${OUTDIR}/neverallow.lnk.log"
+elif expand "${OUTDIR}/neverallow.lnk" "${OUTDIR}/neverallow.bin"; then
+	fail "neverallow in an alias-guarded optional block was bypassed"
+	show_log "${OUTDIR}/neverallow.bin.log"
+elif grep -qi 'neverallow violated' "${OUTDIR}/neverallow.bin.log"; then
+	pass "neverallow in an alias-guarded optional block was enforced"
+else
+	fail "neverallow expansion failed for an unrelated reason"
+	show_log "${OUTDIR}/neverallow.bin.log"
+fi
+
+echo "typealias-link: ${PASS} passed, ${FAIL} failed"
+if [ "${FAIL}" -ne 0 ]; then
+	exit 1
+fi
+exit 0
-- 
2.56.1

