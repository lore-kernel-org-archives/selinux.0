Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492100;
	b=oH+tetFx3C6boJOYGsHOAvKg/6oz+4rNDIczd2j+mQ+mW5zz1N8gSzi88xLf6Kq5q3Xv
	 FuDqe1GI50FJsRvGUzXjIQSKivev9N/V0OUhA5Yu4aEC3Vc3DfJO2jR/y4X/LGLZKrtb6
	 HP5zFZy0rDXfKhNHQS5695U3Ok1JPZPVyvbNEA7nj44M2y0ICpc+qpQck0sGZMmzlAkHM
	 5nURQ/rKZ8Hmz7NAfYOEwnGo/cXff1KCxNqtakg5VgHK8oC3ZdO9Rm5bM3YFFm9ehRwIC
	 r8yuxSVrqXMQAETjuCEXzsD7gIYRu7QMd73z/q5zHViXiPNRbsrd9Q4tXfzNcDcaPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHayIITmUvRBXc09Suh5677DvFs6MuhhYsbr4baF0pE=;
	b=PlIsJnp9NX39bWBZ3FOa28qJA8JhCsx7xN6MlzYAmbjRnrAzZUe7WjAibTPqRqqFAF3s
	 XknnGjXXynksXcdR4gDL4Gx9337h/QFwc+7LI4jTbhL0kw9XLdhWqU23N3dpVIbktB7qs
	 9MTpV+/soJBczuaInSzQsssV+zO/IUzFoocvZBVVqjjXMHJtGcdQw/wXUbJrpOrOm+x9t
	 hCb7Ra+yoyDvIvxrXo8rgPsxK76TS7r0Tkk/d6wIy2g4C93KFyCzNEbdQvzeXewafuAS+
	 rG5moJnZHBhGuMgGqksQiLYyDW5D3CVi6wvrFgWaYfJyJXsU3Z87wy7MSS7ZBz+SDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1LC52fW;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625E7606A69E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625E7606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1LC52fW
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-96409406075so169538985a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492099; x=1799096899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHayIITmUvRBXc09Suh5677DvFs6MuhhYsbr4baF0pE=;
        b=A1LC52fWj8pOidR821Ai6k4vYhxKvvi3b0InHfxetpV/RadvlJRWtgblQHoS3PUhL1
         BCwIrbjp6OHpOiXsPdkT41cyXHnW1sEovvqzDuNcRJkJMN0WdulyN1Xdtg/fH7s0oGK/
         d2jtYQa0oz27+P7YZqT8KYhluHKvzee+hTdKzV+EvauG7zqRF0MlTQDzJ9cxxAgcMeEj
         obmutRBCiXJKNLtagXbttZAsUVvJMIOMJpNXDTTS/B3yXONFxVpGaR7WStVU5A8SY3To
         aWPDgq1/jSEfDJT7dckgUKKHTv2zk6R48/iQGjM2xwJJE59WHGo3kzERk5XKJkaYphGb
         uYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492099; x=1799096899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHayIITmUvRBXc09Suh5677DvFs6MuhhYsbr4baF0pE=;
        b=fOtZBAMz7sYzR2iGLQ/ye7YapFzZIOv4kXemOdvu8e2F3m87IO8UH7C51A7o+xRcsA
         pGZPtSK4SXMBIpBS/5dsT2IsSQveonNl9KF6yYTxc7MN3GfMwRPztuTJsZSrFJz0sz6n
         lA1WgsntNuH8x0uE8mqBKWWDT4BgZ8FjYVQ2/ASH1Pxx/n8OhCfmfihTgvjGUnbV4AQ7
         RCUwcpW8vKaY2jXoFm3R+J1xWMYbsn0K9U70m/BlV5MSK2wPCVIrDqCargnCLOl8MsQh
         0vG47da7aGlbl2gXoafPHAa1HlgDH1Sxr2vqqsO+xXkrD7dx7ye2hUiO4H+lja1E1HYv
         fwmQ==
X-Gm-Message-State: AB4q+uHwmKUNAp75kZjzlcyvR6S0kNRQ0CTL7h3/tkEh7vuwu8RPO5oo
	qJOAf+fNMZXN7Z2gZWnSQWMkI33XA3GUlpHNmQB1ytwsND60KN13qaQYLKePpNft
