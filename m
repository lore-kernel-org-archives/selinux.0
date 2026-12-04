Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422944;
	b=vif7Q+vwdksOkQn5oEHZMmxJQKzViKsnN4qm8K4JwV8dtlbOCO6PT/9z6NP4ye6uzy/S
	 AXt6zYqrfOETJ3a6Q02vzlu3+xP65qGkUrxfDzaEEvu1yGXvbklrpvfRXQ/IqK0duyFhJ
	 okZpwakAAfvS+AjH0TfwzBC62F/8fJQXBu05Nnb1lF7SPaZny2RgqmnqK8FgpKWfCiKr+
	 6L6xgeA0UgIevmT0S3yBMDDS9pe36q4R/SEqEHqXW9yvpgWt62Yf5Fl5JMzIEXQ5ebaA/
	 gd33WOdBizjkABco5cG3h2dK/JWrwAQbdy9dK1kTAa1aEtLjMlsc84PdG3R1d0Jhvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422944;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=szJ3+K0KSplWRajow2L3PQhUQPAcnHGXTyPRawKH6sg=;
	b=MWL4G0lfxVboG7fmP9XQlQsX4ieyMd3rafS6U534AlkqnoBcycEcNpXkSo6vfJJ2qjGu
	 QlYCI85+yRImsaMnr5zka3oVot4r1KvXlSOtVl8/36Jd5iJ6D4aKyjmoJSI5ju3DOkeiG
	 mBTF9l6zSt+L7pHKl5Fy0CKcZSw30hql2WVeDqZU1qBui6BLeiqgHo9WCMISIS5dsoRIO
	 03FQu4eEuIwzrXtsbVkhoQ9WaUUy7bfpSzJFKG6LO9GSP0GQ30dg1AC0N/8o+ZuABIy2G
	 zEUQTaSQnqmaczr/HRlyXqNmh5PMfacN2pH1Av0Nai2BXesDe0/2Y5rb1K4lQ4jLoRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="gvdZOE/G";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47716606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 22:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47716606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gvdZOE/G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796422943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=szJ3+K0KSplWRajow2L3PQhUQPAcnHGXTyPRawKH6sg=;
	b=gvdZOE/GigvxecqLePsdLId4iOlHjffzno20yFYRqONcjk/yiipjqjZ2B9uK2izrqTzMIY
	fJy4+gbxU7cOyjJWunhjnof8rMjY3I5P9Z5hW9V3+gl3ljOs5DEsyQhm1cy1h6GaCdlMMu
	TOyQszNutd8umZztcTfvvgt4foedf38=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-683-HoUZ_A6COj65_4a9gNfYaw-1; Fri,
 4 Dec 2026 22:22:20 +0000
X-MC-Unique: HoUZ_A6COj65_4a9gNfYaw-1
X-Mimecast-MFC-AGG-ID: HoUZ_A6COj65_4a9gNfYaw_1796422939
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9066E18F5F24;
	Fri,  4 Dec 2026 22:22:19 +0000 (UTC)
Received: from vmojzis-thinkpadt14gen4.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 694981955E90;
	Fri,  4 Dec 2026 22:22:18 +0000 (UTC)
From: Vit Mojzis <vmojzis@redhat.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [PATCH 2/3] checkpolicy,libsepol: add type alias enablement regression tests
Date: Fri,  4 Dec 2026 22:56:43 +0100
Message-ID: <20261204222139.1488541-3-vmojzis@redhat.com>
In-Reply-To: <20261204222139.1488541-1-vmojzis@redhat.com>
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Extend the is_id_enabled() unit test to cover type and attribute
declarations, TYPE_ALIAS datums, and TYPE_TYPE datums with a clear
primary flag.  The aliases use a distinct s.value from their primary, so
the test now exercises the last-block lookup instead of accidentally
matching the primary's declared bit.

Add a link-time regression test that reuses the small modular base policy
from the libsepol test-deps tests and a set of modules that require or use
a type alias declared by another module.  It covers a global alias
requirement, an optional block guarded by an alias requirement, the else
branch of such a block, a neverallow inside it, and a typealias that must
not satisfy a requirement on its primary type.  A monolithic reproducer
from Stephen Smalley checks that a block declaring the primary type cannot
satisfy its own requirement on the alias.  The reproducer and its binary
module adaptation keep the original identifiers (class file, read, write,
anchor_t, name_t, prime_t, missing_t).  The policy modules are kept as
source files under typealias-link/modules/.

