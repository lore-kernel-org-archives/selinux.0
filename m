Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660232;
	b=L6k1620eSpDEYfaRboJl0zaoOM4bE+pGRqWKlH33tWhJ6XZr/DE3k3YPy04umoNndd2U
	 EmJTZ5l6w1ZllWiaowCynH9p40RcKWFa2Y8JrV8nAG4u2NjwOm/2vDSvhsVmvjQEPq5Cl
	 3Ddh3R+V45akXlLSxDZ6oB/cHHFH5fucFfALao1NMMK3OVhhtfptaOlilGsodvB9D2bAb
	 k/nTJCkHso1ohYR0VSvs022d6pLGpA4YdKRk1Pdlo2+GTLMpLgxjJTh6K4iHmpFH9mzrz
	 a2hIAjlrBbvhezcaJCaFYEdw5Eps/rljFhU0OK0SOgoI39TGH4buoy2fi0QZMlGeYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B+BMn3dfE4c/VpR75SNG/gOqNbJuMyODpjZvrI7AUxc=;
	b=OF8Qg99dSk60FCqgmxvkeHo2HTaVKpLbCnmOhT8ieaDbs8JqbI9akyq4Dh5F6MKCrFde
	 kj0vWm8SrC1OIfZbaZjimRxV3uqYA1VN05yQLmNyOeqnmfinosK0Tcaw25mqRKk7YVNAX
	 zspVLl/2Rl3JpLuhBW+eRVXbem9VpQm9dwo+VYfKpY8sIXiJtR+wxDmxNs/zNFTE4nmB2
	 CX9iuIFN9uXzNECW8G3F6fZHXgcaKtwgtc9EzobeNG07oyQCJDrzoQt2YbpxJdjgQ9UKH
	 IrA/CE4goKUSj7HaYXBsiw7+Zdzmbti2nG48fv+4zxo7q9+CallvsyphXU70b0cCrQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLxtYTFD;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC91C606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC91C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tLxtYTFD
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92651848f35so48070416d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660231; x=1799265031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+BMn3dfE4c/VpR75SNG/gOqNbJuMyODpjZvrI7AUxc=;
        b=tLxtYTFDoK3QSEn8BOi1kjEYJ4G+b06c/7qIzfKYhFINhXr1W1FcQr5uNbOGwVveqR
         r65x1BZVXYbXtpy8Svcsybfop7w/YqFlKB6mxTtm7XBkEsn7UqSHI5+pkESyboKjCsCz
         7cZxvD6WuZh//SO9yzN95h0VHl94buQ00Fv3uwGMG5e95rq9elIa3ryfSDfAfYoeqTMI
         s45ZVemeOZcul7s4PCbe/BHGrYd2nfVeNo3oCPo0pyRYknouVNGwZBgE5k87nGVFGXb7
         l3ufMCYCoD9X7cM/bm0YcY+tUVvTYC9jssEVP2cXeQ/xgrGNRSb4o5Taroeq+20n+dNr
         4Y9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660231; x=1799265031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+BMn3dfE4c/VpR75SNG/gOqNbJuMyODpjZvrI7AUxc=;
        b=0deI7gqZFgQg/Ew5+QCiW99xk7X8wmoxx8IO1wdN+x/qsHiztaMZHzgf7ZKvFWENvZ
         LWEGYk1xtQg98Ftjvuvniv08ztVIVf/AG6yXgnZSsoXlmvGjxLmDJYqRB4B2uyx/iXSO
         orIjHqa8+ePPObjiXFISHwI8mZl4KQPfyL+1JxD4WzD4ZeCiFMzZ7cePP6VkuDMBy/T4
         39HaMOaWLUEt/EK5/WO2WV4Uq7qfVMEMO0qNW8NOc/nSLkOQIkDoAvOvxnogiezkzi8P
         xn6k0OXjQkQwff2x0oKUmdQz5tKtge6E5sFoXgpbM7S4kPmgiis/fqIJp5tCOJtcOCwB
         ZMPQ==
X-Gm-Message-State: AB4q+uEY3DCtlQj/vOOwulAsEIneT7kY16iVbF0xnYTMW2KYGCCTFovw
	PddiQo5EenlHw024FlTX9s2CXppSU6RkhEE2nYh1Wfk5XLj/jYf+y20t4nzDb0mI
