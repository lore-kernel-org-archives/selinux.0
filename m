Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438218;
	b=fVhNZgv/i8ZpLCrnGLM2SdjJM8eySRrbV3Gcj1Dyk4fuZ70DeQGTv7fhsm02DAjMDpz5
	 qnn2JFX78VOnSQkRo3q3LRIRw05GctU/qeXG68wHM6yKvGAES3rX4uvRPbfTDsyIA/Gjc
	 zEpPNXOaQCL4igJ8JF4Hl2qobhCUaz83U/3UvwmVyChOv19IiVXtKJqfOiHmnpRHdI3Q0
	 /ypk9STmvcwrJOYr0W4bvMWbHCkOIzFEyLJWVC2PFJ1nrO9DbkQj0Fp6OAPPF4k18GmGE
	 hTkQOCiBBIA7mmoPljM+zyO5Rh7y1yEJA1u04uveIT0ENgp75Ede4sZDQEgmUREJ6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ab6Kkqf827BEmgWAa4NQP0nPsjobCNKnrehyjX86DPU=;
	b=rqFgCzPvrAkGO38ScN32mDwxCHKgbaUjcTSghPkEs35SPmsIJBKm/GeOiRzYvWJ98+F+
	 ihhCA6Gli2F0NigPJRjvLBowj+eVsJfvS9nq6gWn6aw4FGcLoCTP4rf/ZHtJ8rCck0Bz3
	 ZPrbGWvlHNPi+x1XJzBGQEOUInUZCqUaaE9Qu+gljjbWPGpycK0sL+kKLFu9u3rM/eMPe
	 lnhyUvNYm/1CqiTTSHTfBPFXUWEmfY1/cxvbLC+tTGkOnMwJKl8Xrisarz4bKyz6piHdp
	 MUxcv2bUtRWN9HUGJSiJrbKfmuSLWkqRy249a3F6sTbyUVz0uCg3OlxiXQLKj3hhzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZn0IWlX;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D55606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D55606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZn0IWlX
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5602618c06aso21160701cf.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438216; x=1798043016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ab6Kkqf827BEmgWAa4NQP0nPsjobCNKnrehyjX86DPU=;
        b=qZn0IWlX14gFWTKmi15G9bXbXsFHEpwBv2GUqUrgArknHx47MykueSECgYO6Wli+wo
         tnDhwyONielVkG9AQHNX9m4vsmH0zPYjppLXJriUU/xusuP4551GllfkZA4lG+C7Lohh
         +GOThnFVhiiQn1NC+/Fcu4joF0OcKszQppTrpV4Brdh8hP9Qckz/1j3XHT1PfFM0lOT6
         oa/EtOHDCve+fV0+/ZNxuzIrYKZjs2sgvqtFOblYthES2VPLBTW1VDf9VElUdTkNEoIK
         mAZLZI/DigObVX7bkPmwbmnZXc1g7yLCvx7QMpAMjQzUnivlbWafe/hXONbpbDYlnq4z
         88Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438216; x=1798043016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ab6Kkqf827BEmgWAa4NQP0nPsjobCNKnrehyjX86DPU=;
        b=DRwdkHYhw6vHOk4swCQTS9WvrQLTxzjPGGGhnmE+faNHpCVZ2J7kKZj7Wvh6i2QTmG
         vt7HhKNkVOwE9aztFLReHapfz4HAeY+wvX0KLoBR6LYt+0Odlv9YDsZ9TyTpVjB/Se3X
         S5I24LN3YxMVCuiuUiotaULgsgsWkFEv+K/tZ4tm5nmMRFE8UnjZKh9U60P86ICYJOtg
         2cuPOoBRVfNqoq351ctsDuq7gaMxlrBGN2XHf/nSGNLXivARDArdh/nEXgT+rA3mNU05
         8fklpAXdHIpaNTMkSJ2CRWmdxGzf99sxj3AsFAu3UHA30Wv9P8HT2T0F1uDkFIvC3pFW
         Y3/Q==
X-Gm-Message-State: AB4q+uEBnPQTSn8CtILx8ls9qt9MSBTQ4pNph3zuMlrqMqsq94cXXpOt
	8+5YSNH08vueZ4MWVnpBCJg+mjRZZDftzfOKzdlYy/oOvT8YnSKZkTQYQxu0Oqca
