Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365405;
	b=lkX5w2eAOYz5rEBBoWvrQwR+mBLize/z1mzP1M+zsA8axOV1JmivpYMp0UAjt4pieiU7
	 v4P4UMVs+m7CS6/3tKD+gwuXjQbOajs80QOLjgePDLsIgccucZTuiE5RKb+HNLgsw5Afd
	 SWq+AX6jHr6sqjDv24tkAwggmVtUOwaQ84vJjyxcyZLHoHi3Sgv7EVoGPOJhFrBuQNLPp
	 BUAK5tjW53r/YVpJKRi+ZEy7dN7MG8+3HZoYqn5ISyoCk6bvzv/mL+pBw9cxEWEhwXGJO
	 12MEPV5grXZ/qXMcdqvWE9f+F0FKvrR+7JtSm9PXOnXuF9lfmmq1YsghbDDpHjbAjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ExF7y+aRQYsyXwUHEYWrfFiDqnmV2PCAYY6TQ+ePOP4=;
	b=1x6LjPZTifUJM6BgjwgCuO/J+NHbcV1GH9aY7c4ySBJdZvjChsbktBgWls1Xd7uzARfx
	 re/FBvFFPnYrA/8fUtW0PvXAr0ygtpspm0otPvz2+3drmS6MEdYDDyIprvUb5xu7ICpfx
	 eK9lspkdoTTkIA3r0aDiOpBBLnKmxVTHOyzU1NkNGsxt1jIjYCyvRvt11hncowC066v6a
	 4Lufgn3UXQEKI4ujodyP5fCYOySx6FRIgMehK00SeecSTuOiZoTw48eaOE83Up5Nit7fi
	 GY6MgrL5mODogg1FOZDeZySSUZfKU4BaoE1Z7ZWnuuFnA+QvnsrmsccBEG9V8DRiscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3HIE9yT;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E29606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E29606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3HIE9yT
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2049ea7aso81836385a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365403; x=1797970203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExF7y+aRQYsyXwUHEYWrfFiDqnmV2PCAYY6TQ+ePOP4=;
        b=D3HIE9yTFsGA6DiZ92xL3nqXn2Pf3dHa//+mgbp5LM/E1RT1XfEIdzV+8PXKvTjeRs
         kq/kGGFcOduj67KjRwFVbLavwYla5g8YnANer5AnU866xvK5rgaCjy7QAPcZ5k014BBi
         FEtkwtYbo7eco/dZaPMgGgveMFmGt1R7Cdq5yJztEKGpmsXEaoImrgOzgwFhqKA8MWOY
         cbdoNvvKdQDkqYb5MCO60f+6SPUDjUR5VQBYEltcqjmiGQjZ8goerI7HzIWu1X/lYIwc
         ZCtOlkhaRldVh4MAAdxwRU+JXxK8YysxxvWGlGDte+wp4MN/LVAHqiOCjYgbYEXZqzq2
         +HyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365403; x=1797970203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ExF7y+aRQYsyXwUHEYWrfFiDqnmV2PCAYY6TQ+ePOP4=;
        b=HKAxerJn4pQ6MlEZMZH+KZ7KhA9IQ8lYDApd/8SId6YrOWKa1UnShnJezMfqxtCZ5t
         rT+SzHZeirNRepHaOFVH8Vf8HZQF7ggxQZt5jAWMNBmwSnBrvBYgnMWI1yKWXMT6LVh9
         39JtL7uhGE5+L917cPPzG0M08mQ67ShrHlC0yHlA8Y+PI5S/sClec7j7ISgcSYdfE0Qo
         PL+Pl2sEzuOC7qjYOHIYKU9qXC64z4yuNvcvkM/PsObw9Ajwy8IdGF+P2leofd/mXEma
         R9TXCG8I/DqE53APEs2ZV8eEoxnk/CHNaAD6Z/yf6F3KcJZjkhm9YNk8KejJu8QFlFkO
         eG5A==
X-Gm-Message-State: AB4q+uHLnRvnYVjted1orK82J/iTnZviWFR3tjDer4l2+v/5IHtoaHEJ
	+2o8z/1Efqc/3GVerMNTPkoeZGN4GJxsJtI7l5c/+guW86/phBequleAOtkTBNCx
