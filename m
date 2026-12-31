Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742536;
	b=y8FbShH0NZUlf/+vygO1vLqR4M81Uu/U03/iqiDWuNrP5hpz313fGEGSTo0cCw6SjeGR
	 daLRrQS62vGgbXSLCpZssHpdB415xVGqrf02wnGXFcpJNnn1ui3qM+T6uUtVfJAjaoSHx
	 n218UIIYOutps7bTGnOdPoDIDMWyVH18mCDcTLSTFjdX/6C5UTuJwQLpR2M+Lfh3Lw3ug
	 PM4E5ZHicCWnt9BzX/cwWJrvzokBd4EIFkcc1jUgxF1sqibKoOv5XdPBoGZDaxbGzY3l2
	 xF91woylxjvtQb1nHCDG7NXuDGB0dd0/4C1fLMR+7d+0BhypZ/SaaJGpv/ueoKyN6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RKO2GUl6cEEYE/bL+6dRP2KST+IpPeS10HQjOnEgZ8k=;
	b=eNsSm0oAgOk8rM5M7I/+55PWloCVVTcwDHMptExtPDMAbO2c4WLmfDGv0rdsDIohEXE1
	 Hrhi8oEGwdEHxehfgu0chWg1vZogTComqyOECzxiCfR3NCmUcVc+OWfKhIKL/eEQnq4mh
	 nqLj5G+YlO+nP8XXUtvepldzhcYMHnY9ByZOI22nhv6J9d9zBN+C163MfnJOaWUufAgMm
	 iMnd/w1GGN2QaPFnR0MGqmxsEoVuMCY+6kE4uMzPP/kLCzPy0z/3vnL3A/uvB4kJUqjqX
	 E0a2wYZMWEv7qbPQJUDZN+j25rT65ukX5Wekn9JAkYLDVm4tv68VC7dVn60wTL0SIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCUVRXX0;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A38606A31F
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCUVRXX0
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56076c6532dso91902281cf.0
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742535; x=1799347335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKO2GUl6cEEYE/bL+6dRP2KST+IpPeS10HQjOnEgZ8k=;
        b=VCUVRXX0brhTFPW5HwtDT3bprKhr03RVkSl24FtKibsnhHWDQiUgCMV0VEH7nCrITz
         +tT3zVFSKUlPdy+ho6LOJKmkuWk+02nPa8aCZSrZ9C52AmEwbhoRRlstxuQIBcdF9bSF
         Zq7TaVZBbT7W5mEQfi1p18+cVo4mm9T1JSv/3sCXlNuxBFTJ6Y4MR4jhNiX1Je0RX+Ma
         6eIEvULOdx6sV+GH76+oplssN0U9mfM4u6vDCsHBw/lpgnwObf78CEgTPzGFq0iTWYp+
         NBe5BJajenVnDw3TNJ/s8XCLuSDPcxy1w/FUsJmuXxW4i8ugItlZ0EsLTb0Ofr7eRuoV
         UzIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742535; x=1799347335;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKO2GUl6cEEYE/bL+6dRP2KST+IpPeS10HQjOnEgZ8k=;
        b=cSwuBQSjnPSm9nVFxiWbavBk8TrB+u+yZifKcSI7xyOD+gyEIdM/MGN92YM+VAfY8A
         f66hU9KoebQ2nk+6qSmbfyjhCsBDLC/RYB6ecMNVzP2pORuEHDixAFgnoRzWIovOW6DW
         jhoC8KAdfAlzGHr4IudOP9i1kf8PqNottTaMPAHPUTDMdvm5S8Z3YcpjmkWnKdFvHN0r
         9j2sWNiZJE8565RSOvCbPiJPgYYxTWoNx/+Mzc+9mpHpM09HrEz3TOMQbqKkuDWX+fNK
         Yhz++YIi/ZgaIyqZ8k5Ai2doH6cXF/DlBjaL8UncHaB9dS53hnSr9OpTRW2DEPRYji1+
         CaFg==
X-Gm-Message-State: AB4q+uH95XW3s0BKvW9+8tT6DakYGenNpnPZ4J4QU4bpEm84oZyLpscC
	GXFMUYtOPksEX6InvZ+ceowKWF7TdjLn3cP2TsRikcKFiDd0vshplAB3MNRppArI