X-Gm-Gg: AZFdTZdwa8VBLNpjuHRBEBPHZsYzR5Hc8+nVRSd6NKABQ+PPiWb02tHx+i7PRQy39WZ
	HwNLYUbxHNLuhg9XiIUNayZXjS4gdn5BQ6kgrpX63EMfrDfri8pvanP0R+4QLME5qa3WUx6wb8S
	MjblsC9TDFBVK4bHUk6pMnD6GsJgSmD29gQd0r41hGqladVyGRoZ1Byg/FX2I3DzzMQTPsqULyR
	UZhJW/dr3tebcte82JAFxm+9gHNRjLsDRkomR4UYxmP7aTn6uAe3HgbnaAS9xuAhhW/VFnJ/m3I
	gUFUA88MfRRFc+skXKySPTdj2NzkiG4J+h6uRDK5nTTBQ1jv5cE8uLInGFN4RD1ZKhyP5Ha2/aC
	hshm9+2CamOG+qIFG5yRDugaP4bon5Y9OM2g5rDnIiWuorcgnGoqnfakdH0YQ2f+QvzvbzeCXQs
	Usc1rrl9X9OqGWyLlc1FltCyE+pg7STwhW37A9eW6LxPXY4ImmT96S9VFBYSJLui2IOC0Q85mZ1
	/RFJ0vl0+SdSlYyRecasz4JIzA4IQLXUpgtbUxlJnu7XeYvUMbfYUolv7tItwIhYBPIWJV/Xb2a
	hIbhl9vJJ5oPnAeHK+ddjdxQRJk7+CqDrLQrreLB+Oe3NVWoLBH1MZj/K1sp9jqzaJnU34E9dmW
	XcRqT+nH52dZ+MVXk7u86EgoOVmgO0NGQHsQ0vbYqRoDcnJMsSZ189d7e9vo/62YY+ScUqXrCm8
	ZFup0gdxPY8Dt7z2ZnsZVrEZFoYGwX8zar6pyLtq7yubergaSCRMRtIDCPUAU06/u6cyuJ
X-Received: by 2002:a05:620a:4409:b0:949:70ec:7e98 with SMTP id af79cd13be357-9562ad92145mr3720906685a.40.1798492099458;
        Mon, 28 Dec 2026 13:08:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 116/423] libsepol: do not generate the same CIL names for different modules
Date: Mon, 28 Dec 2026 16:01:07 -0500
Message-ID: <20261228210648.3758819-116-stephen.smalley.work@gmail.com>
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

The names that the conversion of a module to CIL generates start with
the name of the module: <module>_typeattr_<n> for the attribute that
stands for a type set with "-", "*" or "~", and in the same way the
role attributes, the optional blocks and what stands for the
requirements of an optional block.  hll/pp converts one module in a
run and numbers from 1, so the names of two modules differ only in the
module name.  fix_module_name() replaced every character of it that is
not a letter or a digit by "_", so the modules site-keys, site.keys and
site_keys, which are three modules to semodule, generated the same
names.  With

    allow { domain -browser_t } bank_key_t:file read;

in the module site-keys and

    allow { domain -mail_t } mail_spool_t:file read;

in the module site_keys, each module declares site_keys_typeattr_1.
CIL accepts the second declaration since commit 4b5abdcd3179
("libsemanage: Optionally allow duplicate declarations"), unless
semanage.conf has multiple-decls = false, and the attribute gets the
types of both sets.  semodule installs the two modules without a
message, and the policy allows browser_t to read bank_key_t files and
mail_t to read mail_spool_t files.  With multiple-decls = false the
second module is refused as a re-declaration of the type attribute,
and with either setting when both modules require a boolean in an
optional block, as a re-declaration of the macro
<module>_cil_gen_require.

Convert the name one-to-one: keep letters, digits and "_", and write
any other character as "-" and its two hexadecimal digits.  "-" is
valid in a CIL name and is converted as well, since it could not be
told from the one that starts such a pair.  site-keys now generates
site-2Dkeys_typeattr_1 and site.keys site-2Ekeys_typeattr_1.  For a
module name of letters, digits and "_" the generated names stay as
they are.

The converted name replaced the name in the policydb of the caller.
The new one would be converted again by a second call, so the policydb
has its own name back when sepol_module_policydb_to_cil() returns.

The generated attributes are kept in the kernel policy.  A policy with
site-2Dkeys_typeattr_1 was written out by checkpolicy -F and by
checkpolicy -C and built again from both.

libsemanage keeps the CIL of a module until the module is installed
again or semodule is run with -C.  A store that had site-keys before
this change therefore still has the old names for it: where it holds
site_keys as well, or gets it later, the two sets stay merged until

    semodule -B -C

