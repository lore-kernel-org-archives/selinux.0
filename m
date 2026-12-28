Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492101;
	b=AKdFGxGkeV4OWrdLoeOahDlz7bXzHCrV6yYtbY+PE1qAgdpN/XhtOe/4JGb3wIdNkPWE
	 yPQLogNRjXdesgYDAO/mHZvC60NV0j6OLfAyOzosb28CagJooCFVkGz1OVgf0/+IyVksw
	 auM9LsuUxumxljXceXDT4sYa+mHFmQ/x0ZFc6JFXDrYc/7Gukg8OYBeN7j6mXtnko8KiM
	 eSXEC6f4n3OwydecEZugv5B7zdaV/fiJv9JPevHLrwzf65bkCiVXf8EmORCfKFzIZYpXf
	 MVHKfkvrjpEelfLmVZuqm4kyc1vN5qpX3PuZn99jvzO3V8B3XDO1T+z04o5ssXEeiEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+KNqszuzboyUTbeddM1UOiQ+gPdJSJCjD/4lkW9PCBw=;
	b=YbKOSoqGRgkz/JmbeQZurtFzqESeN3Civtkc5sK/cnq/F4v62B0mbVjaTSeK21zmazl2
	 tBiiLlRzeSMotkKa1VVlrTBnisoZl7xfNKnoIVUPxkaaAYeRBOZrktkE/kOEN57VA750g
	 HHyVXVyAc2hwKmeziKWRVmH6Ig1QOPogMRxcGA8UixG9phmimXi+AYdwtlOHwA7Sn8e9F
	 6FKUGlZPOQ3L64ez2TUpCPEt3V0XADVYCpBz/6uf1OORIqHZcgXlLG/nbg5a2tSUFriji
	 gccVJ05mE5BFAdGdsHbMm0SZvhhZY1wjFWiQ7oD0zSrE+E1Exkrjhwtbv4iJyvAjoIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDBLStP4;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03634606A686
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03634606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDBLStP4
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94caa6bc4d1so767084885a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492100; x=1799096900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KNqszuzboyUTbeddM1UOiQ+gPdJSJCjD/4lkW9PCBw=;
        b=IDBLStP43/LsDJqep0ys1FWQgo+2ZLJT0H71FqKgJA4XyEqtDcU552HUui4F0WbC/3
         Ze+crn3Kqh6vmFImlqzH9k5szWON2rSXmxba56UGLJDlBwdEv8gMzlH4UXS4nKBuCA/S
         Ok9E9GwSSeKzbeUhhvd/5/JoX1ZNTaNuEIfK4tquzAzMn5B6v72Px6zsCGcnNWlf/TFf
         QF6E5793mueq2ze6ruZLZdR4a3qWt5SA+rcGf37hrBYjoRh0bp5HQo4G0d0S4LzHmCyH
         DqC7OaK2VCUejeIub504CSkU0WNPFdwQJqpAo5ma7NmbxJpr1skURmeo2UEYpV2LlKQK
         TI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492100; x=1799096900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+KNqszuzboyUTbeddM1UOiQ+gPdJSJCjD/4lkW9PCBw=;
        b=r/+4IapQWlJTERcrOlDT4+R2a129eRUu9+dh/tGAzHljP3Fjo9XZ0ucmuZPH/xi9e4
         mE3L6KNJuhBej8JJXVShdSFQwjd7arxKlOvqxh3ShFHu9NM0hzR/4paqGR9ib5zLPTwl
         sp6Qagwcqy4sl+BCWoOb3ANuEztzqeP7PEFCcJbJZPgC57QPQBEH2qOujytNd8oNUyZi
         qMFXPrHWBJXnkYY240YRYScm2xHBNr84wIRcXVv+sFguo+KbeIyZANEPa4+DL0/pJ82U
         0F1M9mF/T8wggnhhhAeO2naelDpE1f2+8DA4llJcmLmXuCE3PYFmuKVD9c0uDE2xWYI+
         QpIw==
X-Gm-Message-State: AB4q+uFX1Et1LJ0xiq2fs9wmfgQ1OyOJ7ucfWcdpx/1v1pdi5nbSSws5
	95GhIXb5+8yG1O64T7qo/HrgdutKaBwlDReZ4E2rjX8nLpvUoFn6wGex1kgb1zqM