X-Gm-Gg: AZFdTZf4acjprzAU0GjvOl/AmULfUMX7zwMT4r8KNkIdBs8+NBpYVEDyj36SxujRg+b
	39f9bG4IKXmO5Nwi0zZPWVlYePfE49Eyn8shBOFoOJu+rsmPuC7T2GgNP7f+SuCFcqYd0fSPhxR
	yeIQKWnrYOurvx9HD9u9E+p85Dw6viDHJrzBonFk4ERlUGh88d0ewaDCfwm6phRoBG8kdSpD6cZ
	WHUQHkLjU58NKupASDihP86tgMTdKjcCWoIR/iy6iZRAvEN259+Q7wfCeTZKFODVZor6t2ImdMD
	uMJJoIAvFGovRYFj8ABg7Orr/KQcDa33vEccLlnQ3NV3EB0gKIza6RaAOj6/GNtqfr7+2ufjTx3
	VZAbjwdmGdnPgJQuwRz8ztLrBq042gux9KAQ2nBqt5QstrTPz34adJkpGJ51O4Fb2CxivCij/SF
	y7jBc4KyAIew03cucyLwkrNooqxjhotRoXNJWbr3q4JaCiqH9Y1TKm0qBdfuJYFAskfT34MrpDg
	zLSEtckri/1WF2lFAX9mrMKEcMg/yINpBVNt/PUtOA0Z6KS4jdCiy6FDphG62sDmwRnmXKwbWCB
	x5cVs3Vq5eFwYHubRb9ErCLsbJl0Q2wqGV1BIcy9sltup2DXCDsJ0MywDGxfibBfzdegpM7bo3Y
	Zrtcvqoxm1KH5IAS0uXbI0GoigCP+30MXJFMAcdTnxErBhCqBry11iCBoUr+dqenBonSHZh2uAJ
	y6hURe2jR0X+0BLFOm6op3I5+9X9jTFIZSsk93cjOy8IIqhz3UqTHsS5KJ8p56hwnyjgVhWJqP6
	zvl1WPTkAjeE9kbug==
X-Received: by 2002:a05:622a:1f0a:b0:55f:5dc8:ba15 with SMTP id d75a77b69052e-5603dd93becmr54020321cf.12.1797438215864;
        Wed, 16 Dec 2026 08:23:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm22638641cf.8.2026.12.16.08.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:35 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 6/9] libsemanage: look up the installed module before writing the new one
Date: Wed, 16 Dec 2026 11:23:13 -0500
Message-ID: <20261216162317.923345-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
References: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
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

semanage_direct_set_module_info() gives a module that is installed
without an explicit enabled status the status of the module of that
name that is already installed, and enables it when there is none.
The lookup for the installed module ran after the directory and the
lang_ext file of the new module had been written, so it always found
the module being installed and took its status from
modules/disabled/<name>, whether or not a module of that name existed
before.

With ro-store-root that file can outlive its module: a module of a
read-only store is disabled in the writable store and a later vendor
update drops the module, without semanage_direct_remove_key() ever
being called for it. semodule -i of a module of that name then
succeeds without a message and leaves the new module disabled, so its
rules and file contexts are missing from the policy. The "will be
disabled after install" warning of semanage_direct_install_info() is
not printed because its lookup runs before anything is written and
correctly finds no module. ro-store-root, and with it this case, is
new in 3.12-rc1 (commit a5190d4eab56).

Do the lookup before the module is written. With no module of that
name installed the new module is enabled and
semanage_module_set_enabled() removes the stale disabled file. A
module that replaces or overrides a disabled one is left disabled as
before.

Look only for a module directory of that name, at any priority and in
any store, instead of calling semanage_module_get_module_info(). That
fails if the lang_ext file of the module is missing or empty, but a
module is installed nevertheless, and installing it again is the way to
repair it: it must not be enabled by that. Use the same check for the
warning, which was missing in this case as well.