has converted the modules again.  The change does not make two modules
share a name that did not before: a name that changes gets a "-", and
the old names have none.

Not changed: a base module has no name and generates its names with
"base", as does a module that is called base.

Reference: ANT-2026-KI8L0YF0
Fixes: 893851c0a146 ("policycoreutils: add a HLL compiler to convert policy packages (.pp) to CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  | 44 +++++++--
 .../policies/test-module-to-cil/name-dot.conf | 15 ++++
 .../test-module-to-cil/name-hyphen.conf       | 15 ++++
 .../test-module-to-cil/name-underscore.conf   | 15 ++++
 libsepol/tests/test-module-to-cil.c           | 89 +++++++++++++++++++
 5 files changed, 171 insertions(+), 7 deletions(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/name-dot.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/name-hyphen.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/name-underscore.conf

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index ef50f3fef830..98c203b5ef7c 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -4573,9 +4573,11 @@ static int generate_gen_require_attribute(void)
 	return 0;
 }
 
-static int fix_module_name(struct policydb *pdb)
+static int fix_module_name(struct policydb *pdb, char **module_name)
 {
-	char *letter;
+	static const char hex[] = "0123456789ABCDEF";
+	const char *letter;
+	char *name, *out;
 	int rc = -1;
 
 	// The base module doesn't have its name set, but we use that for some
@@ -4592,15 +4594,37 @@ static int fix_module_name(struct policydb *pdb)
 		}
 	}
 
-	// CIL is more restrictive in module names than checkmodule. Convert bad
-	// characters to underscores
+	// CIL is more restrictive in module names than checkmodule, and the
+	// autogenerated names of two modules differ only where the names of
+	// the modules do. Keep letters, digits and underscores and write any
+	// other character, '-' included, as '-' and its two hex digits, so
+	// that different module names stay different.
+	name = malloc(3 * strlen(pdb->name) + 1);
+	if (name == NULL) {
+		ERR(NULL, "Out of memory");
+		rc = -1;
+		goto exit;
+	}
+
+	out = name;
 	for (letter = pdb->name; *letter != '\0'; letter++) {
-		if (isalnum((unsigned char)*letter)) {
+		unsigned char c = *letter;
+
+		if (isalnum(c) || c == '_') {
+			*out++ = c;
 			continue;
 		}
 
-		*letter = '_';
+		*out++ = '-';
+		*out++ = hex[c >> 4];
+		*out++ = hex[c & 0xf];
 	}
+	*out = '\0';
+
+	// Only the CIL gets the converted name, which would be converted to
+	// yet another name the next time. The caller gets the module name back.
+	*module_name = pdb->name;
+	pdb->name = name;
 
 	return 0;
 exit:
@@ -4609,6 +4633,7 @@ exit:
 
 int sepol_module_policydb_to_cil(FILE *fp, struct policydb *pdb, int linked)
 {
+	char *module_name = NULL;
 	int rc = -1;
 
 	out_file = fp;
@@ -4626,7 +4651,7 @@ int sepol_module_policydb_to_cil(FILE *fp, struct policydb *pdb, int linked)
 		goto exit;
 	}
 
-	rc = fix_module_name(pdb);
+	rc = fix_module_name(pdb, &module_name);
 	if (rc != 0) {
 		goto exit;
 	}
@@ -4715,6 +4740,11 @@ exit:
 	role_list_destroy();
 	typealias_list_destroy();
 
+	if (module_name != NULL) {
+		free(pdb->name);
+		pdb->name = module_name;
+	}
+
 	return rc;
 }
 
