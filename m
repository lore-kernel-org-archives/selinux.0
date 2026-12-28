Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492187;
	b=syN6kWFdLBmD4h972MkTqOFNtrYpySlYEX6aXuuUd/Aw7ZOe0o3jKabebUiQFE5y+4JH
	 Hi8TfesOFNKbG/5HLrWhKEY7OQx2Oulv7YkR23/t56gGC2zdBkYhX1y3PDxA10P71tZ8B
	 qg3V25UysL1tuND5PuRWlWOjNWhLS9HZmfkcO8g0DYtQNGocBI9dG/5ck8Z90rM5xbway
	 EixpI4GiL9PDt0RwrcG6r08lpCVrC72CgvnbBvidldxcAQPXW6S0dUjUEOKX0jNk7RvdA
	 dpo+DcLexysnpDjzW/GkfQkSS5lrXqmbI1fYmZcXEgMxQBqMbOxqr22j1ZX5wKk5skw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N0orV8ehJeNfLnZ2ZgBwXhhkhbZJY1z0lf18NTTkch8=;
	b=Sdm6u0Ly3n4grGz/Fo2/8h+IRdSWuuWEqnm008tb0NJWRn3wEqRKxUyBtZzUHIAj3Shj
	 nPzp659zC8nugVO7g53hqYAk1EZRsTLv3odsdrdgqicpkj4YmpIUnru0on3Eb5kViH9Q8
	 o3bLPu6BTof0nBb6M5QDrRF30zHom3/vFBNaqehdKk2gPxV9njYBC/SYDGghEYhl706LJ
	 HSUPGjB/5e5dYS9jW5r2QavKxxPk1X2Vm+eo3zd6bUsHafZdm/hlB35/IhU2zlv4SzigJ
	 SSf4OA8TOD1K6YfLgTqHYjexZuqDKlYk9uQxUtYHnTgqRfbaC/B5Fd0D2Xo9U+L0KJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqxxlUaH;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B34606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B34606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqxxlUaH
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93a40a9a01aso762092085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492186; x=1799096986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0orV8ehJeNfLnZ2ZgBwXhhkhbZJY1z0lf18NTTkch8=;
        b=WqxxlUaH56/colYKtND74sUWnPWGgxIEkwD+TOZkNbs2j948EP/i+69rpZQ777xTO3
         +m8tKKSUnepvuQ+WuOwtAaYgFKPrCFfM3R0bMjWJg4d0cn5+L7k2QluCDonHG07mZaV7
         MZ8BHYB6+H6U78+osn9lBAEOrv9JcdcII2JshVjGA4zfZH2B9/2mjP+N6pr1FvcHeYmD
         kaIObEYJRASRAXpAAHkE9B8OsFrVhEexac2Xk0ufbcEcvskJhrAPRfXvrsqeNw7jTx/D
         bwDbytVB8bZRZlu7vIfUz/k72CYP3Ngd6YIYtxn2f3Wamu0AmoJ/Vb/arJjhHAWn46QC
         9m4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492186; x=1799096986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N0orV8ehJeNfLnZ2ZgBwXhhkhbZJY1z0lf18NTTkch8=;
        b=hBHvmL74X7c5led+Dc4AQ6dzYOS8zeOB3KgdSBEg5HDcigHlaZbdFG7cP/2sztAAWZ
         zYOcYAyMYJyLmVVTUvU4ubN/iCOdxPAniq9DJa/24Lqo5+p9hi/69V+bVzO3g+GFw/1+
         9YMpiI+f1QJzAHUDyQ/42AX3mgOd1yNcW8GiZDc8PkV4AdVjUyO7Taf4Gn+b882hdUe8
         gipQyhqBIkXU0XUk+5MjTT4fvsFC+0izOfdtBbxyMvp4MtS19hNNWa8wPNiY+M/tCTKN
         lS3pT6lNSwOu9uiNF1MXC/czPW0GKRq1dnN0yrd54/eHFF4aMlpjuE3EMoJtS/tF5csw
         f1mw==