Run the test from the libsepol tests test target so it is part of the
suite executed under scripts/env_use_destdir.  Pass the in-tree
checkmodule, checkpolicy and semodule-utils binaries so the test exercises
the just-built tools instead of whatever is on PATH, and skip when they
are not available.

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
Co-authored-by: DeepSeek V4.1 Flash
---
 checkpolicy/tests/test_type_enabled.c         |  31 +-
 libsepol/tests/Makefile                       |  13 +-
 .../modules/typealias_alias_requirement.te    |  32 +++
 .../modules/typealias_global_requirement.te   |  11 +
 .../modules/typealias_optional_else.te        |  21 ++
 .../modules/typealias_optional_neverallow.te  |  19 ++
 .../modules/typealias_optional_requirement.te |  17 ++
 .../modules/typealias_primary_declaration.te  |  12 +
 .../modules/typealias_primary_requirement.te  |  36 +++
 libsepol/tests/typealias-link/run.sh          | 268 ++++++++++++++++++
 .../typealias_alias_requirement.conf          |  28 ++
 11 files changed, 482 insertions(+), 6 deletions(-)
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_alias_requirement.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_global_requirement.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_optional_else.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_optional_neverallow.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_optional_requirement.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_primary_declaration.te
 create mode 100644 libsepol/tests/typealias-link/modules/typealias_primary_requirement.te
 create mode 100755 libsepol/tests/typealias-link/run.sh
 create mode 100644 libsepol/tests/typealias-link/typealias_alias_requirement.conf

diff --git a/checkpolicy/tests/test_type_enabled.c b/checkpolicy/tests/test_type_enabled.c
index c05feb13..f27fba80 100644
--- a/checkpolicy/tests/test_type_enabled.c
+++ b/checkpolicy/tests/test_type_enabled.c
@@ -17,6 +17,17 @@ int main(void)
 	char name[] = "test_type";
 	const uint32_t orders[][3] = { { 1, 2, 3 }, { 1, 3, 2 }, { 2, 1, 3 },
 				       { 2, 3, 1 }, { 3, 1, 2 }, { 3, 2, 1 } };
+	const struct {
+		unsigned char flavor;
+		uint32_t s_value;
+		uint32_t primary;
+		int alias;
+	} kinds[] = {
+		{ TYPE_TYPE, 1, 1, 0 },
+		{ TYPE_ATTRIB, 1, 1, 0 },
+		{ TYPE_ALIAS, 2, 1, 1 },
+		{ TYPE_TYPE, 1, 0, 1 },
+	};
 	unsigned int cases = 0;
 
 	assert(symtab_init(&p.scope[SYM_TYPES], 16) == 0);
@@ -24,10 +35,13 @@ int main(void)
 	assert(hashtab_insert(p.scope[SYM_TYPES].table, name, &scope) == 0);
 	assert(hashtab_insert(p.p_types.table, name, &type) == 0);
 	p.decl_val_to_struct = index;