X-Gm-Gg: AZFdTZf/F34AwKB5TgjCtg33asK1+F2483rkHzCz7SNCFYjoMF4Tbh37e3dTcKa/zeP
	RbSkkyYBYwZPD7NEHG0W3qK3RZOKJd0cSuX6/upEcKYtVCxrJNHcfbalHCAWp1iscJR778r4dk6
	uf6eKyJ0wLR+sbg3UbIhdLHOmWgI6DuyzQtKTHOkk32jMf3OBug9Cz5BWMw+/RWV9bNldSQEeVQ
	Ds9ruUad33oaCr1Cd9h0IT2SU1FQILWF3/OjUfN3uvnezvYAd4XQ0AvtzjqIaKLhVHTDHa9/1/x
	A9+Q3OeUmYg+3jUDymzCmudzjgSpNjzw9NDdg1kpfQxZ+7psrTQOWt2Y+MKHoeX1V7Drq7iEWAF
	KfSQTFB3p037+YLF1m4mTRzrP1/HzixDKH4Rom6BFD7oC9ADpxtP1vjcUDrr5WkwHJ87qywFxm9
	GG1dMCiKoOI0IZXBtKleSq7Z3Z97NCmmYu/flr2bEfj3cs48gdcfL7U7DA1jRbZ9OrLjfhoLq76
	9E0ApEkRZgbx8kAt7OlMkT9e0ZZBClkkEbZ7+VTtCohHhPXZQplGIwGfVyIbxLwxsBWp+kdoU06
	BbwFj9qRCronClPmTHzWQi4iPFuNsLXMEl6CG8YYTXy6edmwV/8SNI/EThQH3xywKN//yo8X07T
	/ZSIARpKyHvzMrj67aLb9j1LlUvWyn0KeJfxf/Awvh9ut06TAPsiAezqAeqkgXzdITj/XF0EBxJ
	vavwt9t16AV2YGAoYUdDWUuWQ1OqL8270ktyegUn42WGTtqgCSOiSYKpCzaMVL5l+3Vepj
X-Received: by 2002:a05:620a:3720:b0:95f:2249:9e7d with SMTP id af79cd13be357-95f22499f12mr1602265885a.24.1798492099972;
        Mon, 28 Dec 2026 13:08:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.19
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
Subject: [PATCH 117/423] libsepol: do not lose the name of a base policy that is written as CIL
Date: Mon, 28 Dec 2026 16:01:08 -0500
Message-ID: <20261228210648.3758819-117-stephen.smalley.work@gmail.com>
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

"checkpolicy -C" on a source policy does not free the name of the
policy, which a build with the address sanitizer reports when
checkpolicy exits:

    $ checkpolicy -C -o policy.cil policy.conf
    ERROR: LeakSanitizer: detected memory leaks
    Direct leak of 41 byte(s) in 1 object(s) allocated from:
        #0 ... in strdup
        #1 ... in read_source_policy checkpolicy/parse_util.c:54
        #2 ... in main checkpolicy/checkpolicy.c:653

With the sanitizers this makes "make test" fail in checkpolicy, at the
first test that writes a source policy as CIL.

read_source_policy() names the policy after the file that it is read
from.  sepol_module_policydb_to_cil() wants the names that it makes up
for a base policy to begin with "base", and for that it put a copy of
"base" in the place of the name without freeing what was there.  The
caller was also left with a policy that is called "base".

Make the name for the CIL from "base" without changing the policy, and
give the policy the name that it came with back when the CIL is
written, as is done for a module.

The tests of the conversion removed the name of a base policy before
they converted it.  They no longer do, and check that the policy has
the same name afterwards.