X-Gm-Message-State: AB4q+uE8gmaEikwhcFW8yfOX3UKUwO5NSxAnNX4IF/Z7Hak9wXtXEaYE
	h5eG20H5MwbcKqFdOIDz1XTsWtHRTS8njBpNqDrCM4NDWgJbHo52S4AiD8bdaB0C
X-Gm-Gg: AZFdTZeJR1zMABgKERKXlPyDLqHxhYs2oPQCIyf90xfQNTYK9m5a4mh+WfKQsKUAyd9
	DI6iH3zgKoJOPIQTNeKQCGfWn5JCiMz/37SWKIJxhJIjRpULpIpARU1QlnBwcbhDOypbDekCjuU
	x9IfrfAZX6+gb0yR5BN3pZJRR7anwhEX9pKe4AXaw/SasKiASjYoHt4Dqe9W7ZXwCzZHApAPFNL
	9PxZ6ck6EcuPlU2nREcMp76hY1PiU+rDs9aKAJlySEyAIPE00JdEtUz1fax3Rr8SNnoci8wSPy4
	XoNdaHrNlfCYLpZWd96TEZz/pLiaFAD1OVlew8g5E4STihDUJAO2tI4yvV2KK1QGTVxDvR5GVxu
	ImxvcdMnCw49w5bNtjUY8zXCqmOkG9cGRIwOEUoiSh9N3IraNmxRzeHn5IPy2In/HUJWDlOXc+3
	4nicg6DWu6rSZyBZbjQH8qEfy/TlvGqCyQQVajwgwrLJHNKzIUY+hAD9loF5DqC8GAU7ux0Qo79
	JpiYMSUGCnwgSSXa5Vfx1PuqudAsNYb2qFRP/PkuIKeERZ0dtsA/2q0mKQxWDEKzLC+Dwm7Skkv
	FdX7VCiCzA//CefVPws725WA0QvzLFp0u9qPf4V+MVUs3xqeyjax5MDI4vcAT0phWS8HGuTFF41
	m0HYpK0DVAb3mVsNOUPoWgP9GwxtKnxyhYA78nbcA/h5M7kT4teDZ3gaTfjTEKb9do3DOG3RRVU
	qaFqy2Ebhgm1vYPeT/b9mqWD1DzmgaVnvgMkXy+kQbzLqfGnsKEzhzaCeG787EakYiafNe
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr3840306685a.14.1798492185891;
        Mon, 28 Dec 2026 13:09:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 264/423] libsemanage: send login mapping audit records at commit
Date: Mon, 28 Dec 2026 16:03:35 -0500
Message-ID: <20261228210648.3758819-264-stephen.smalley.work@gmail.com>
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

semanage_seuser_modify_local() and semanage_seuser_del_local() send
their ROLE_ASSIGN and ROLE_REMOVE audit records as soon as the record
cache of the transaction is updated, with the result of that update.
The mapping is only validated and installed by semanage_commit().  A
mapping that the commit rejects, for example because its MLS range is
not valid for the policy, or one of a transaction that is never
committed, leaves a res=success record for a change that did not take
effect, and no res=failed record follows.

Keep the records of the changes that a transaction accepted in the
handle, with the names, roles and ranges looked up when the change was
made, and send them from semanage_commit() with its result.  A commit
that fails leaves none of the changes of its transaction in the
handle, so the records are dropped after either result, and by
semanage_disconnect() and semanage_handle_destroy(): a transaction
that is dropped without a commit sends no record.  A change that is
refused at once, for example outside a transaction, is still reported
as failed at once.  audit_open() is still tried when the change is
made, so that a caller whose records cannot be sent gets the error
before anything is installed.

semanage_seuser_del_local() for a login that has no local mapping
removes nothing, a mapping of the policy stays in force, and it was
audited as a successful ROLE_REMOVE.  Send no record for it.

Fixes: 56d9d20a647a ("Pull auditing into libsemanage.")
Reference: ANT-2026-HQW8DO81
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/handle.c                      |   4 +
 libsemanage/src/handle.h                      |   4 +
 libsemanage/src/seuser_internal.h             |   5 +
 libsemanage/src/seusers_local.c               | 105 ++++++
 libsemanage/tests/.gitignore                  |   1 +
 libsemanage/tests/Makefile                    |   8 +-
 .../tests/regression/test_seuser_audit.c      | 307 ++++++++++++++++++
 7 files changed, 433 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_seuser_audit.c