-	/* Types, attributes, and aliases use the declared bitmap, not merely
-	 * the presence of an enabled block in the mixed scope list. */
-	for (unsigned int flavor = TYPE_TYPE; flavor <= TYPE_ALIAS; flavor++) {
-		type.flavor = flavor;
+	/* Types and attributes require an enabled block whose declared bitmap
+	 * contains the symbol.  Aliases cannot be declared more than once, so
+	 * only the last (declaring) block in the scope list matters. */
+	for (unsigned int k = 0; k < sizeof(kinds) / sizeof(kinds[0]); k++) {
+		type.flavor = kinds[k].flavor;
+		type.s.value = kinds[k].s_value;
+		type.primary = kinds[k].primary;
 		for (unsigned int enabled = 0; enabled < 8; enabled++)
 			for (unsigned int declared = 0; declared < 8;
 			     declared++) {
@@ -43,12 +57,19 @@ int main(void)
 				}
 				for (unsigned int order = 0; order < 6;
 				     order++) {
+					unsigned int expected;
+
 					for (unsigned int i = 0; i < 3; i++)
 						ids[i] = orders[order][i];
+					if (kinds[k].alias)
+						expected = !!(enabled &
+							(1U << (ids[2] - 1)));
+					else
+						expected = !!(enabled & declared);
 					scope.scope = SCOPE_DECL;
 					assert(is_id_enabled(name, &p,
 							     SYM_TYPES) ==
-					       !!(enabled & declared));
+					       expected);
 					scope.scope = SCOPE_REQ;
 					assert(is_id_enabled(name, &p,
 							     SYM_TYPES) == 0);
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index a47b452d..a3825721 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -71,6 +71,7 @@ test: $(EXE) $(policies) test-conditional-count
 	$(ENV) -i $(MKDIR) -p policies/test-downgrade
 	../../checkpolicy/checkpolicy -M policies/test-cond/refpolicy-base.conf -o policies/test-downgrade/policy.hi	
 	./$(EXE)
+	$(MAKE) test-typealias-link
 
 regression/test_conditional_count: regression/test_conditional_count.c $(LIBSEPOL)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
@@ -78,4 +79,14 @@ regression/test_conditional_count: regression/test_conditional_count.c $(LIBSEPO
 test-conditional-count: regression/test_conditional_count
 	./regression/test_conditional_count
 
-.PHONY: all policies clean test test-conditional-count
+# Regression test for type alias enablement in linked policy.  It uses the
+# in-tree tools so that it exercises the just-built binaries.
+test-typealias-link: policies
+	CHECKMODULE=../../checkpolicy/checkmodule \
+	CHECKPOLICY=../../checkpolicy/checkpolicy \
+	SEMODULE_PACKAGE=../../semodule-utils/semodule_package/semodule_package \
+	SEMODULE_LINK=../../semodule-utils/semodule_link/semodule_link \
+	SEMODULE_EXPAND=../../semodule-utils/semodule_expand/semodule_expand \
+	./typealias-link/run.sh
+
+.PHONY: all policies clean test test-conditional-count test-typealias-link
diff --git a/libsepol/tests/typealias-link/modules/typealias_alias_requirement.te b/libsepol/tests/typealias-link/modules/typealias_alias_requirement.te
new file mode 100644
index 00000000..edb3aec9
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_alias_requirement.te
@@ -0,0 +1,32 @@
+module typealias_alias_requirement 1.0;
+
+# Binary module adaptation of the reproducer from
+# Stephen Smalley <stephen.smalley.work@gmail.com>.  The class and type names
+# are kept as in the original reproducer.
+require {
+	class file { read write };
+}
+
+type anchor_t;
+
+# This block requires the alias but also declares the alias's primary type.
+# The primary declaration must not be mistaken for an available alias.
+optional {
+	require {
+		type name_t;
+	}
+
+	type prime_t;
+	allow anchor_t self:file write;
+}
+
+# This is the only declaration of the alias, but the block is disabled
+# because missing_t is never declared.
+optional {
+	require {
+		type prime_t;
+		type missing_t;
+	}
+
+	typealias prime_t alias name_t;
+}
diff --git a/libsepol/tests/typealias-link/modules/typealias_global_requirement.te b/libsepol/tests/typealias-link/modules/typealias_global_requirement.te
new file mode 100644
index 00000000..eab40db5
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_global_requirement.te
@@ -0,0 +1,11 @@
+module typealias_global_requirement 1.0;
+
+# A global requirement on an alias.  Without the fix this requirement is
+# reported as unmet and semodule_link refuses to link the module, even though
+# the alias is declared by typealias_primary_declaration.
+require {
+	type typealias_alias_t;
+	class file { read write };
+}
+
+allow typealias_alias_t typealias_alias_t:file { read write };
diff --git a/libsepol/tests/typealias-link/modules/typealias_optional_else.te b/libsepol/tests/typealias-link/modules/typealias_optional_else.te
new file mode 100644
index 00000000..da430a30
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_optional_else.te
@@ -0,0 +1,21 @@
+module typealias_optional_else 1.0;
+
+require {
+	class file { read write };
+}
+
+type typealias_else_t;
+
+# The optional requirement on the alias is met, so the optional branch must be
+# taken and the else branch must not be.
+optional {
+	require {
+		type typealias_alias_t;
+		class file { read write };
+	}
+
+	type typealias_optelse_t;
+	allow typealias_optelse_t typealias_optelse_t:file { read write };
+} else {
+	allow typealias_else_t typealias_else_t:file { read write };
+}
diff --git a/libsepol/tests/typealias-link/modules/typealias_optional_neverallow.te b/libsepol/tests/typealias-link/modules/typealias_optional_neverallow.te
new file mode 100644
index 00000000..38d97d32
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_optional_neverallow.te
@@ -0,0 +1,19 @@
+module typealias_optional_neverallow 1.0;
+
+require {
+	class file { read write };
+}
+
+type typealias_nv_t;
+
+# This allow violates the neverallow below.  The neverallow only applies if
+# the optional block is enabled, which it must be because the alias exists.
+allow typealias_nv_t typealias_nv_t:file { read write };
+
+optional {
+	require {
+		type typealias_alias_t;
+	}
+
+	neverallow typealias_nv_t self:file { read write };
+}
diff --git a/libsepol/tests/typealias-link/modules/typealias_optional_requirement.te b/libsepol/tests/typealias-link/modules/typealias_optional_requirement.te
new file mode 100644
index 00000000..537fe203
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_optional_requirement.te
@@ -0,0 +1,17 @@
+module typealias_optional_requirement 1.0;
+
+require {
+	class file { read write };
+}
+
+# The alias requirement is met, so this block must stay enabled and
+# typealias_opt_t and its rule must be present in the expanded policy.
+optional {
+	require {
+		type typealias_alias_t;
+		class file { read write };
+	}
+
+	type typealias_opt_t;
+	allow typealias_opt_t typealias_opt_t:file { read write };
+}
diff --git a/libsepol/tests/typealias-link/modules/typealias_primary_declaration.te b/libsepol/tests/typealias-link/modules/typealias_primary_declaration.te
new file mode 100644
index 00000000..91c0c44a
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_primary_declaration.te
@@ -0,0 +1,12 @@
+module typealias_primary_declaration 1.0;
+
+require {
+	class file { read write };
+}
+
+# The primary type and its alias.  Other modules refer to the alias, which is
+# what the regression fails to resolve.
+type typealias_primary_declaration_t;
+typealias typealias_primary_declaration_t alias typealias_alias_t;
+
+allow typealias_primary_declaration_t typealias_primary_declaration_t:file { read write };
diff --git a/libsepol/tests/typealias-link/modules/typealias_primary_requirement.te b/libsepol/tests/typealias-link/modules/typealias_primary_requirement.te
new file mode 100644
index 00000000..05aec1ef
--- /dev/null
+++ b/libsepol/tests/typealias-link/modules/typealias_primary_requirement.te
@@ -0,0 +1,36 @@
+module typealias_primary_requirement 1.0;
+
+require {
+	class file { read write };
+}
+
+type primary_requirement_a_t;
+type primary_requirement_b_t;
+
+# The first block is disabled because the required type is never declared.
+optional {
+	require {
+		type primary_requirement_missing_t;
+	}
+
+	type primary_requirement_primary_t;
+}
+
+# A typealias must not count as a declaration of its primary type, so this
+# block cannot satisfy its own requirement and must be disabled.
+optional {
+	require {
+		type primary_requirement_primary_t;
+	}
+
+	typealias primary_requirement_primary_t alias primary_requirement_alias_t;
+}
+
+# This block depends on the disabled blocks above and must be disabled too.
+optional {
+	require {
+		type primary_requirement_primary_t;
+	}
+
+	allow primary_requirement_a_t primary_requirement_b_t:file { read write };
+}
diff --git a/libsepol/tests/typealias-link/run.sh b/libsepol/tests/typealias-link/run.sh
new file mode 100755
index 00000000..90cc37ae
--- /dev/null
+++ b/libsepol/tests/typealias-link/run.sh
@@ -0,0 +1,268 @@
+#!/bin/sh
+#
+# Regression tests for type alias enablement in linked policy.
+#
+# The modules in modules/ require a type alias declared by another module.
+# is_id_enabled() must resolve an alias by the block that declares it, so
+# that requirements on the alias are met only when that block is enabled.
+#
+# The typealias_alias_requirement module and the monolithic
+# typealias_alias_requirement.conf are based on reproducers from Stephen
+# Smalley <stephen.smalley.work@gmail.com>.
+#
+# The base policy is the modular test policy used by the test-deps tests.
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
+# Base policy from another test suite; BASE_CONF can override it.  The
+# test-deps policy is an m4 template, so use the preprocessed version built
+# by the tests Makefile.
+BASE_CONF=${BASE_CONF:-${TOP}/libsepol/tests/policies/test-deps/base-metreq.conf.mls}
+
+CHECKMODULE=${CHECKMODULE:-checkmodule}
+CHECKPOLICY=${CHECKPOLICY:-checkpolicy}
+SEMODULE_PACKAGE=${SEMODULE_PACKAGE:-semodule_package}
+SEMODULE_LINK=${SEMODULE_LINK:-semodule_link}
+SEMODULE_EXPAND=${SEMODULE_EXPAND:-semodule_expand}
+
+# The test needs the modular policy tools.  The Makefile passes paths to the
+# in-tree builds; skip when they are not available (for example when
+# semodule-utils is not built).
+for tool in "${CHECKMODULE}" "${CHECKPOLICY}" "${SEMODULE_PACKAGE}" \
+	    "${SEMODULE_LINK}" "${SEMODULE_EXPAND}"; do
+	if ! command -v "${tool}" >/dev/null 2>&1; then
+		echo "SKIP: typealias-link requires ${tool}"
+		exit 0
+	fi
+done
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
+	for module in typealias_primary_declaration \
+		      typealias_global_requirement \
+		      typealias_optional_requirement \
+		      typealias_optional_else \
+		      typealias_optional_neverallow \
+		      typealias_primary_requirement \
+		      typealias_alias_requirement; do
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
+if link "${OUTDIR}/global.lnk" "${OUTDIR}/typealias_global_requirement.pp" \
+	"${OUTDIR}/typealias_primary_declaration.pp"; then
+	pass "global requirement on a type alias was resolved"
+else
+	fail "global requirement on a type alias was not resolved"
+	show_log "${OUTDIR}/global.lnk.log"
+fi
+
+# 2. An optional block guarded by an alias requirement must stay enabled.
+if link "${OUTDIR}/optional.lnk" "${OUTDIR}/typealias_primary_declaration.pp" \
+	"${OUTDIR}/typealias_optional_requirement.pp" &&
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
+if link "${OUTDIR}/else.lnk" "${OUTDIR}/typealias_primary_declaration.pp" \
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
+if ! link "${OUTDIR}/neverallow.lnk" "${OUTDIR}/typealias_primary_declaration.pp" \
+	"${OUTDIR}/typealias_optional_neverallow.pp"; then
+	fail "could not link the neverallow modules"
+	show_log "${OUTDIR}/neverallow.lnk.log"
+elif expand "${OUTDIR}/neverallow.lnk" "${OUTDIR}/neverallow.bin"; then
+	fail "neverallow in an alias-guarded optional block was bypassed"
+	show_log "${OUTDIR}/neverallow.bin.log"
+elif grep -qiE 'violated by allow|neverallow failures occurred' \
+	"${OUTDIR}/neverallow.bin.log"; then
+	pass "neverallow in an alias-guarded optional block was enforced"
+else
+	fail "neverallow expansion failed for an unrelated reason"
+	show_log "${OUTDIR}/neverallow.bin.log"
+fi
+
+# 5. A typealias must not satisfy a requirement on its primary type.  The
+#    block declaring the primary is disabled, so the typealias block and the
+#    block using the primary must be disabled too.
+if link "${OUTDIR}/primary_requirement.lnk" \
+	"${OUTDIR}/typealias_primary_requirement.pp" &&
+   expand "${OUTDIR}/primary_requirement.lnk" "${OUTDIR}/primary_requirement.bin" &&
+   dump "${OUTDIR}/primary_requirement.bin" "${OUTDIR}/primary_requirement.conf"; then
+	refute_line "${OUTDIR}/primary_requirement.conf" \
+		'^type primary_requirement_primary_t;' \
+		"a typealias did not declare its primary type"
+	refute_line "${OUTDIR}/primary_requirement.conf" \
+		'^allow primary_requirement_a_t primary_requirement_b_t:' \
+		"a block requiring the undeclared primary type was disabled"
+else
+	fail "primary-requirement policy mishandled a typealias declaration"
+	show_log "${OUTDIR}/primary_requirement.lnk.log"
+	show_log "${OUTDIR}/primary_requirement.bin.log"
+	show_log "${OUTDIR}/primary_requirement.conf.log"
+fi
+
+# 6. The binary module linker must preserve an alias requirement's identity.
+#    Here the block declaring the alias is disabled, so the block requiring
+#    the alias and its rule must be dropped.  This mirrors the monolithic
+#    case below for the semodule_link/semodule_expand path.
+if link "${OUTDIR}/alias_requirement.lnk" "${OUTDIR}/typealias_alias_requirement.pp" &&
+   expand "${OUTDIR}/alias_requirement.lnk" "${OUTDIR}/alias_requirement.bin" &&
+   dump "${OUTDIR}/alias_requirement.bin" "${OUTDIR}/alias_requirement.conf"; then
+	refute_line "${OUTDIR}/alias_requirement.conf" \
+		'^allow anchor_t ' \
+		"a primary type declaration did not enable its type alias"
+else
+	fail "alias-requirement policy mishandled a typealias declaration"
+	show_log "${OUTDIR}/alias_requirement.lnk.log"
+	show_log "${OUTDIR}/alias_requirement.bin.log"
+	show_log "${OUTDIR}/alias_requirement.conf.log"
+fi
+
+# 7. Compile Stephen Smalley's monolithic reproducer directly with checkpolicy.
+#    The block that declares the primary type must not satisfy its own
+#    requirement on the alias, so neither the alias nor the guarded rule may
+#    survive.
+if "${CHECKPOLICY}" -o "${OUTDIR}/alias_requirement_checkpolicy.bin" \
+	"${BASEDIR}/typealias_alias_requirement.conf" \
+	>"${OUTDIR}/alias_requirement_checkpolicy.log" 2>&1 &&
+   "${CHECKPOLICY}" -b -F -o "${OUTDIR}/alias_requirement_checkpolicy.conf" \
+	"${OUTDIR}/alias_requirement_checkpolicy.bin" \
+	>>"${OUTDIR}/alias_requirement_checkpolicy.log" 2>&1; then
+	refute_line "${OUTDIR}/alias_requirement_checkpolicy.conf" \
+		'^allow anchor_t self:file.*write' \
+		"a primary type declaration did not enable its type alias"
+else
+	fail "monolithic policy mishandled a typealias declaration"
+	show_log "${OUTDIR}/alias_requirement_checkpolicy.log"
+fi
+
+echo "typealias-link: ${PASS} passed, ${FAIL} failed"
+if [ "${FAIL}" -ne 0 ]; then
+	exit 1
+fi
+exit 0
diff --git a/libsepol/tests/typealias-link/typealias_alias_requirement.conf b/libsepol/tests/typealias-link/typealias_alias_requirement.conf
new file mode 100644
index 00000000..0daad8dd
--- /dev/null
+++ b/libsepol/tests/typealias-link/typealias_alias_requirement.conf
@@ -0,0 +1,28 @@
+# Reproducer from Stephen Smalley <stephen.smalley.work@gmail.com>.
+#
+# The first optional block requires the alias, declares the alias's primary
+# type and adds a rule.  The second block is the only declaration of the
+# alias, but it is disabled because its missing_t requirement cannot be met.
+# The first block therefore has to be disabled as well and its rule must not
+# appear in the final policy.
+class file
+sid kernel
+class file { read write }
+type anchor_t;
+allow anchor_t self:file read;
+
+optional {
+	require { type name_t; }
+	type prime_t;
+	allow anchor_t self:file write;
+}
+
+optional {
+	require { type prime_t; type missing_t; }
+	typealias prime_t alias name_t;
+}
+
+role role_r;
+role role_r types anchor_t;
+user user_u roles role_r;
+sid kernel user_u:role_r:anchor_t
-- 
2.56.1