X-Gm-Gg: AZFdTZfaiutVHEvR/vmJWaiEfCH0afDn8eIyBNIXaO9/UewWz6SiF+9JcGfk/4WVst+
	+pTCybznPpFyL2KYo47EekQjJbqxZYOFAHkLCIemZ8VPKCWJ5gYkANXTT6f9xb72DJTDL8nbTOI
	mac+b2puJuS8374mPGXeZLn4+CHdMHMYrwlKBrnJeJJbVIINBu4eDguKBujRB8nzElQXRPQJCaG
	jdlhITrg3Z6U685jPSJbX9Qs0TRkBEj1m8bqexJWoFh7aRG/3h5gPmMarc7I76KGnTVatIGcTA1
	3cl3zyN9oLf2zbrmWjebzifIXShR9rwrwZ5KSAbj/UklihlyUK7B7jOrozQm7N8IQwJyZesM2fZ
	DGf5E3DH5vYKF+CnFqjrm4DIUuhpRy9pnDcKgA86EEEsoQrpB1l5jxOLKZ5tJ5uve6bCZSlckT2
	aZ5xMs/5aDVnXt+f3UbaOwXZNzH3V+M6trr17hkjodDNN7Y7nLg4FcM9wUQxwWixA15BG2ApPc6
	s2mnBP4w10BVBN1lLQu18HezKC8XCt6gk3vu0nsKXaF4duopUYNXND1kk+OU5D8B4fIeO3EZmOF
	kzznMq7UIeAVPx+KpRQa3HIokKJaTQ5IiGoJJtSB43H5c/vLYhwQ6uUWc1uSTp1Ln/ez4qXhAB7
	1omTHefwpkSRx8Zjby5P6UsOPdkfkKXrUXXRGdT9/sflqmP5nicQxSYxadYbEiEqacASRG+o5ho
	zuShE7HzFg46qkYj5nARvugjQAUcNDktP3ENqkSQFsqdEXY4hEAeU/Z+s4mfproFLTCtk1
X-Received: by 2002:ac8:598d:0:b0:562:52fb:60d6 with SMTP id d75a77b69052e-56252fb6356mr101100441cf.71.1798742534980;
        Thu, 31 Dec 2026 10:42:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm300041981cf.7.2026.12.31.10.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/5] libsepol: fail when a class or a conditional cannot be written as text
Date: Thu, 31 Dec 2026 13:41:10 -0500
Message-ID: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

sepol_kernel_policydb_to_cil() and sepol_kernel_policydb_to_conf()
return 0 after two kinds of allocation failure, with output that is
not the policy:

- When the string for a conditional expression cannot be built, all
  conditional blocks are left out.  The code jumps to its exit with rc
  still 0.

- When the list of the permissions of a class cannot be built, the
  class is written without permissions, "(class file ())" in CIL.  The
  function that builds the list returns NULL for a failure as for a
  class that has none.

checkpolicy -b -C and -F then exit with 0, and the file is one that
does not compile or compiles to another policy.

Set rc for the conditional, and have the function for the permissions
return an error apart from the string, in both files.

Checked with a preloaded malloc() and realloc() that fail at the Nth
call after the output file is opened, for N up to 200, on a policy
with three conditionals: 17 values of N gave exit status 0 with other
output for each of the two formats before this change, none after it.
No test is added: the tests of libsepol have no way to make an
allocation fail.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/kernel_to_cil.c  | 27 ++++++++++++++++++---------
 libsepol/src/kernel_to_conf.c | 28 +++++++++++++++++++---------
 2 files changed, 37 insertions(+), 18 deletions(-)

diff --git a/libsepol/src/kernel_to_cil.c b/libsepol/src/kernel_to_cil.c
index 6bd4220d7ad5..06d40def3017 100644
--- a/libsepol/src/kernel_to_cil.c
+++ b/libsepol/src/kernel_to_cil.c
@@ -551,12 +551,15 @@ static int write_handle_unknown_to_cil(FILE *out, struct policydb *pdb)
 	return 0;
 }
 
-static char *class_or_common_perms_to_str(symtab_t *permtab)
+/* Set @perms to the permissions of @permtab, for the caller to free, or to
+ * NULL if it has none.  Return 0 on success, -1 on error.
+ */
+static int class_or_common_perms_to_str(symtab_t *permtab, char **perms)
 {
 	struct strs *strs;
-	char *perms = NULL;
 	int rc;
 
+	*perms = NULL;
 	rc = strs_init(&strs, permtab->nprim);
 	if (rc != 0) {
 		goto exit;
@@ -568,13 +571,16 @@ static char *class_or_common_perms_to_str(symtab_t *permtab)
 	}
 
 	if (strs_num_items(strs) > 0) {
-		perms = strs_to_str(strs);
+		*perms = strs_to_str(strs);
+		if (!*perms) {
+			rc = -1;
+		}
 	}
 
 exit:
 	strs_destroy(&strs);
 
-	return perms;
+	return rc;
 }
 
 static int write_class_decl_rules_to_cil(FILE *out, struct policydb *pdb)