With ro-store-root a writable module directory that has only a CIL file
can also be the cache compiled from an HLL module of a read-only store
that is gone since. It looks the same as a CIL module that has lost its
lang_ext, so if there is a disabled file for it, a new module of that
name is left disabled in this case too, but now with the warning. It can
be enabled with "semodule -e".

If the only disabled file for the name is in a read-only store, the
installation now fails with the existing "is disabled by the read-only
store" error instead of silently installing a module that cannot be
enabled.

Fail as well if a disabled file cannot be checked in one of the stores
and none is found in the others. semanage_module_find_path() skips a
store where access() fails for any reason and returns the path in the
writable store, so a disabled file in a read-only store that may not be
searched was taken for one that does not exist, and the module was
reported as enabled. Add semanage_module_find_disabled(), which tells the
two apart, and use it for the status of the installed module and in
semanage_module_set_enabled().

Add a standalone regression test that installs a module over a stale
disabled file, over disabled modules in the read-only and in the writable
store, and over modules with a missing or an empty lang_ext, and with a
disabled file that cannot be accessed. It fails without this fix.

Fixes: d4048fa52268 ("libsemanage: get/set module info and enabled status")
Reference: ANT-2026-4PE9KW46
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  | 351 +++++++++++-------
 libsemanage/src/modules.c                     |  38 ++
 libsemanage/src/modules.h                     |  11 +
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../regression/test_install_stale_disabled.c  | 278 ++++++++++++++
 6 files changed, 545 insertions(+), 141 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_install_stale_disabled.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 90e384e0e18c..818b75e72927 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2395,11 +2395,13 @@ static int semanage_direct_set_enabled(semanage_handle_t *sh,
 		 * A read-only store may still carry a disabled marker for
 		 * this module; the writable store cannot override it.
 		 */
-		if (semanage_ro_root_count() > 0 &&
-		    semanage_module_find_path(sh, modinfo,
-					      SEMANAGE_MODULE_PATH_DISABLED, fn,
-					      sizeof(fn)) == 0 &&
-		    access(fn, F_OK) == 0) {
+		ret = semanage_module_find_disabled(sh, modinfo, fn,
+						    sizeof(fn));
+		if (ret < 0) {
+			status = -1;
+			goto cleanup;
+		}
+		if (ret > 0) {
 			errno = 0;
 			ERR(sh,
 			    "Module %s is disabled by the read-only store at %s and cannot be enabled here.",
@@ -2634,140 +2636,6 @@ cleanup:
 	return status;
 }
 
-static int
-semanage_direct_set_module_info(semanage_handle_t *sh,
-				const semanage_module_info_t *modinfo)
-{
-	int status = 0;
-	int ret = 0;
-
-	char fn[PATH_MAX];
-	const char *path = NULL;
-	int enabled = 0;
-	semanage_module_info_t *modinfo_tmp = NULL;
-
-	semanage_module_key_t modkey;
-	ret = semanage_module_key_init(sh, &modkey);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	/* check transaction */
-	if (!sh->is_in_transaction) {
-		if (semanage_begin_transaction(sh) < 0) {
-			status = -1;
-			goto cleanup;
-		}
-	}
-
-	/* validate module */
-	ret = semanage_module_info_validate(modinfo);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	sh->modules_modified = 1;
-
-	/* check for modules path, create if missing */
-	path = semanage_path(SEMANAGE_TMP, SEMANAGE_MODULES);
-
-	ret = semanage_mkdir(sh, path);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	/* write priority */
-	ret = semanage_module_get_path(
-		sh, modinfo, SEMANAGE_MODULE_PATH_PRIORITY, fn, sizeof(fn));
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	ret = semanage_mkdir(sh, fn);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	/* write name */
-	ret = semanage_module_get_path(sh, modinfo, SEMANAGE_MODULE_PATH_NAME,
-				       fn, sizeof(fn));
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	ret = semanage_mkdir(sh, fn);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	/* write ext */
-	ret = semanage_direct_write_langext(sh, modinfo->lang_ext, modinfo);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	/* write enabled/disabled status */
-
-	/* check for disabled path, create if missing */
-	path = semanage_path(SEMANAGE_TMP, SEMANAGE_MODULES_DISABLED);
-
-	ret = semanage_mkdir(sh, path);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	ret = semanage_module_get_path(
-		sh, modinfo, SEMANAGE_MODULE_PATH_DISABLED, fn, sizeof(fn));
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	ret = semanage_module_key_set_name(sh, &modkey, modinfo->name);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-	if (modinfo->enabled == -1) {
-		/* default to enabled */
-		enabled = 1;
-
-		/* check if a module is already installed */
-		ret = semanage_module_get_module_info(sh, &modkey,
-						      &modinfo_tmp);
-		if (ret == 0) {
-			/* set enabled status to current one */
-			enabled = modinfo_tmp->enabled;
-		}
-	} else {
-		enabled = modinfo->enabled;
-	}
-
-	ret = semanage_module_set_enabled(sh, &modkey, enabled);
-	if (ret != 0) {
-		status = -1;
-		goto cleanup;
-	}
-
-cleanup:
-	semanage_module_key_destroy(sh, &modkey);
-
-	semanage_module_info_destroy(sh, modinfo_tmp);
-	free(modinfo_tmp);
-
-	return status;
-}
-
 static int semanage_priorities_filename_select(const struct dirent *d)
 {
 	if (d->d_name[0] == '.' || strcmp(d->d_name, "disabled") == 0)
@@ -2881,6 +2749,201 @@ static int semanage_scan_modules_root(semanage_handle_t *sh,
 	return status;
 }
 
+/*
+ * Get the enabled status that a module of this name has before it is
+ * installed again: 0 or 1, or -1 if there is none. Returns 0 on success, -1 on
+ * error.
+ *
+ * Only look at the names in the stores. The metadata of the module can be
+ * missing or damaged, and installing the module is the way to repair it.
+ */
+static int semanage_installed_status(semanage_handle_t *sh, const char *name,
+				     int *enabled)
+{
+	struct raw_module *raw = NULL;
+	int raw_len = 0, found = 0, status = -1;
+	unsigned int r;
+	int disabled;
+	char fn[PATH_MAX];
+	semanage_module_info_t modinfo;
+
+	*enabled = -1;
+
+	if (semanage_module_info_init(sh, &modinfo) != 0)
+		return -1;
+
+	if (semanage_scan_modules_root(sh,
+				       semanage_path(sh->is_in_transaction ?
+							     SEMANAGE_TMP :
+							     SEMANAGE_ACTIVE,
+						     SEMANAGE_MODULES),
+				       &raw, &raw_len) != 0)
+		goto cleanup;
+
+	for (r = 0; r < semanage_ro_root_count(); r++) {
+		if (semanage_scan_modules_root(
+			    sh, semanage_ro_active_path(r, SEMANAGE_MODULES),
+			    &raw, &raw_len) != 0)
+			goto cleanup;
+	}
+
+	for (int i = 0; i < raw_len && !found; i++)
+		found = !strcmp(raw[i].name, name);
+
+	if (found) {
+		if (semanage_module_info_set_name(sh, &modinfo, name) != 0)
+			goto cleanup;
+		disabled = semanage_module_find_disabled(sh, &modinfo, fn,
+							 sizeof(fn));
+		if (disabled < 0)
+			goto cleanup;
+		*enabled = !disabled;
+	}
+
+	status = 0;
+
+cleanup:
+	for (int i = 0; i < raw_len; i++)
+		free(raw[i].name);
+	free(raw);
+	semanage_module_info_destroy(sh, &modinfo);
+	return status;
+}
+
+static int
+semanage_direct_set_module_info(semanage_handle_t *sh,
+				const semanage_module_info_t *modinfo)
+{
+	int status = 0;
+	int ret = 0;
+
+	char fn[PATH_MAX];
+	const char *path = NULL;
+	int enabled = 0;
+
+	semanage_module_key_t modkey;
+	ret = semanage_module_key_init(sh, &modkey);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	/* check transaction */
+	if (!sh->is_in_transaction) {
+		if (semanage_begin_transaction(sh) < 0) {
+			status = -1;
+			goto cleanup;
+		}
+	}
+
+	/* validate module */
+	ret = semanage_module_info_validate(modinfo);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	sh->modules_modified = 1;
+
+	ret = semanage_module_key_set_name(sh, &modkey, modinfo->name);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	enabled = modinfo->enabled;
+	if (enabled == -1) {
+		/*
+		 * Keep the status of a module that is already installed. Look
+		 * before the module is written below: afterwards there is
+		 * always one, and it would inherit a stale disabled file left
+		 * behind by a module that no longer exists in any store.
+		 */
+		ret = semanage_installed_status(sh, modinfo->name, &enabled);
+		if (ret != 0) {
+			status = -1;
+			goto cleanup;
+		}
+
+		/* default to enabled */
+		if (enabled == -1)
+			enabled = 1;
+	}
+
+	/* check for modules path, create if missing */
+	path = semanage_path(SEMANAGE_TMP, SEMANAGE_MODULES);
+
+	ret = semanage_mkdir(sh, path);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	/* write priority */
+	ret = semanage_module_get_path(
+		sh, modinfo, SEMANAGE_MODULE_PATH_PRIORITY, fn, sizeof(fn));
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	ret = semanage_mkdir(sh, fn);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	/* write name */
+	ret = semanage_module_get_path(sh, modinfo, SEMANAGE_MODULE_PATH_NAME,
+				       fn, sizeof(fn));
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	ret = semanage_mkdir(sh, fn);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	/* write ext */
+	ret = semanage_direct_write_langext(sh, modinfo->lang_ext, modinfo);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	/* write enabled/disabled status */
+
+	/* check for disabled path, create if missing */
+	path = semanage_path(SEMANAGE_TMP, SEMANAGE_MODULES_DISABLED);
+
+	ret = semanage_mkdir(sh, path);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	ret = semanage_module_get_path(
+		sh, modinfo, SEMANAGE_MODULE_PATH_DISABLED, fn, sizeof(fn));
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+	ret = semanage_module_set_enabled(sh, &modkey, enabled);
+	if (ret != 0) {
+		status = -1;
+		goto cleanup;
+	}
+
+cleanup:
+	semanage_module_key_destroy(sh, &modkey);
+
+	return status;
+}
+
 static int semanage_direct_list_all(semanage_handle_t *sh,
 				    semanage_module_info_t **modinfos,
 				    int *modinfos_len)
@@ -3041,6 +3104,7 @@ static int semanage_direct_install_info(semanage_handle_t *sh,
 	int status = 0;
 	int ret = 0;
 	int type;
+	int enabled;
 
 	char path[PATH_MAX];
 	mode_t mask = umask(0077);
@@ -3085,8 +3149,15 @@ static int semanage_direct_install_info(semanage_handle_t *sh,
 			     modinfo->name, higher_info->priority,
 			     modinfo->priority);
 		}
+	}
 
-		if (higher_info->enabled == 0 && modinfo->enabled == -1) {
+	if (modinfo->enabled == -1) {
+		ret = semanage_installed_status(sh, modinfo->name, &enabled);
+		if (ret != 0) {
+			status = -2;
+			goto cleanup;
+		}
+		if (enabled == 0) {
 			errno = 0;
 			WARN(sh,
 			     "%s module will be disabled after install as there is a disabled instance of this module present in the system.",
diff --git a/libsemanage/src/modules.c b/libsemanage/src/modules.c
index 8122a613f43e..78d26b657df1 100644
--- a/libsemanage/src/modules.c
+++ b/libsemanage/src/modules.c
@@ -608,6 +608,44 @@ int semanage_module_find_path(semanage_handle_t *sh,
 					  modinfo, type, path, len);
 }
 
+/*
+ * Unlike semanage_module_find_path(), tell a disabled file that does not exist
+ * from one that might: a module must not be enabled because the file that
+ * disables it cannot be accessed. @path is the file that was found, or the
+ * last one that could not be checked.
+ */
+int semanage_module_find_disabled(semanage_handle_t *sh,
+				  const semanage_module_info_t *modinfo,
+				  char *path, size_t len)
+{
+	unsigned int i, n = semanage_ro_root_count();
+	const char *root;
+	char fn[PATH_MAX];
+	struct stat sb;
+	int status = 0;
+
+	for (i = 0; i <= n; i++) {
+		root = (i == 0) ?
+			       semanage_module_write_root(sh) :
+			       semanage_ro_active_path(i - 1, SEMANAGE_MODULES);
+		if (semanage_module_build_path(sh, root, modinfo,
+					       SEMANAGE_MODULE_PATH_DISABLED,
+					       fn, sizeof(fn)) != 0)
+			return -1;
+		if (stat(fn, &sb) == 0) {
+			snprintf(path, len, "%s", fn);
+			return 1;
+		}
+		if (errno != ENOENT) {
+			ERR(sh, "Unable to access %s.", fn);
+			snprintf(path, len, "%s", fn);
+			status = -1;
+		}
+	}
+
+	return status;
+}
+
 int semanage_module_key_create(semanage_handle_t *sh,
 			       semanage_module_key_t **modkey)
 {
diff --git a/libsemanage/src/modules.h b/libsemanage/src/modules.h
index 22e6803ef59e..19b0c0460133 100644
--- a/libsemanage/src/modules.h
+++ b/libsemanage/src/modules.h
@@ -110,6 +110,17 @@ int semanage_module_find_path(semanage_handle_t *sh,
 			      enum semanage_module_path_type type, char *path,
 			      size_t len);
 
+/*
+ * Look for the disabled file of the module in the writable and in any
+ * ro-store-root modules root.
+ *
+ * Returns 1 if there is one, 0 if there is none in any root, and -1 if
+ * there is none, but a root could not be checked.
+ */
+int semanage_module_find_disabled(semanage_handle_t *sh,
+				  const semanage_module_info_t *modinfo,
+				  char *path, size_t len);
+
 extern const size_t CHECKSUM_CONTENT_SIZE;
 void semanage_hash_to_checksum_string(const uint8_t *hash, char *checksum);
 
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 395e7236b746..0a94ac45d294 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -1,6 +1,7 @@
 libsemanage-tests
 *.policy
 test-genhomedircon-parent
+test-install-stale-disabled
 /test-config-empty
 test-ro-store-policydb
 /test-ro-store-self
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 6ed8e4f445fc..d4bcc2a9d833 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -25,18 +25,20 @@ clean distclean:
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
 	rm -f test-read-lock-release
+	rm -f test-install-stale-disabled
 	rm -f test-ro-store-clear
 	rm -f test-stale-linked
 	rm -f test-genhomedircon-user-home
 	rm -f test-genhomedircon-default-root
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
 	./test-ro-store-policydb
 	./test-ro-store-self
 	./test-read-lock-release
+	./test-install-stale-disabled
 	./test-ro-store-clear
 	./test-stale-linked
 	./test-genhomedircon-user-home
@@ -59,6 +61,9 @@ test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhome
 test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_install_stale_disabled.c b/libsemanage/tests/regression/test_install_stale_disabled.c
new file mode 100644
index 000000000000..6150c4b5b595
--- /dev/null
+++ b/libsemanage/tests/regression/test_install_stale_disabled.c
@@ -0,0 +1,278 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <ftw.h>
+#include <limits.h>
+#include <stdarg.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <semanage/semanage.h>
+
+#define STORE "/store/targeted/active/modules"
+#define RO_STORE "/vendor/targeted/active/modules"
+#define MODULE_NAME "payroll"
+
+static char root[] = "/tmp/semanage-stale-disabled-XXXXXX";
+static char cil[] = "(type payroll_t)\n";
+
+static int remove_entry(const char *path, const struct stat *sb, int flag,
+			struct FTW *ftw)
+{
+	(void)sb;
+	(void)flag;
+	(void)ftw;
+	return remove(path);
+}
+
+static void remove_tree(const char *relative)
+{
+	char path[PATH_MAX];
+	struct stat sb;
+
+	snprintf(path, sizeof(path), "%s%s", root, relative);
+	if (lstat(path, &sb) == 0)
+		assert(nftw(path, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+}
+
+/* Create @relative below the test root, with every missing parent. */
+static void write_file(const char *relative, const char *text)
+{
+	char path[PATH_MAX];
+	FILE *fp;
+	char *p;
+
+	snprintf(path, sizeof(path), "%s%s", root, relative);
+	for (p = path + strlen(root) + 1; (p = strchr(p, '/')); p++) {
+		*p = '\0';
+		assert(mkdir(path, 0700) == 0 || access(path, F_OK) == 0);
+		*p = '/';
+	}
+	fp = fopen(path, "w");
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static int warned, inaccessible;
+
+#ifdef __GNUC__
+__attribute__((format(printf, 3, 4)))
+#endif
+static void check_message(void *arg, semanage_handle_t *sh, const char *fmt,
+			  ...)
+{
+	char msg[512];
+	va_list ap;
+
+	(void)arg;
+	va_start(ap, fmt);
+	vsnprintf(msg, sizeof(msg), fmt, ap);
+	va_end(ap);
+	if (semanage_msg_get_level(sh) == SEMANAGE_MSG_WARN &&
+	    strstr(msg, MODULE_NAME " module will be disabled after install"))
+		warned = 1;
+	if (semanage_msg_get_level(sh) == SEMANAGE_MSG_ERR &&
+	    strstr(msg, "Unable to access ") &&
+	    strstr(msg, "/disabled/" MODULE_NAME))
+		inaccessible = 1;
+}
+
+/* The transaction has the language file that the installation writes. */
+static void check_lang_ext(uint16_t priority)
+{
+	char path[PATH_MAX], text[8] = "";
+	FILE *fp;
+
+	snprintf(path, sizeof(path),
+		 "%s/store/targeted/tmp/modules/%u/" MODULE_NAME "/lang_ext",
+		 root, priority);
+	fp = fopen(path, "r");
+	assert(fp);
+	assert(fgets(text, sizeof(text), fp));
+	assert(!strcmp(text, "cil"));
+	assert(fclose(fp) == 0);
+}
+
+/* Begin a transaction on the stores as they are on disk. */
+static semanage_handle_t *begin(void)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+
+	assert(sh);
+	semanage_msg_set_callback(sh, check_message, NULL);
+	warned = inaccessible = 0;
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_store_root(sh, "/store");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+/*
+ * Install MODULE_NAME with the default enabled status at @priority on
+ * top of the stores as they are on disk and return the status it ends
+ * up with in the transaction, which is then dropped.
+ */
+static int install_default(uint16_t priority)
+{
+	semanage_module_key_t *modkey = NULL;
+	semanage_handle_t *sh = begin();
+	int enabled = -1;
+
+	assert(semanage_set_default_priority(sh, priority) == 0);
+	assert(semanage_module_install(sh, cil, strlen(cil), MODULE_NAME,
+				       "cil") == 0);
+
+	check_lang_ext(priority);
+
+	assert(semanage_module_key_create(sh, &modkey) == 0);
+	assert(semanage_module_key_set_name(sh, modkey, MODULE_NAME) == 0);
+	assert(semanage_module_get_enabled(sh, modkey, &enabled) == 0);
+	assert(semanage_module_key_destroy(sh, modkey) == 0);
+	free(modkey);
+
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+
+	remove_tree("/store");
+	remove_tree("/vendor");
+	/* It is announced if the module ends up disabled. */
+	assert(warned == !enabled);
+	return enabled;
+}
+
+/*
+ * Whether a module is disabled is not known if its disabled file cannot be
+ * accessed: neither installing nor enabling it may succeed.
+ */
+static void check_inaccessible(void)
+{
+	semanage_module_key_t *modkey = NULL;
+	semanage_handle_t *sh = begin();
+
+	assert(semanage_set_default_priority(sh, 400) == 0);
+	assert(semanage_module_install(sh, cil, strlen(cil), MODULE_NAME,
+				       "cil") < 0);
+	assert(inaccessible && !warned);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+
+	sh = begin();
+	assert(semanage_module_key_create(sh, &modkey) == 0);
+	assert(semanage_module_key_set_name(sh, modkey, MODULE_NAME) == 0);
+	assert(semanage_module_set_enabled(sh, modkey, 1) < 0);
+	assert(inaccessible);
+	assert(semanage_module_key_destroy(sh, modkey) == 0);
+	free(modkey);
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+int main(void)
+{
+	char path[PATH_MAX];
+
+	assert(mkdtemp(root));
+	write_file("/etc/selinux/semanage.conf", "ro-store-root = /vendor\n");
+	assert(semanage_set_root(root) == 0);
+
+	/* No module of that name anywhere: installed enabled. */
+	assert(install_default(400) == 1);
+
+	/*
+	 * A read-only store module was disabled and the read-only store
+	 * has since dropped it. Only the disabled file is left in the
+	 * writable store, and it must not disable a newly installed module.
+	 */
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 1);
+
+	/* A disabled read-only store module is overridden: stays disabled. */
+	write_file(RO_STORE "/100/" MODULE_NAME "/cil", cil);
+	write_file(RO_STORE "/100/" MODULE_NAME "/lang_ext", "cil");
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 0);
+
+	/* Likewise if it is the read-only store that disables it. */
+	write_file(RO_STORE "/100/" MODULE_NAME "/cil", cil);
+	write_file(RO_STORE "/100/" MODULE_NAME "/lang_ext", "cil");
+	write_file(RO_STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 0);
+
+	/* The disabled file of the read-only store cannot be accessed. */
+	write_file(RO_STORE "/100/" MODULE_NAME "/cil", cil);
+	write_file(RO_STORE "/100/" MODULE_NAME "/lang_ext", "cil");
+	write_file(RO_STORE "/disabled/" MODULE_NAME, "");
+	snprintf(path, sizeof(path), "%s" RO_STORE "/disabled", root);
+	/* Permissions do not stop root. */
+	if (geteuid() != 0) {
+		assert(chmod(path, 0) == 0);
+		check_inaccessible();
+		assert(chmod(path, 0700) == 0);
+	}
+	remove_tree(RO_STORE "/disabled");
+	write_file(RO_STORE "/disabled", "");
+	check_inaccessible();
+
+	/* ... which does not matter if the writable store disables it. */
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 0);
+
+	/* A disabled writable store module is replaced: stays disabled. */
+	write_file(STORE "/400/" MODULE_NAME "/cil", cil);
+	write_file(STORE "/400/" MODULE_NAME "/lang_ext", "cil");
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(400) == 0);
+
+	/* ... also when it is installed at another priority. */
+	write_file(STORE "/400/" MODULE_NAME "/cil", cil);
+	write_file(STORE "/400/" MODULE_NAME "/lang_ext", "cil");
+	write_file(STORE "/disabled/" MODULE_NAME, "");
+	assert(install_default(100) == 0);
+
+	/*
+	 * The same if the language file of the disabled module is missing or
+	 * empty: the installation repairs it, but does not enable the module.
+	 * With a read-only store root, a directory with nothing but a CIL file
+	 * can also be the cache of a module that is gone from there. This
+	 * cannot be told apart, so the module stays disabled there as well.
+	 */
+	for (int layered = 0; layered < 2; layered++) {
+		write_file("/etc/selinux/semanage.conf",
+			   layered ? "ro-store-root = /vendor\n" :
+				     "module-store = direct\n");
+		for (int lang_ext = 0; lang_ext < 3; lang_ext++) {
+			write_file(STORE "/400/" MODULE_NAME "/cil", cil);
+			if (lang_ext)
+				write_file(STORE "/400/" MODULE_NAME
+						 "/lang_ext",
+					   lang_ext == 1 ? "" : "cil");
+			write_file(STORE "/disabled/" MODULE_NAME, "");
+			assert(install_default(400) == 0);
+
+			/* Without the disabled file it stays enabled. */
+			write_file(STORE "/400/" MODULE_NAME "/cil", cil);
+			if (lang_ext)
+				write_file(STORE "/400/" MODULE_NAME
+						 "/lang_ext",
+					   lang_ext == 1 ? "" : "cil");
+			assert(install_default(400) == 1);
+		}
+		/* Only the disabled file is left. */
+		write_file(STORE "/disabled/" MODULE_NAME, "");
+		assert(install_default(400) == 1);
+	}
+
+	remove_tree("");
+	printf("Stale disabled module files: %d cases passed.\n",
+	       geteuid() != 0 ? 23 : 22);
+	return 0;
+}
-- 
2.56.1