X-Gm-Gg: AZFdTZc95Lf0jFaXDrcrQuw6nYKsDouU/r+1DJJxiVF8vHaek9iyzPjfF0nWT2lDine
	6nqRbNBVt/qBD65nrMyktql9vf0EW6lwhjo5+j2t84SKoeXgCBIj/RjDvLaWaL7Bsjm9F2uBi7z
	0wy3qlLn8qdBXI+nvWMfplhlwxxxgEBApOPSv8SMj5l4ZdG03+a7w4talp2yCxuyCBgQ0GfApuG
	AGlJ+WfmCoQAkqnGUYBqbk9oRVCXmn57VqdF7LK9wY0eQzvoIONFPtGCBsD1rT3D8ncgxMr8yVR
	MGlWuw5LY8krWmpWEGrhP1MdewD5/B8cCbZ1ZghXm6bw85XbE13gPjX+ZtyQ1LJdyUzlcKtDzLB
	qwUM0sSopN5sctKtXypql3rITa8EC/NuGfxRKlaAX4FrmMyZt3Fc/kccFHlz4h8/1kyUIUg8qjd
	EBBPZrWI+HPtT/eG//acqAm4t/8zJfC9bLpQzVIJoaxW55wp/3h1veQJ74HdQud8zWvufrlrUqM
	r/VxvHLdFmGNUf9lZs0OUmOq5GoGyozyfszwVcj2wyUz5GchaFLfRwuclsfU1jg1cZbkFdaGCod
	+X3gZWm3RA8MgSZQg5txokRZ6lMpAUHW8Rr8BQLS0ZEAHRcW7vgJxnTCUHqyB3TMlmleh6VmKlY
	l0+5jx5tg+yEjIKf95hsgzf3O9vXzFW1ETF3JZZPq7IPwxbJuj+Ub58JCM0V2wxf3xEx6rPRDzc
	958qk5jfYYenCJYobOXuLK5YBuK+EOLImnTwDDyiCR11it8pv8XCXTkZqYP8JydDFTvqTx
X-Received: by 2002:a05:620a:a80b:b0:94c:9869:262a with SMTP id af79cd13be357-94d464c5b1emr41527585a.15.1797365403115;
        Tue, 15 Dec 2026 12:10:03 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:02 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 15/42] libsemanage: look up the installed module before writing the new one
Date: Tue, 15 Dec 2026 15:09:10 -0500
Message-ID: <20261215200938.397364-15-stephen.smalley.work@gmail.com>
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

Add a standalone regression test that installs a module over a stale
disabled file, over disabled modules in the read-only and in the
writable store, and over modules with a missing or an empty lang_ext. It
fails without this fix.

Fixes: d4048fa52268 ("libsemanage: get/set module info and enabled status")
Reference: ANT-2026-4PE9KW46
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                  | 345 +++++++++++-------
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   7 +-
 .../regression/test_install_stale_disabled.c  | 213 +++++++++++
 4 files changed, 430 insertions(+), 136 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_install_stale_disabled.c

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 18ff7d0afa9c..26c68b6d63fb 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2614,140 +2614,6 @@ cleanup:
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
@@ -2861,6 +2727,207 @@ static int semanage_scan_modules_root(semanage_handle_t *sh,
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
+	char fn[PATH_MAX];
+	struct stat sb;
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
+		if (semanage_module_info_set_name(sh, &modinfo, name) != 0 ||
+		    semanage_module_find_path(sh, &modinfo,
+					      SEMANAGE_MODULE_PATH_DISABLED, fn,
+					      sizeof(fn)) != 0)
+			goto cleanup;
+		if (stat(fn, &sb) == 0) {
+			*enabled = 0;
+		} else if (errno == ENOENT) {
+			*enabled = 1;
+		} else {
+			ERR(sh, "Unable to access %s.", fn);
+			goto cleanup;
+		}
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
@@ -3021,6 +3088,7 @@ static int semanage_direct_install_info(semanage_handle_t *sh,
 	int status = 0;
 	int ret = 0;
 	int type;
+	int enabled;
 
 	char path[PATH_MAX];
 	mode_t mask = umask(0077);
@@ -3065,8 +3133,15 @@ static int semanage_direct_install_info(semanage_handle_t *sh,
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
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index af2b90c2729b..c3b06b671ac7 100644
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
index 2cb3abce9b6a..000510907d92 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -25,14 +25,16 @@ clean distclean:
 	rm -f test-genhomedircon-parent test-ro-store-policydb
 	rm -f test-ro-store-self
 	rm -f test-read-lock-release
+	rm -f test-install-stale-disabled
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release
+test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled
 	./$(EXECUTABLE)
 	./test-config-empty
 	./test-genhomedircon-parent
 	./test-ro-store-policydb
 	./test-ro-store-self
 	./test-read-lock-release
+	./test-install-stale-disabled
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -51,6 +53,9 @@ test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhome
 test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
+test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/libsemanage.a
+	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
 .PHONY: test-python-module-buffer
diff --git a/libsemanage/tests/regression/test_install_stale_disabled.c b/libsemanage/tests/regression/test_install_stale_disabled.c
new file mode 100644
index 000000000000..c4b31758613a
--- /dev/null
+++ b/libsemanage/tests/regression/test_install_stale_disabled.c
@@ -0,0 +1,213 @@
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
+static int warned;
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
+/*
+ * Install MODULE_NAME with the default enabled status at @priority on
+ * top of the stores as they are on disk and return the status it ends
+ * up with in the transaction, which is then dropped.
+ */
+static int install_default(uint16_t priority)
+{
+	semanage_module_key_t *modkey = NULL;
+	semanage_handle_t *sh;
+	int enabled = -1;
+
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_msg_set_callback(sh, check_message, NULL);
+	warned = 0;
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_store_root(sh, "/store");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	assert(semanage_connect(sh) >= 0);
+	assert(semanage_begin_transaction(sh) >= 0);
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
+int main(void)
+{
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
+	printf("Stale disabled module files: 19 cases passed.\n");
+	return 0;
+}
-- 
2.56.1