X-Gm-Gg: AZFdTZc0oMMWN+8Niat7paVtpYu3g/YSDhPFNPbc3QOsBYO4qjl4bTgcMalPd1Ts7Ga
	8T7VoMvPBbhgwuB7Qe8tzry/fVLfQkXV2srNvb/PRRGWguMQiM6eSIssFLHrSyN0mONzrufLmDR
	1gjYNg3tyERJdGovewA6PagqNc3pXY1g8gGf0CVAz09jtGxEh4IahlXUefFLwa2sTIAHsqnnvQD
	eLfBef7dLRecEE4rTxQuhU3JNLax3Xyg89RDX07fKlIkfvlghVockeg8jD2j/4Lct+a416y1MAU
	5ucUiKuD6EAn5fiu4oayc0oP6h4Lrr9yIP9keh7rgLG82myWfxpi5SFotzQYgUt3emM+Q2ap8Gr
	W/8HnWRXoKU0dg3vNx3Op34M2ZOEV3JsoWUxISJ3u7ZSsmZCLUKPtW4fXq7BC8pALpg4n4oROV1
	g2KkYyZZkUNI6phS7AGh/TN4qHUpsloPQ6+PwFuquJL5vbQtzADN+jiceuNWL6wMoc73h5Dz9Uu
	fugKk6NrAcoitu9aHtvmMvJXZLP6zy6YvJhDIjYY0iCztfSNO8v+nHBBiS7Jqy0SCSn10eipHW6
	Osc8k89R+Un9dET8wclfElsHWwGGHrk9nMZ7zshtiGfzYNurgihhY9uvn2ZGQdndHmmpESLnCUo
	t/99hTY3AtDkWnXlrhBya3o4QMbFPkfzOEpfGk6h52qk3R6d3bHjbVhWpa3kAiNOfaRDKlaqcpy
	Yh4KUUESPsqX8mMxHjFSSALSyKTrDOuGncrPUyfwZV94duqbC9WtKeq1VcDlHRuba/SuKS
X-Received: by 2002:ad4:5c82:0:b0:921:d630:9b7f with SMTP id 6a1803df08f44-9249fc311cbmr519223306d6.2.1798660230735;
        Wed, 30 Dec 2026 11:50:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 16/37] libsemanage: resolve the path of a store file only where that is needed
Date: Wed, 30 Dec 2026 14:47:46 -0500
Message-ID: <20261230194807.4107545-17-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

Since commit de4b7dd03c40 a rebuild of the policy takes longer.  For
the targeted policy of Fedora, with the store 16 directories deep,

    semodule -n -B    3.12.1  11.8 to 12.0 s    3.12.2  14.3 to 14.5 s

and the difference is system time.  semanage_setfiles() is called for
every file and directory that is written to the store, about 1750
times here.  The commit made it pass SELINUX_RESTORECON_REALPATH, so
that the files of a store that is reached through a symbolic link are
labeled again, and with the flag libselinux calls realpath() on the
directory of the path, which is a readlink() for each directory on the
way: 27776 calls that fail, for a store that has no link.

Call selinux_restorecon() without the flag, as before that commit, and
with it only when that fails, which it does for a link among the
directories.  The run above then takes 12.1 to 13.2 s and makes no
readlink() call.

It does not fail for a path that is spelled in another way than the
file contexts are.  The root of semodule -p and the store of -S are
taken as they are given, and libselinux looks up what it gets: with
rules for <root>/store and <root>/other,

    <root>/other/../store/active    gets the label of <root>/other
    <root>/./store/active           gets no label
    store/active, from <root>       gets no label

and a path without a label is not an error for selinux_restorecon().
So a path that does not begin at the root directory, or that has "."
or ".." as a component, is resolved at once.  Any other path without
a link is the name of the place where the file is; doubled and
trailing slashes are removed by the lookup itself.

The test of that commit now counts the calls that resolve the path:
none for a store that is a directory.  It also labels a file of the
store by each of these spellings and checks the inode and the label,
and that the path is resolved in the one call that is made.

Fixes: de4b7dd03c40 ("libsemanage: relabel the files of a store that is reached through a link")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 41 +++++++++--
 libsemanage/tests/Makefile                    |  2 +-
 .../tests/regression/test_setfiles_link.c     | 71 ++++++++++++++++++-
 3 files changed, 108 insertions(+), 6 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index f0bee39bf88d..ff227b9cfb17 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -4718,12 +4718,35 @@ log_callback_mute(__attribute__((unused)) int type,
 	return 0;
 }
 