diff --git a/libsemanage/src/handle.c b/libsemanage/src/handle.c
index 1ff86e60046d..e88b9cb76562 100644
--- a/libsemanage/src/handle.c
+++ b/libsemanage/src/handle.c
@@ -36,6 +36,7 @@
 #include "debug.h"
 #include "semanage_conf.h"
 #include "semanage_store.h"
+#include "seuser_internal.h"
 
 #define SEMANAGE_COMMIT_READ_WAIT -1
 
@@ -357,6 +358,7 @@ int semanage_disconnect(semanage_handle_t *sh)
 	if (!sh->is_connected) {
 		return 0;
 	}
+	semanage_seuser_audit_discard(sh);
 	if (sh->funcs && sh->funcs->disconnect(sh) < 0) {
 		return -1;
 	}
@@ -371,6 +373,7 @@ void semanage_handle_destroy(semanage_handle_t *sh)
 	if (sh == NULL)
 		return;
 
+	semanage_seuser_audit_discard(sh);
 	if (sh->funcs != NULL && sh->funcs->destroy != NULL)
 		sh->funcs->destroy(sh);
 	semanage_conf_destroy(sh->conf);
@@ -408,6 +411,7 @@ int semanage_commit(semanage_handle_t *sh)
 		return -1;
 	}
 	retval = sh->funcs->commit(sh);
+	semanage_seuser_audit_commit(sh, retval >= 0);
 	sh->is_in_transaction = 0;
 	sh->modules_modified = 0;
 	return retval;
