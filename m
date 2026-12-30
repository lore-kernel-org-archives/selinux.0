Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660227;
	b=FfUSjFO0Cu1CkwOfCi571uUvKOUrUzk2I2g2Yy8RijmE4Wmy3YO3+2pSXyq0Z8v9x+9G
	 9Zor9aw/zAdUcmHC+UZJB0SUIbqz7JCDGRGfBfS9nn6ejv4hcVh1/ZKU1nkheURH1B+kh
	 tLKnMEu9tJqFkz/jcaaikVzG3XO15GqRZUwnmGBjnspQmpcjTgRAIwXvpJcTeogmR5BL1
	 i0heHUlVOzUKvHukGCzXelGpzOrQGv0O5rK/e7Y+WN4aqHaMGHf0SvRnVPUHiQBO6rcsp
	 /Lq713QNPCuFaP0Hn/+v3p2K1zy90CsyfLxktKZgVOybeBomqIpd8B4sGnXu371dGDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tH0V6NyYgM/ss7Kr7Ry1hV5P3CpRTbTLP9WMgeutuqA=;
	b=HnvZkZc4XKWDMDniHzxO80u9cOQopjuIgQg2zUNacJ+Nn37g6yxZy+QIYWhnCnuSfT7b
	 ljmyFxOjGwiW3/VowJ69FtpRgaCVAXan2fDLxMzP7WUCJ27e58G/AZ15U5RBIFRMuTKc0
	 szvslocNNjXMuhet+peeKjkRcAY2kx8TwNuwkbmpGlk90N+Gdn8DtYIIhpTWAwjyYWPuy
	 zbb03Mmo82eCqUXfCYLBTBzOEHEQOicxmu4txIxmNbVzr5vQEMhTQOsg8d4cmwLqNppBP
	 vtczlU4w4MwkR8jZ6BpD7LndoAGP6g2YzaUA4SlMTkQ0CO+NRLJl4Mf25SqO6nzRV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8idExda;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B20606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B20606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8idExda
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9248b332c86so72294866d6.2
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660226; x=1799265026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tH0V6NyYgM/ss7Kr7Ry1hV5P3CpRTbTLP9WMgeutuqA=;
        b=u8idExdaN3N1fOIqFryIuAm74/ngzGNzlI2fHatNq5t/LFBZiMsHoWsKtUHjZlXaoe
         4zZ7Gh+ilhTWXA72hzojo+DKtinSIw4zPDP0e4V9FvRUBqlr9ij6qXUlJlR64YQSSHuE
         n/0HOSVQzckj6YX8l3wcbVUuGaZrDHBn7lGeWMzCa+XM48CT82aLjfGYGgiWnYEMnXBK
         Ak7lnYMiwhFNmzyzjp79iPPeI58YTm1SSJZsGs921q7Z3m7zvKdN1GG65BNtbTz2YKaO
         92lqrvl6lQkQ+2WekZc4wd3pIVRfr7JCc0jXCPgGeroZsUmVVAZ6wC8wMEHCgFo2+t3o
         ZhaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660226; x=1799265026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tH0V6NyYgM/ss7Kr7Ry1hV5P3CpRTbTLP9WMgeutuqA=;
        b=CP31TZCfDG5g4zC75M3Xgk7JIULPO7tU5s0H+Vp8FYYJ4Zjwv0yx+GdaGhdFXht1Ho
         9tBj6uh/r+xDIyX7osWcY4RozRMsB7FBUxnzv6h3vFn7R2tGQCgMSD3tNGG1PjxJKSGA
         PyrFLMuBfYkYs9kucvejfCQdSs78YDCLupl5kcjjGeIsuRKxTE0FIRWMCXwNebIPsiUe
         N/TVxcXgRr6jCB8xbOrEETBNIjvJ/nDwH4fU1zzzuzD2us9hl0D8x504DJDMAMKbVvhO
         a6KGF16zSNkm9kHW8MwmivhdCK894Cu5PANOkunjrP0S7u7H/0UqJL4n8cub3S0AQgHf
         py8g==
X-Gm-Message-State: AB4q+uEk+UnLa7bmB9NNm5Gzsy8yhmipWu10eSaJJcaDKtZiYkg7q9zn
	jloGYMYoMP2tDdHAbgWjPg9R/fP8LEEHJ2Kkb37qUsDdF0hHsJUCa22s15NBAAGq