Fixes: c900816e93e4 ("libsepol: Populate and use policy name")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c        | 25 +++++++++++--------------
 libsepol/tests/test-module-to-cil.c | 22 ++++++----------------
 2 files changed, 17 insertions(+), 30 deletions(-)

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 98c203b5ef7c..cfcd52430a8b 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -4576,7 +4576,7 @@ static int generate_gen_require_attribute(void)
 static int fix_module_name(struct policydb *pdb, char **module_name)
 {
 	static const char hex[] = "0123456789ABCDEF";
-	const char *letter;
+	const char *module, *letter;
 	char *name, *out;
 	int rc = -1;
 
@@ -4584,22 +4584,16 @@ static int fix_module_name(struct policydb *pdb, char **module_name)
 	// autogenerated names, like optionals and attributes, to prevent naming
 	// collisions. However, they sometimes need to be fixed up.
 
-	// the base module isn't given a name, so just call it "base"
-	if (pdb->policy_type == POLICY_BASE) {
-		pdb->name = strdup("base");
-		if (pdb->name == NULL) {
-			ERR(NULL, "Out of memory");
-			rc = -1;
-			goto exit;
-		}
-	}
+	// the base module isn't given a name, or has the one of the file that
+	// checkpolicy read it from, so just call it "base"
+	module = pdb->policy_type == POLICY_BASE ? "base" : pdb->name;
 
 	// CIL is more restrictive in module names than checkmodule, and the
 	// autogenerated names of two modules differ only where the names of
 	// the modules do. Keep letters, digits and underscores and write any
 	// other character, '-' included, as '-' and its two hex digits, so
 	// that different module names stay different.
-	name = malloc(3 * strlen(pdb->name) + 1);
+	name = malloc(3 * strlen(module) + 1);
 	if (name == NULL) {
 		ERR(NULL, "Out of memory");
 		rc = -1;
@@ -4607,7 +4601,7 @@ static int fix_module_name(struct policydb *pdb, char **module_name)
 	}
 
 	out = name;
-	for (letter = pdb->name; *letter != '\0'; letter++) {
+	for (letter = module; *letter != '\0'; letter++) {
 		unsigned char c = *letter;
 
 		if (isalnum(c) || c == '_') {
@@ -4622,7 +4616,8 @@ static int fix_module_name(struct policydb *pdb, char **module_name)
 	*out = '\0';
 
 	// Only the CIL gets the converted name, which would be converted to
-	// yet another name the next time. The caller gets the module name back.
+	// yet another name the next time. The caller gets the name that the
+	// policy came with back, which for a base may be none.
 	*module_name = pdb->name;
 	pdb->name = name;
 
@@ -4634,6 +4629,7 @@ exit:
 int sepol_module_policydb_to_cil(FILE *fp, struct policydb *pdb, int linked)
 {
 	char *module_name = NULL;
+	int renamed = 0;
 	int rc = -1;
 
 	out_file = fp;
@@ -4655,6 +4651,7 @@ int sepol_module_policydb_to_cil(FILE *fp, struct policydb *pdb, int linked)
 	if (rc != 0) {
 		goto exit;
 	}
+	renamed = 1;
 
 	if (pdb->policy_type == SEPOL_POLICY_BASE && !pdb->mls) {
 		// If this is a base non-mls policy, we need to define a default level
@@ -4740,7 +4737,7 @@ exit:
 	role_list_destroy();
 	typealias_list_destroy();
 
-	if (module_name != NULL) {
+	if (renamed) {
 		free(pdb->name);
 		pdb->name = module_name;
 	}
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index 7c9262884499..fabf48d7e022 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -68,19 +68,19 @@ static int compile_cil_buf(const char *buf, size_t len, const char *extra_cil,
 static char *module_to_cil_buf(policydb_t *pdb, size_t *len)
 {
 	char *buf = NULL;
+	char *name = pdb->name;
 	FILE *out;
 
-	/*
-	 * sepol_module_policydb_to_cil() overwrites pdb->name for POLICY_BASE
-	 * without freeing any existing name set by read_source_policy().
-	 */
-	free(pdb->name);
-	pdb->name = NULL;
+	/* a base policy that is read from source has the name of its file */
+	CU_ASSERT_PTR_NOT_NULL(name);
 
 	out = open_memstream(&buf, len);
 	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
 	CU_ASSERT(sepol_module_policydb_to_cil(out, pdb, 1) == 0);
 	CU_ASSERT_FATAL(fclose(out) == 0);
+
+	/* which it keeps, while the CIL calls it "base" */
+	CU_ASSERT_PTR_EQUAL(pdb->name, name);
 	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
 
 	return buf;
@@ -258,12 +258,6 @@ static char *policy_to_cil(int policy_type, const char *policy, size_t *len)
 			     policy))
 		CU_FAIL_FATAL("Failed to load policy");
 
-	/* the conversion names a base module itself */
-	if (policy_type == POLICY_BASE) {
-		free(p.name);
-		p.name = NULL;
-	}
-
 	out = open_memstream(&buf, len);
 	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
 	CU_ASSERT(sepol_module_policydb_to_cil(out, &p, 0) == 0);
@@ -359,10 +353,6 @@ static void source_policy_to_cil(const char *policy_name, char **buf,
 	if (load_policy_quiet(&basemod, policy_name))
 		CU_FAIL_FATAL("Failed to load policy");
 
-	/* a base module has no name, the converter gives it one */
-	free(basemod.name);
-	basemod.name = NULL;
-
 	out = open_memstream(buf, len);
 	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
 	CU_ASSERT(sepol_module_policydb_to_cil(out, &basemod, 0) == 0);
-- 
2.56.1