+/* Whether a path can be the name that its file has: one from the root
+ * directory with no "." and no ".." on the way.  A path of another kind is
+ * not what the file contexts are written for, wherever it leads. */
+static bool semanage_path_is_plain(const char *path)
+{
+	if (*path != '/')
+		return false;
+	while (*path) {
+		size_t len;
+
+		path += strspn(path, "/");
+		len = strcspn(path, "/");
+		if (path[0] == '.' &&
+		    (len == 1 || (len == 2 && path[1] == '.')))
+			return false;
+		path += len;
+	}
+	return true;
+}
+
 /* Make sure the file context and ownership of files in the policy
  * store does not change */
 void semanage_setfiles(semanage_handle_t *sh, const char *path)
 {
 	struct stat sb;
 	int fd;
+	bool resolve = !semanage_path_is_plain(path);
+	const unsigned int flags = SELINUX_RESTORECON_SET_SPECFILE_CTX |
+				   SELINUX_RESTORECON_IGNORE_NOENTRY;
 
 	union selinux_callback cb_orig = selinux_get_callback(SELINUX_CB_LOG);
 	union selinux_callback cb = { .func_log = log_callback_mute };
@@ -4735,10 +4758,20 @@ void semanage_setfiles(semanage_handle_t *sh, const char *path)
 	 * since this is not a critical operation. A directory on the way to
 	 * the store or to the policy can be a symbolic link, which libselinux
 	 * follows only if it is asked to. The file is then labeled as
-	 * restorecon labels it, by the path of the place where it is. */
-	selinux_restorecon(path, SELINUX_RESTORECON_SET_SPECFILE_CTX |
-					 SELINUX_RESTORECON_IGNORE_NOENTRY |
-					 SELINUX_RESTORECON_REALPATH);
+	 * restorecon labels it, by the path of the place where it is.
+	 *
+	 * To follow them libselinux resolves the directory of each path it
+	 * is given, one readlink() per directory on the way, and this is
+	 * called for every file of the store. So ask for that only where
+	 * it is needed. That is so for a path that is not plain, as the
+	 * root or the store given by the caller can make it: libselinux
+	 * looks up the path as it is spelled, finds no label for it or
+	 * the label of another place, and neither is an error. A plain
+	 * path is the place where the file is unless it has such a link,
+	 * and with one libselinux fails. */
+	if (resolve || selinux_restorecon(path, flags) < 0)
+		(void)selinux_restorecon(path,
+					 flags | SELINUX_RESTORECON_REALPATH);
 	/* restore log_logging */
 	selinux_set_callback(SELINUX_CB_LOG, cb_orig);
 	/* Make sure "path" is owned by root */
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 675563362105..29620acd81c9 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -301,7 +301,7 @@ test-port-legacy-range: regression/test_port_legacy_range.c ../src/libsemanage.a
 
 test: test-setfiles-link
 test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -Wl,--wrap=selinux_restorecon -o $@ $^ $(LDLIBS)
 
 test: test-cache-serial-error
 test-cache-serial-error: regression/test_cache_serial_error.c ../src/libsemanage.a
diff --git a/libsemanage/tests/regression/test_setfiles_link.c b/libsemanage/tests/regression/test_setfiles_link.c
index 0e18e5b6f5b6..e68a1076df42 100644
--- a/libsemanage/tests/regression/test_setfiles_link.c
+++ b/libsemanage/tests/regression/test_setfiles_link.c
@@ -18,6 +18,7 @@
 
 #define STORE_CONTEXT "system_u:object_r:semanage_store_t:s0"
 #define MOVED_CONTEXT "system_u:object_r:moved_store_t:s0"
+#define OTHER_CONTEXT "system_u:object_r:other_tree_t:s0"
 
 /*
  * The xattr calls of libselinux end up in the functions below. Every
@@ -25,7 +26,8 @@
  * most recent one is remembered here along with the inode it was for.
  */
 static ino_t labeled;
-static char label[sizeof(STORE_CONTEXT) + sizeof(MOVED_CONTEXT)];
+static char label[sizeof(STORE_CONTEXT) + sizeof(MOVED_CONTEXT) +
+		  sizeof(OTHER_CONTEXT)];
 
 ssize_t getxattr(const char *path, const char *name, void *value, size_t size)
 {
@@ -72,6 +74,23 @@ int lsetxattr(const char *path, const char *name, const void *context,
 	return keep_label(&sb, context, size);
 }
 
+/*
+ * libsemanage calls this for every file that it writes to the store. Count
+ * the calls, and those that have libselinux resolve the directory of the
+ * path, which costs a readlink() for each directory on the way.
+ */
+static unsigned int calls, resolved;
+
+int __real_selinux_restorecon(const char *path, unsigned int flags);
+int __wrap_selinux_restorecon(const char *path, unsigned int flags);
+int __wrap_selinux_restorecon(const char *path, unsigned int flags)
+{
+	calls++;
+	if (flags & SELINUX_RESTORECON_REALPATH)
+		resolved++;
+	return __real_selinux_restorecon(path, flags);
+}
+
 /* The last label set was @context, and it was set on @path. */
 static void check_labeled(const char *path, const char *context)
 {
@@ -82,11 +101,26 @@ static void check_labeled(const char *path, const char *context)
 	labeled = 0;
 }
 
+/*
+ * @path is another spelling of a file of the store.  The file gets the
+ * label of the store, and libselinux is called once for it, to resolve the
+ * path: as it is spelled, the path has no label or the one of another place,
+ * and libselinux does not fail for either.
+ */
+static void check_spelling(semanage_handle_t *sh, const char *path)
+{
+	calls = resolved = 0;
+	semanage_setfiles(sh, path);
+	check_labeled(path, STORE_CONTEXT);
+	assert(calls == 1 && resolved == 1);
+}
+
 int main(void)
 {
 	char tmp[] = "/tmp/semanage-setfiles-link-XXXXXX";
 	char root[PATH_MAX];
 	char fc[PATH_MAX], store[PATH_MAX], moved[PATH_MAX], path[PATH_MAX];
+	char other[PATH_MAX], spelled[PATH_MAX];
 	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
 	struct selabel_handle *handle;
 	unsigned int setup = SELINUX_RESTORECON_IGNORE_MOUNTS |
@@ -98,12 +132,15 @@ int main(void)
 	assert(snprintf(fc, sizeof(fc), "%s/file_contexts", root) > 0);
 	assert(snprintf(store, sizeof(store), "%s/store", root) > 0);
 	assert(snprintf(moved, sizeof(moved), "%s/moved", root) > 0);
+	assert(snprintf(other, sizeof(other), "%s/other", root) > 0);
 
 	/* The configured name of the store, and where it is moved to. */
 	fp = fopen(fc, "w");
 	assert(fp);
 	assert(fprintf(fp, "%s(/.*)?\t%s\n", store, STORE_CONTEXT) > 0);
 	assert(fprintf(fp, "%s(/.*)?\t%s\n", moved, MOVED_CONTEXT) > 0);
+	/* a directory beside the store, with a label of its own */
+	assert(fprintf(fp, "%s(/.*)?\t%s\n", other, OTHER_CONTEXT) > 0);
 	assert(fclose(fp) == 0);
 	handle = selabel_open(SELABEL_CTX_FILE, &option, 1);
 	assert(handle);
@@ -117,7 +154,38 @@ int main(void)
 	assert(snprintf(path, sizeof(path), "%s/active", store) > 0);
 	assert(semanage_mkdir(&sh, path) == 0);
 	check_labeled(path, STORE_CONTEXT);
+	/* No path had to be resolved for that. */
+	assert(resolved == 0);
+
+	/*
+	 * The root or the store that the caller gives need not be spelled
+	 * like that.  Through the other directory the path has that one's
+	 * label, and with "." in it or from the working directory it has
+	 * none: the file gets the label of the place where it is.
+	 */
+	assert(mkdir(other, 0700) == 0);
+	assert(snprintf(spelled, sizeof(spelled), "%s/../store/active", other) >
+	       0);
+	check_spelling(&sh, spelled);
+	assert(snprintf(spelled, sizeof(spelled), "%s/./store/active", root) >
+	       0);
+	check_spelling(&sh, spelled);
+	assert(snprintf(spelled, sizeof(spelled), "%s/active/.", store) > 0);
+	check_spelling(&sh, spelled);
+	assert(chdir(root) == 0);
+	check_spelling(&sh, "store/active");
+	check_spelling(&sh, "./store/active");
+	assert(chdir("/") == 0);
+	/* Names that only begin with a dot are plain. */
+	assert(snprintf(spelled, sizeof(spelled), "%s/..active", store) > 0);
+	calls = resolved = 0;
+	assert(semanage_mkdir(&sh, spelled) == 0);
+	check_labeled(spelled, STORE_CONTEXT);
+	assert(calls == 1 && resolved == 0);
+	assert(rmdir(spelled) == 0);
+	assert(rmdir(other) == 0);
 	assert(rmdir(path) == 0);
+	resolved = 0;
 
 	/*
 	 * Now the store is a symbolic link to where the directory went. Its
@@ -131,6 +199,7 @@ int main(void)
 	assert(snprintf(path, sizeof(path), "%s/active/commit_num", store) > 0);
 	assert(semanage_copy_file(&sh, fc, path, 0600, false) == 0);
 	check_labeled(path, MOVED_CONTEXT);
+	assert(resolved > 0);
 
 	selinux_restorecon_set_sehandle(NULL);
 	assert(unlink(path) == 0 && unlink(fc) == 0 && unlink(store) == 0);
-- 
2.56.1