X-Gm-Gg: AZFdTZeDAYDeeonS1lnyPcrPI8BaYcbx2e0OZ6IWgN/YtaYYa1isFoFErz53XPYIrUe
	O1XqlhgjlBHuEHJv0Wzs3A5Ay+Yb0v51pA9gwJYeC2TZMmkr+A38bDVc4d7m4ge3yaz2HLX/4WC
	9dSVYyi4RKB36L1cOchznej/W4XGr+K1mE1LfUPd9ktDc6eGC/5suZh0ihPwNLI7AKHEe0JaTsi
	4tvUjNFEQJALjL7Ko3gkUqwFJjm2R1Zjfz2Hf0vKL4Xdij4PRFhY3njtW73cXq6CIITZLxiPdWp
	/ebvhdpHubKTGCzsDsteiTY9/BuPyeGJaYFLOeMkt3+g6XIm9Q2iGYvpXsZMVcoc+pUlVZZHXAZ
	xvivMhCe1YCLjUFKuP7E/cd6DtP5XoHSZGa0sQEIPMyDqJIamVER2xvxoxEt8eFPvq0V/V7qPaI
	EJJpJEPF3X6mJ2qZP0Z4FQGI9S9AToTqci7m1SxEAelNLYPBw1KnORAwkRgQQn6ZbZ0aHzhCSPS
	+S0ieg/kVsnjPrbzhB4f6NE3na43ljaM5lcK5XEbiCxduN3MKoy9590UXkLB8gTok4InBGYgYEF
	9dVD/aHQdBMMyyygCmNpYxHU6mL6gI33OfA9X0JWo3fp+iCuvUEX2zFNB+5/VvXR66Om0W86AC0
	qQAEb5qykMT43KdhK8iAJJoWWnGUx4cQ2G3e/yppnBw+Wn8DXtTBOofqamygDEQoAacU0fJMAUL
	zlxhnoZcstri6QvKN/hL2/dFTmYl73sEACq4vY+xlyJjpY6M7PD14vfTjcSzDqRbYUe/iP
X-Received: by 2002:a05:6214:848b:20b0:925:c0b3:48e5 with SMTP id 6a1803df08f44-925c0b34e9emr324553886d6.11.1798660226078;
        Wed, 30 Dec 2026 11:50:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 08/37] libsemanage: do not remove a file to put an installed file back
Date: Wed, 30 Dec 2026 14:47:38 -0500
Message-ID: <20261230194807.4107545-9-stephen.smalley.work@gmail.com>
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

When a commit fails after it has installed its files, each file of
before is put back by a link to the kept file and a rename.  The link
was made beside the installed file, as <file>~prev, and whatever had
that name was removed first: a failed commit deleted, for example, an
/etc/selinux/<store>/contexts/files/file_contexts~prev that somebody
had put there.

Make the link in the directory of the kept files,
/etc/selinux/<store>/.semanage-prev, which is on the same file system
and where every name is one of this library.  One name is enough, as
the files are put back one after the other, and it is removed with
the kept files.

The test for failed installs has such a file beside the installed
file contexts and compares it with the others; without the change it
is reported as removed.  The two tests that keep a file from being
put back now do that with the new name.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 19 ++++++++++++++-----
 .../tests/regression/test_failed_install.c    |  9 ++++++---
 .../regression/test_stale_kernel_policy.c     | 11 +++++++++--
 3 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index df0953471883..e38a50af1015 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2329,6 +2329,7 @@ cleanup:
  */
 #define SEMANAGE_FINAL_PREV "/.semanage-prev"
 #define SEMANAGE_FINAL_PREV_RECORD "/record"
+#define SEMANAGE_FINAL_PREV_LINK "/link.tmp"
 #define SEMANAGE_FINAL_PREV_HIGHER 64
 
 enum semanage_prev_file {
@@ -2588,6 +2589,11 @@ static int semanage_forget_final(semanage_handle_t *sh)
 			       sizeof(path)) < 0)
 		return -1;
 	(void)unlink(path);