diff --git a/libsepol/tests/policies/test-module-to-cil/name-dot.conf b/libsepol/tests/policies/test-module-to-cil/name-dot.conf
new file mode 100644
index 000000000000..7905db61f7ab
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/name-dot.conf
@@ -0,0 +1,15 @@
+module site.keys 1.0;
+
+require {
+	class file { read write };
+}
+
+attribute dot_a;
+
+type dot_pos_t, dot_a;
+type dot_neg_t, dot_a;
+type dot_obj_t;
+
+# A type set with an excluded type is converted to an attribute with a
+# generated name that starts with the name of the module.
+allow { dot_a -dot_neg_t } dot_obj_t : file write;
diff --git a/libsepol/tests/policies/test-module-to-cil/name-hyphen.conf b/libsepol/tests/policies/test-module-to-cil/name-hyphen.conf
new file mode 100644
index 000000000000..3a917b1e3320
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/name-hyphen.conf
@@ -0,0 +1,15 @@
+module site-keys 1.0;
+
+require {
+	class file { read write };
+}
+
+attribute hyphen_a;
+
+type hyphen_pos_t, hyphen_a;
+type hyphen_neg_t, hyphen_a;
+type hyphen_obj_t;
+
+# A type set with an excluded type is converted to an attribute with a
+# generated name that starts with the name of the module.
+allow { hyphen_a -hyphen_neg_t } hyphen_obj_t : file write;
diff --git a/libsepol/tests/policies/test-module-to-cil/name-underscore.conf b/libsepol/tests/policies/test-module-to-cil/name-underscore.conf
new file mode 100644
index 000000000000..2ad03db9de5e
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/name-underscore.conf
@@ -0,0 +1,15 @@
+module site_keys 1.0;
+
+require {
+	class file { read write };
+}
+
+attribute under_a;
+
+type under_pos_t, under_a;
+type under_neg_t, under_a;
+type under_obj_t;
+
+# A type set with an excluded type is converted to an attribute with a
+# generated name that starts with the name of the module.
+allow { under_a -under_neg_t } under_obj_t : file write;
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index 709cd1918f7f..7c9262884499 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -490,6 +490,89 @@ static void test_module_to_cil_typeset_negset_comp(void)
 	free(buf);
 }
 
+/* What stands for the module in the name of a generated type attribute */
+static char *typeattr_prefix(const char *cil)
+{
+	const char *end = strstr(cil, "_typeattr_");
+	const char *start = end;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(end);
+	while (start > cil && start[-1] != ' ' && start[-1] != '(')
+		start--;
+
+	return strndup(start, end - start);
+}
+
+/*
+ * The generated names start with the name of the module and are numbered
+ * from 1 in each module that hll/pp converts. They must not start the same
+ * for module names that differ only in characters that a CIL name cannot
+ * have, since CIL can merge two type attributes of the same name. In this
+ * program the numbers go on from one conversion to the next, so the test
+ * looks at the start of the names.
+ */
+static void test_module_to_cil_module_names(void)
+{
+	static const struct {
+		const char *policy;
+		const char *name;
+		const char *prefix;
+	} mods[] = {
+		/* a name of letters, digits and '_' is used as it is */
+		{ "name-underscore.conf", "site_keys", "site_keys" },
+		{ "name-hyphen.conf", "site-keys", "site-2Dkeys" },
+		{ "name-dot.conf", "site.keys", "site-2Ekeys" },
+	};
+	char *base_cil, *cil, *prefix;
+	size_t base_len, len;
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db = NULL;
+	policydb_t mod;
+	FILE *out;
+	unsigned int i;
+
+	base_cil = policy_to_cil(POLICY_BASE, "base-metreq.conf", &base_len);
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	CU_ASSERT_FATAL(cil_add_file(db, "base", base_cil, base_len) ==
+			SEPOL_OK);
+
+	for (i = 0; i < sizeof(mods) / sizeof(mods[0]); i++) {
+		if (test_load_policy(&mod, POLICY_MOD, mls,
+				     "test-module-to-cil", mods[i].policy))
+			CU_FAIL_FATAL("Failed to load policy");
+
+		cil = NULL;
+		out = open_memstream(&cil, &len);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+		CU_ASSERT(sepol_module_policydb_to_cil(out, &mod, 0) == 0);
+		CU_ASSERT_FATAL(fclose(out) == 0);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(cil);
+
+		/* the module itself keeps its name */
+		CU_ASSERT_STRING_EQUAL(mod.name, mods[i].name);
+		policydb_destroy(&mod);
+
+		prefix = typeattr_prefix(cil);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(prefix);
+		CU_ASSERT_STRING_EQUAL(prefix, mods[i].prefix);
+		free(prefix);
+
+		CU_ASSERT_FATAL(cil_add_file(db, mods[i].policy, cil, len) ==
+				SEPOL_OK);
+		free(cil);
+	}
+
+	/* the generated names are valid in CIL */
+	CU_ASSERT(cil_compile(db) == SEPOL_OK);
+	CU_ASSERT(cil_build_policydb(db, &pdb) == SEPOL_OK);
+
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+	free(base_cil);
+}
+
 int module_to_cil_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "module_to_cil_negset_without_positive",
@@ -528,5 +611,11 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "module_to_cil_module_names",
+				test_module_to_cil_module_names)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	return 0;
 }
-- 
2.56.1