@@ -592,7 +598,10 @@ static int write_class_decl_rules_to_cil(FILE *out, struct policydb *pdb)
 		if (!class)
 			continue;
 		name = pdb->p_class_val_to_name[i];
-		perms = class_or_common_perms_to_str(&class->permissions);
+		rc = class_or_common_perms_to_str(&class->permissions, &perms);
+		if (rc != 0) {
+			goto exit;
+		}
 		if (perms) {
 			sepol_printf(out, "(class %s (%s))\n", name, perms);
 			free(perms);
@@ -648,11 +657,10 @@ static int write_class_decl_rules_to_cil(FILE *out, struct policydb *pdb)
 			}
 			/* Only write common rule once */
 			if (!used[common->s.value - 1]) {
-				perms = class_or_common_perms_to_str(
-					&common->permissions);
-				if (!perms) {
+				rc = class_or_common_perms_to_str(
+					&common->permissions, &perms);
+				if (rc != 0 || !perms) {
 					rc = -1;
-					free(perms);
 					free(used);
 					goto exit;
 				}
@@ -2357,6 +2365,7 @@ static int write_cond_nodes_to_cil(FILE *out, struct policydb *pdb)
 		expr = cond_expr_to_str(pdb, cond->expr);
 		if (!expr) {
 			num = i;
+			rc = -1;
 			goto exit;
 		}
 		cond_data[i].expr = expr;
diff --git a/libsepol/src/kernel_to_conf.c b/libsepol/src/kernel_to_conf.c
index fa3b19dda031..86827dc40b82 100644
--- a/libsepol/src/kernel_to_conf.c
+++ b/libsepol/src/kernel_to_conf.c
@@ -610,12 +610,15 @@ static int write_sid_decl_rules_to_conf(FILE *out, struct policydb *pdb)
 
 	return rc;
 }
-static char *class_or_common_perms_to_str(symtab_t *permtab)
+/* Set @perms to the permissions of @permtab, for the caller to free, or to
+ * NULL if it has none.  Return 0 on success, -1 on error.
+ */
+static int class_or_common_perms_to_str(symtab_t *permtab, char **perms)
 {
 	struct strs *strs;
-	char *perms = NULL;
-	int rc = 0;
+	int rc;
 
+	*perms = NULL;
 	rc = strs_init(&strs, permtab->nprim);
 	if (rc != 0) {
 		goto exit;
@@ -627,13 +630,16 @@ static char *class_or_common_perms_to_str(symtab_t *permtab)
 	}
 
 	if (strs_num_items(strs) > 0) {
-		perms = strs_to_str(strs);
+		*perms = strs_to_str(strs);
+		if (!*perms) {
+			rc = -1;
+		}
 	}
 
 exit:
 	strs_destroy(&strs);
 
-	return perms;
+	return rc;
 }
 
 static int write_class_and_common_rules_to_conf(FILE *out, struct policydb *pdb)
@@ -667,9 +673,9 @@ static int write_class_and_common_rules_to_conf(FILE *out, struct policydb *pdb)
 		}
 		/* Only write common rule once */
 		if (!used[common->s.value - 1]) {
-			perms = class_or_common_perms_to_str(
-				&common->permissions);
-			if (!perms) {
+			rc = class_or_common_perms_to_str(&common->permissions,
+							  &perms);
+			if (rc != 0 || !perms) {
 				rc = -1;
 				free(used);
 				goto exit;
@@ -687,7 +693,10 @@ static int write_class_and_common_rules_to_conf(FILE *out, struct policydb *pdb)
 		if (!class)
 			continue;
 		name = pdb->p_class_val_to_name[i];
-		perms = class_or_common_perms_to_str(&class->permissions);
+		rc = class_or_common_perms_to_str(&class->permissions, &perms);
+		if (rc != 0) {
+			goto exit;
+		}
 		/* Do not write empty classes, their declaration was alreedy
 		 * printed in write_class_decl_rules_to_conf() */
 		if (perms || class->comkey) {
@@ -2323,6 +2332,7 @@ static int write_cond_nodes_to_conf(FILE *out, struct policydb *pdb)
 		expr = cond_expr_to_str(pdb, cond->expr);
 		if (!expr) {
 			num = i;
+			rc = -1;
 			goto exit;
 		}
 		cond_data[i].expr = expr;
-- 
2.56.1