diff --git a/libsemanage/src/handle.h b/libsemanage/src/handle.h
index 7028cd98231d..571ec035ff4b 100644
--- a/libsemanage/src/handle.h
+++ b/libsemanage/src/handle.h
@@ -77,6 +77,10 @@ struct semanage_handle {
 	   >0 means wait that many seconds */
 	int timeout;
 
+	/* Audit records of the login mapping changes that are not committed
+	 * yet, sent by semanage_commit() with its result */
+	struct semanage_seuser_audit *seuser_audit;
+
 	/* these function pointers will point to the appropriate
 	 * routine given the connection type.  think of these as
 	 * simulating polymorphism for non-OO languages. */
diff --git a/libsemanage/src/seuser_internal.h b/libsemanage/src/seuser_internal.h
index 326ea4fcae4a..0b73c0ccba8d 100644
--- a/libsemanage/src/seuser_internal.h
+++ b/libsemanage/src/seuser_internal.h
@@ -20,4 +20,9 @@ extern void seuser_file_dbase_release(dbase_config_t *dconfig);
 extern int semanage_seuser_validate_local(semanage_handle_t *handle,
 					  const sepol_policydb_t *policydb);
 
+extern void semanage_seuser_audit_commit(semanage_handle_t *handle,
+					 int success);
+
+extern void semanage_seuser_audit_discard(semanage_handle_t *handle);
+
 #endif
diff --git a/libsemanage/src/seusers_local.c b/libsemanage/src/seusers_local.c
index d00e68685581..6d6743305a53 100644
--- a/libsemanage/src/seusers_local.c
+++ b/libsemanage/src/seusers_local.c
@@ -104,6 +104,73 @@ static int query_new_user(semanage_handle_t *handle,
 	return 0;
 }
 
+/* The audit record of a login mapping change that is not committed yet */
+struct semanage_seuser_audit {
+	int type;
+	char *msg;
+	char *name;
+	char *sename;
+	char *roles;
+	char *mls;
+	char *psename;
+	char *proles;
+	char *pmls;
+	struct semanage_seuser_audit *next;
+};
+
+static void semanage_seuser_audit_free(struct semanage_seuser_audit *rec)
+{
+	if (!rec)
+		return;
+
+	free(rec->msg);
+	free(rec->name);
+	free(rec->sename);
+	free(rec->roles);
+	free(rec->mls);
+	free(rec->psename);
+	free(rec->proles);
+	free(rec->pmls);
+	free(rec);
+}
+
+/* Drop the audit records of changes that are not going to be committed */
+void semanage_seuser_audit_discard(semanage_handle_t *handle)
+{
+	struct semanage_seuser_audit *rec;
+
+	while ((rec = handle->seuser_audit) != NULL) {
+		handle->seuser_audit = rec->next;
+		semanage_seuser_audit_free(rec);
+	}
+}
+
+/* Send the audit records of the login mapping changes that a commit
+ * was to install, with the result of that commit. A commit that fails
+ * leaves none of the changes of its transaction in the handle, so the
+ * records are done with either way. */
+void semanage_seuser_audit_commit(semanage_handle_t *handle, int success)
+{
+	struct semanage_seuser_audit *rec;
+	int fd;
+
+	if (!handle->seuser_audit)
+		return;
+
+	fd = audit_open();
+	if (fd < 0)
+		ERR(handle, "could not send login mapping audit records");
+
+	for (rec = handle->seuser_audit; rec && fd >= 0; rec = rec->next)
+		audit_log_semanage_message(fd, rec->type, NULL, rec->msg,
+					   rec->name, 0, rec->sename,
+					   rec->roles, rec->mls, rec->psename,
+					   rec->proles, rec->pmls, NULL, NULL,
+					   NULL, success);
+	audit_close(fd);
+	semanage_seuser_audit_discard(handle);
+}
+
 static char *semanage_user_roles(semanage_handle_t *handle, const char *sename,
 				 bool new_user)
 {
@@ -163,6 +230,7 @@ static int semanage_seuser_audit(semanage_handle_t *handle,
 	char *proles = NULL;
 	char msg[1024];
 	const char *sep = "-";
+	struct semanage_seuser_audit *rec, **tail;
 	int rc = -1;
 	strcpy(msg, "login");
 	if (previous) {
@@ -205,6 +273,31 @@ static int semanage_seuser_audit(semanage_handle_t *handle,
 		rc = fd;
 		goto err;
 	}
+	if (success) {
+		/* The change is only validated and installed by
+		 * semanage_commit(), which sends the record with its
+		 * result. */
+		rec = calloc(1, sizeof(*rec));
+		if (!rec || !(rec->msg = strdup(msg)) ||
+		    (name && !(rec->name = strdup(name))) ||
+		    (sename && !(rec->sename = strdup(sename))) ||
+		    (roles && !(rec->roles = strdup(roles))) ||
+		    (mls && !(rec->mls = strdup(mls))) ||
+		    (psename && !(rec->psename = strdup(psename))) ||
+		    (proles && !(rec->proles = strdup(proles))) ||
+		    (pmls && !(rec->pmls = strdup(pmls)))) {
+			ERR(handle,
+			    "out of memory, could not queue audit record");
+			semanage_seuser_audit_free(rec);
+			goto err;
+		}
+		rec->type = audit_type;
+		for (tail = &handle->seuser_audit; *tail; tail = &(*tail)->next)
+			;
+		*tail = rec;
+		rc = 0;
+		goto err;
+	}
 	audit_log_semanage_message(fd, audit_type, NULL, msg, name, 0, sename,
 				   roles, mls, psename, proles, pmls, NULL,
 				   NULL, NULL, success);
@@ -286,9 +379,21 @@ int semanage_seuser_del_local(semanage_handle_t *handle,
 			      const semanage_seuser_key_t *key)
 {
 	int rc;
+	int exists = 1;
+	__attribute__((format(printf, 3, 4))) void (
+		*callback)(void *, semanage_handle_t *, const char *, ...) =
+		handle->msg_callback;
 	semanage_seuser_t *seuser = NULL;
 	dbase_config_t *dconfig = semanage_seuser_dbase_local(handle);
+
+	handle->msg_callback = NULL;
+	(void)dbase_exists(handle, dconfig, key, &exists);
+	handle->msg_callback = callback;
 	rc = dbase_del(handle, dconfig, key);
+	/* Without a local mapping nothing is removed: a mapping of the
+	 * policy stays as it is, and there is nothing to audit. */
+	if (rc == 0 && !exists)
+		return rc;
 	semanage_seuser_query(handle, key, &seuser);
 	if (semanage_seuser_audit(handle, NULL, seuser, AUDIT_ROLE_REMOVE,
 				  rc == 0) < 0)
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 136a5edd5c63..79aae4fd5c51 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -26,6 +26,7 @@ test-genhomedircon-default-root
 /test-setfiles-link
 /test-refresh-cil-checksum
 /test-genhomedircon-group
+/test-seuser-audit
 /test-seuser-duplicate
 /test-final-stat-error
 /test-install-file-ext
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 89876c0f54fe..a8c2694a649e 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -48,7 +48,7 @@ clean distclean:
 	rm -f test-setfiles-link
 	rm -f test-refresh-cil-checksum
 	rm -f test-genhomedircon-group
-	rm -f test-seuser-duplicate
+	rm -f test-seuser-duplicate test-seuser-audit
 	rm -f test-final-stat-error
 	rm -f test-install-file-ext
 	rm -f test-genhomedircon-null-user
@@ -90,6 +90,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-refresh-cil-checksum
 	./test-genhomedircon-group
 	./test-seuser-duplicate
+	./test-seuser-audit
 	./test-final-stat-error
 	./test-install-file-ext
 	./test-genhomedircon-null-user
@@ -216,6 +217,11 @@ test: test-seuser-duplicate
 test-seuser-duplicate: regression/test_seuser_duplicate.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=audit_open $(LDLIBS)
 
+test: test-seuser-audit
+SEUSER_AUDIT_WRAPS = audit_open audit_close audit_log_semanage_message
+test-seuser-audit: regression/test_seuser_audit.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SEUSER_AUDIT_WRAPS)) $(LDLIBS)
+
 test: test-install-file-ext
 test-install-file-ext: regression/test_install_file_ext.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_seuser_audit.c b/libsemanage/tests/regression/test_seuser_audit.c
new file mode 100644
index 000000000000..ea539e05a287
--- /dev/null
+++ b/libsemanage/tests/regression/test_seuser_audit.c
@@ -0,0 +1,307 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <ftw.h>
+#include <libaudit.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+#include <sepol/cil/cil.h>
+#include <semanage/semanage.h>
+
+#define AUDIT_FD 1000
+
+/* SELinux user staff_u and a single sensitivity: the range s0-s1 is invalid. */
+static const char policy[] =
+	"(handleunknown allow)(mls true)(sensitivity s0)(sensitivityorder (s0))"
+	"(user system_u)(user staff_u)"
+	"(role object_r)(role system_r)(role staff_r)"
+	"(userrole system_u object_r)(userrole system_u system_r)"
+	"(userrole staff_u object_r)(userrole staff_u staff_r)"
+	"(userlevel system_u (s0))(userlevel staff_u (s0))"
+	"(userrange system_u ((s0) (s0)))(userrange staff_u ((s0) (s0)))"
+	"(userprefix system_u user)(userprefix staff_u staff)"
+	"(selinuxuserdefault system_u ((s0) (s0)))"
+	"(type kernel_t)(roletype system_r kernel_t)(roletype staff_r kernel_t)"
+	"(roletype object_r kernel_t)(sid kernel)(sidorder (kernel))"
+	"(sidcontext kernel (system_u system_r kernel_t ((s0) (s0))))"
+	"(class file (read))(classorder (file))"
+	"(allow kernel_t self (file (read)))";
+
+static const char conf[] = "module-store = direct\n"
+			   "disable-genhomedircon = true\n"
+			   "[sefcontext_compile]\npath = /bin/true\n[end]\n";
+
+static int audit_errno;
+static int audit_fds;
+static unsigned records;
+static struct {
+	int type;
+	char name[32];
+	char range[32];
+	int result;
+} last;
+
+int __wrap_audit_open(void);
+int __wrap_audit_open(void)
+{
+	if (audit_errno) {
+		errno = audit_errno;
+		return -1;
+	}
+	audit_fds++;
+	return AUDIT_FD;
+}
+
+void __wrap_audit_close(int fd);
+void __wrap_audit_close(int fd)
+{
+	if (fd < 0)
+		return;
+	assert(fd == AUDIT_FD);
+	audit_fds--;
+}
+
+int __wrap_audit_log_semanage_message(
+	int fd, int type, const char *pgname, const char *op, const char *name,
+	unsigned int id, const char *new_seuser, const char *new_role,
+	const char *new_range, const char *old_seuser, const char *old_role,
+	const char *old_range, const char *host, const char *addr,
+	const char *tty, int result);
+int __wrap_audit_log_semanage_message(
+	int fd, int type, const char *pgname, const char *op, const char *name,
+	unsigned int id, const char *new_seuser, const char *new_role,
+	const char *new_range, const char *old_seuser, const char *old_role,
+	const char *old_range, const char *host, const char *addr,
+	const char *tty, int result)
+{
+	(void)pgname;
+	(void)id;
+	(void)new_seuser;
+	(void)new_role;
+	(void)old_seuser;
+	(void)old_role;
+	(void)old_range;
+	(void)host;
+	(void)addr;
+	(void)tty;
+	assert(fd == AUDIT_FD && op && name);
+	records++;
+	last.type = type;
+	last.result = result;
+	snprintf(last.name, sizeof(last.name), "%s", name);
+	snprintf(last.range, sizeof(last.range), "%s",
+		 new_range ? new_range : "");
+	return 0;
+}
+
+static void quiet(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+	__attribute__((format(printf, 3, 4)));
+static void quiet(void *arg, semanage_handle_t *sh, const char *fmt, ...)
+{
+	(void)arg;
+	(void)sh;
+	(void)fmt;
+}
+
+static int quiet_selinux(int type, const char *fmt, ...)
+	__attribute__((format(printf, 2, 3)));
+static int quiet_selinux(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+static void quiet_cil(int level, const char *msg)
+{
+	(void)level;
+	(void)msg;
+}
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
+static semanage_handle_t *connect_store(int transaction)
+{
+	semanage_handle_t *sh = semanage_handle_create();
+	assert(sh);
+	semanage_msg_set_callback(sh, quiet, NULL);
+	semanage_select_store(sh, "test", SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, 1);
+	semanage_set_reload(sh, 0);
+	semanage_set_check_contexts(sh, 0);
+	assert(semanage_connect(sh) >= 0);
+	if (transaction)
+		assert(semanage_begin_transaction(sh) >= 0);
+	return sh;
+}
+
+static void disconnect_store(semanage_handle_t *sh)
+{
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+}
+
+static int map_login(semanage_handle_t *sh, const char *name, const char *range)
+{
+	semanage_seuser_t *seuser;
+	semanage_seuser_key_t *key;
+	int rc;
+
+	assert(semanage_seuser_create(sh, &seuser) >= 0);
+	assert(semanage_seuser_set_name(sh, seuser, name) >= 0);
+	assert(semanage_seuser_set_sename(sh, seuser, "staff_u") >= 0);
+	assert(semanage_seuser_set_mlsrange(sh, seuser, range) >= 0);
+	assert(semanage_seuser_key_extract(sh, seuser, &key) >= 0);
+	rc = semanage_seuser_modify_local(sh, key, seuser);
+	semanage_seuser_key_free(key);
+	semanage_seuser_free(seuser);
+	return rc;
+}
+
+static int unmap_login(semanage_handle_t *sh, const char *name)
+{
+	semanage_seuser_key_t *key;
+	int rc;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	rc = semanage_seuser_del_local(sh, key);
+	semanage_seuser_key_free(key);
+	return rc;
+}
+
+static int mapped(const char *name)
+{
+	semanage_handle_t *sh = connect_store(0);
+	semanage_seuser_key_t *key;
+	int exists;
+
+	assert(semanage_seuser_key_create(sh, name, &key) >= 0);
+	assert(semanage_seuser_exists(sh, key, &exists) >= 0);
+	semanage_seuser_key_free(key);
+	disconnect_store(sh);
+	return exists;
+}
+
+/* Exactly one more record was sent, and it is the given one. */
+static void sent(unsigned *seen, int type, const char *name, const char *range,
+		 int result)
+{
+	assert(records == ++*seen);
+	assert(last.type == type && last.result == result);
+	assert(!strcmp(last.name, name) && !strcmp(last.range, range));
+}
+
+int main(void)
+{
+	char root[] = "/tmp/semanage-seuser-audit-XXXXXX";
+	char path[128], data[sizeof(policy)];
+	union selinux_callback log = { .func_log = quiet_selinux };
+	semanage_handle_t *sh;
+	unsigned seen = 0;
+	FILE *fp;
+
+	selinux_set_callback(SELINUX_CB_LOG, log);
+	cil_set_log_handler(quiet_cil);
+	assert(mkdtemp(root));
+	snprintf(path, sizeof(path), "%s/etc", root);
+	assert(mkdir(path, 0700) == 0);
+	snprintf(path, sizeof(path), "%s/etc/selinux", root);
+	assert(mkdir(path, 0700) == 0);
+	snprintf(path, sizeof(path), "%s/etc/selinux/semanage.conf", root);
+	fp = fopen(path, "we");
+	assert(fp && fputs(conf, fp) >= 0 && fclose(fp) == 0);
+	assert(semanage_set_root(root) == 0);
+
+	sh = connect_store(1);
+	memcpy(data, policy, sizeof(policy));
+	assert(!semanage_module_install(sh, data, strlen(data), "base", "cil"));
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+
+	/* A committed mapping: success, but not before the commit. */
+	sh = connect_store(1);
+	assert(map_login(sh, "alice", "s0") >= 0);
+	assert(records == seen);
+	assert(semanage_commit(sh) >= 0);
+	sent(&seen, AUDIT_ROLE_ASSIGN, "alice", "s0", 1);
+	disconnect_store(sh);
+	assert(records == seen && mapped("alice"));
+
+	/* A mapping that the commit rejects: failure. */
+	sh = connect_store(1);
+	assert(map_login(sh, "bob", "s0-s1") >= 0);
+	assert(records == seen);
+	assert(semanage_commit(sh) < 0);
+	sent(&seen, AUDIT_ROLE_ASSIGN, "bob", "s0-s1", 0);
+	disconnect_store(sh);
+	assert(records == seen && !mapped("bob"));
+
+	/* A mapping that is never committed: nothing to report. */
+	sh = connect_store(1);
+	assert(map_login(sh, "carol", "s0") >= 0);
+	disconnect_store(sh);
+	assert(records == seen && !mapped("carol"));
+
+	/* A mapping that cannot enter a transaction: failure, at once. */
+	sh = connect_store(0);
+	assert(map_login(sh, "dave", "s0") < 0);
+	sent(&seen, AUDIT_ROLE_ASSIGN, "dave", "s0", 0);
+	disconnect_store(sh);
+	assert(records == seen);
+
+	/* A commit that fails leaves nothing of its transaction in the
+	 * handle: the next commit on it neither installs the mapping nor
+	 * reports it. */
+	sh = connect_store(1);
+	assert(map_login(sh, "erin", "s0") >= 0);
+	memcpy(data, "(invalid", sizeof("(invalid"));
+	assert(!semanage_module_install(sh, data, strlen(data), "bad", "cil"));
+	assert(semanage_commit(sh) < 0);
+	sent(&seen, AUDIT_ROLE_ASSIGN, "erin", "s0", 0);
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+	assert(records == seen && !mapped("erin"));
+
+	/* Removals wait for the commit as well. */
+	sh = connect_store(1);
+	assert(unmap_login(sh, "alice") >= 0);
+	assert(records == seen);
+	assert(semanage_commit(sh) >= 0);
+	sent(&seen, AUDIT_ROLE_REMOVE, "alice", "", 1);
+	disconnect_store(sh);
+	assert(records == seen && !mapped("alice"));
+
+	/* A login without a local mapping: nothing is removed. */
+	sh = connect_store(1);
+	assert(unmap_login(sh, "nobody") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+	assert(records == seen);
+
+	/* Without audit support in the kernel there is nothing to send. */
+	audit_errno = EPROTONOSUPPORT;
+	sh = connect_store(1);
+	assert(map_login(sh, "frank", "s0") >= 0);
+	assert(semanage_commit(sh) >= 0);
+	disconnect_store(sh);
+	assert(records == seen && mapped("frank"));
+
+	assert(audit_fds == 0);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+	printf("seuser audit records: 8 cases passed\n");
+	return 0;
+}
-- 
2.56.1