+	/* the link that a file was being put back by */
+	if (semanage_prev_path(sh, SEMANAGE_FINAL_PREV_LINK, path,
+			       sizeof(path)) < 0)
+		return -1;
+	(void)unlink(path);
 
 	/* The kernel policies with a higher version were named by the
 	 * record: whatever has the name of a kernel policy where they are
@@ -2887,15 +2893,15 @@ static int semanage_put_back_final(semanage_handle_t *sh, const char *suffix)
 	char path[PATH_MAX];
 	char tmp[PATH_MAX];
 	struct stat kept, sb;
-	int n, m;
+	int n;
 
 	n = snprintf(dst, sizeof(dst), "%s%s",
 		     semanage_final_path(SEMANAGE_FINAL_SELINUX,
 					 SEMANAGE_FINAL_TOPLEVEL),
 		     suffix);
-	m = snprintf(tmp, sizeof(tmp), "%s~prev", dst);
-	if (n < 0 || (size_t)n >= sizeof(dst) || m < 0 ||
-	    (size_t)m >= sizeof(tmp) ||
+	if (n < 0 || (size_t)n >= sizeof(dst) ||
+	    semanage_prev_path(sh, SEMANAGE_FINAL_PREV_LINK, tmp, sizeof(tmp)) <
+		    0 ||
 	    semanage_prev_path(sh, suffix, path, sizeof(path)) < 0 ||
 	    lstat(path, &kept) < 0) {
 		ERR(sh, "Could not put %s back.", dst);
@@ -2906,7 +2912,10 @@ static int semanage_put_back_final(semanage_handle_t *sh, const char *suffix)
 	    sb.st_ino == kept.st_ino)
 		return 0;
 	/* By another link to the kept file, which stays where it is until
-	 * all files are back: this can be done again. */
+	 * all files are back: this can be done again.  The link is made in
+	 * the directory of the kept files, where every name is one of this
+	 * library: beside the installed file it would take the place of
+	 * whatever has its name there. */
 	if ((unlink(tmp) < 0 && errno != ENOENT) ||
 	    linkat(AT_FDCWD, path, AT_FDCWD, tmp, 0) < 0) {
 		ERR(sh, "Could not put %s back as %s.", path, dst);
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index f8efac643ce9..14e2c17df4f1 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -61,6 +61,7 @@
 #define OTHER INSTALLED "/contexts/netfilter_contexts"
 #define SAVED INSTALLED "/.semanage-prev"
 #define RECORD SAVED "/record"
+#define LINK SAVED "/link.tmp"
 #define STORES "var/lib/selinux/" STORE
 #define ACL "system.posix_acl_access"
 #define SUBS INSTALLED "/contexts/files/file_contexts.subs"
@@ -515,6 +516,8 @@ static void test_failed_install(enum failure how)
 		assert(symlink("seusers.real", SEUSERS) == 0);
 		write_file(OTHER ".real", "# none\n");
 		assert(symlink("netfilter_contexts.real", OTHER) == 0);
+		/* and a file that has another name beside one of them */
+		write_file(FC "~prev", "# not of a commit\n");
 	}
 	save_installed();
 	check_loaded();
@@ -726,7 +729,7 @@ static void test_incomplete(enum failure how)
 	if (how == LOST)
 		write_file(HOOK, "rm " SAVED "/contexts/files/file_contexts\n");
 	else
-		write_file(HOOK, "mkdir " FC "~prev\n");
+		write_file(HOOK, "mkdir " LINK "\n");
 	rejected_commit();
 	assert(unlink(HOOK) == 0);
 	assert(unlink("load.sh.refuse") == 0);
@@ -768,7 +771,7 @@ static void test_incomplete(enum failure how)
 		write_file(SAVED "/contexts/files/file_contexts", f->data);
 		replaced = FC;
 	} else if (how == UNREADABLE) {
-		assert(rmdir(FC "~prev") == 0);
+		assert(rmdir(LINK) == 0);
 		data = read_file(RECORD, &len);
 		assert(data);
 
@@ -819,7 +822,7 @@ static void test_incomplete(enum failure how)
 		      "put back, with a record that cannot be read: ", FC);
 		free(data);
 	} else {
-		assert(rmdir(FC "~prev") == 0);
+		assert(rmdir(LINK) == 0);
 	}
 
 	/* The next transaction puts the files back before it does anything
diff --git a/libsemanage/tests/regression/test_stale_kernel_policy.c b/libsemanage/tests/regression/test_stale_kernel_policy.c
index eb6f6f829dcc..4258cd238ccf 100644
--- a/libsemanage/tests/regression/test_stale_kernel_policy.c
+++ b/libsemanage/tests/regression/test_stale_kernel_policy.c
@@ -274,9 +274,16 @@ static bool names_policy(const char *path, int vers, const char *after)
 static int test_linkat(int olddirfd, const char *oldpath, int newdirfd,
 		       const char *newpath, int flags)
 {
-	/* into the directory of the kept files, and back from there */
+	char kept[PATH_MAX];
+	size_t len, plen = strlen(oldpath);
+
+	/* into the directory of the kept files, and from the file there to
+	 * the link that is renamed to the installed one */
+	len = snprintf(kept, sizeof(kept), "/" SAVED "/policy/policy.%d",
+		       fail_link);
 	if (names_policy(oldpath, fail_keep, "") ||
-	    names_policy(newpath, fail_link, "~prev")) {
+	    (fail_link && plen >= len && !strcmp(oldpath + plen - len, kept) &&
+	     strstr(newpath, "/" SAVED "/link.tmp"))) {
 		errno = EPERM;
 		return -1;
 	}
-- 
2.56.1

