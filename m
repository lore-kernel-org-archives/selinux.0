Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217978;
	b=rReONHX7h0xFieOz3pYjZs/VRjtDiI6UmtqLvEwfgQAf+QFSl8Xzeejz5+Oo9qlzmPoh
	 H6xeYMG8eNfyWOwMVTNcNiD3xPkF3R2TAl2XoMY1gYm+HAh3XTXHMu9oCOziqKDahwhKY
	 Vy5AOWWmo9adQKcX6BS/JFdET48igHAlzK7ZZ99N82c58vRQzZuPFj6dKtQEbQnQSt1+C
	 vXj1qJrGRGO00D3WTgSpdPu/cCHrp0rZ2VA481O7ExJmqiPsB/fzXUjMhNnuLRzZu/U54
	 a9/PcVKIPhLzA/9RjBJF67e+zvwb5ZNWWWhPJKyRpxeilIlj7EmRubjorn69YfYFEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2EDYEzO0Vq2DByQyKHnfYwV05sVEIadWClO2DP6r4IY=;
	b=zBKaYMBXGuyOiIYcBTC6toDRzJ/fbsOfo21DPbBzOhGOvSi/F719Rg6lLpTOULhtRlhA
	 +8TPJzQ/USlyPb13QlXdtqqvD1ocpLeXB/iTGGDvYJ2ABpFkLc6QvLMIUIou13odrjwqx
	 b6eEZxAxdAzts4TbEPkozUQqNQO2nsp2ZUawoazhnWD52fm7g1gt2fL1vw17i63l20Ska
	 plhocFzctUkCjfqNYUA8r4jWvPSmnhuMF1tHcEA6RntxGyn+oiP52gKzpxSWVOatbnJy7
	 ND0whhyD9mESAA8jOmIEnOMhwfT2O0YBPkC5X7sWVC2u/l7iEsZMreMHTXK5scKHBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMBwwyI2;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDCC606A31A
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMBwwyI2
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f20b304c0so1166142485a.3
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217977; x=1796822777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2EDYEzO0Vq2DByQyKHnfYwV05sVEIadWClO2DP6r4IY=;
        b=rMBwwyI2X1xx/yHdfc98poFv8ajMCm8ue0BPoFgANKPpM/UkcsLXAr4bCTTBNWxuha
         KTiVxMT1egST/qCdx7N/XxLncVHb6iVAWZXjQ9Ll+xS78b+cseT54Ey+iAmD4/6ioKbo
         JKIezO+bUY0gR9tmJSqc3CuWO6WXK87pmmaV0G8Ye810+cR3PAf35Y7lfIoViK1Hvw59
         uTAPkitT4nDC0u4Y2e2a6nrcYMWXoxuLmPvl6oAbvambQTgktM7UIeQM0IgRI2d45MAq
         oQAxHVBKcs4NwaadahBwkY95NUy0ezhJhUcC5pWxysL0E3+3FLdr15dGnUj6MB/RpD9J
         yLNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217977; x=1796822777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EDYEzO0Vq2DByQyKHnfYwV05sVEIadWClO2DP6r4IY=;
        b=GHVlGLPUtfm6N55k8zXAkHAyNhqBCL/02FhuxO/A9gB8723++rxZo/AMnIhv4DMZnB
         9vsSEFb/A4jDebuyQRrJ3Wrkt0x60PPUkbG70q+aUsZWt5VYbXmTiuqgQBwhnXARCNsK
         pI0Xpl4AaIdVnXopuThfSGuo5nfSF40hlxm6tTjFho9pqILXEK67h/7Gqvs+fWxojJsc
         rGesiQODe1AW8Wn8vn+2RUP8scw9Vk3AcZDey476Mo5jgw9ODPvNHGfBU5zPpZdw04gV
         sSdKjxa5wSGzmsm2d4kToc8GPr4hqAVJ11JdRSqm1FGYoEBvpfu1MVt5hdSPBnVEe5wb
         gEww==
X-Gm-Message-State: APuU4Z8xkrrGuj7BiNaFZfSdaLXjGIEZkWYOjKKgGjo9wIDV9vKwAlKB
	DhPCK3D6db1+QCuO6+mkWwm0OdBzNECmp1JDp+nLMUSmlSI/Fho4DGcS6e5MOuuI
X-Gm-Gg: AZFdTZd/Xm32C0ruQGptTBF1eb9NtlgyWBGWQ8FjsdkNQVYAhUhA+UII7XiYAHvduVl
	6fNc4DLC1hEqMfE16I/qDirb1OUv1yIWtwfbXzOJrtBAouXEAfPGj/ulZFRE34vCjrSNe4pjFXT
	tqLUzi3bVnWBfGA+uAgvKOSuuMOHC/DFHjvhFVxcvZ0J70QalXQe0klxCG7VRMl9R7pfZfRSR0W
	eMrLGqRr9y+QkSaLuqsU1diEXc7kAYuh+Rjb2TJ0sXpXNM/cw4vsbVF8mn1g0wEqs5DWW7r18BG
	8Htyf/J9VDG8DlzllrUm3lAJdesnJj4nEAqYhNN5fTgG6vXaN2BYW1n7TNL/gDyRRA5N2WP9JyJ
	44vskvgQeGZTSNNHwUR170ZPD8pzJ14Sjk3Jsyiy1zvojHdKGZbi14sHaiv/u8Z7tn/dEB+qbj4
	LwbpvY3hcJCmJEzoLO/xsidtx1Tp0XKgITxnfvllYSIk2pxSoRYKgabtNt+chWlUnjbG9gSIaG2
	QhIfcLMujVt3MjMjv6BXWJ1vDKAF837slX/HP6xizOv4+jrbyErPrw7FI485BCq0jeNuJB3pKe/
	apKm+dr6lBREL/4xJ8dD9MojUFAlTx57FT5AKWNB8NXTHdki4muKc8AZL8jP8FkY2Ljml1q/Pg7
	vofe33hbikX1+94/EjnEsTiwYadvNnVabhnqBhU/+04LOKfbggG3gSSJzqSy+H5IyFlefWGj3sn
	DWRJthLs21r/lbkOe5wNX/fDYUKsU8oTGnW2CEfUIp8GndvA==
X-Received: by 2002:a05:620a:1995:b0:949:7b7e:c101 with SMTP id af79cd13be357-949ba7e2262mr7265228885a.6.1796217976668;
        Wed, 02 Dec 2026 05:26:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 06/19] sandbox/seunshare: copy back to the validated -t directory
Date: Wed,  2 Dec 2026 08:25:35 -0500
Message-ID: <20261202132549.117317-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Copy back to the validated -t directory using its pin.

Reference: ANT-2026-UMIFVIWQ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.c | 38 ++++++++++++++++++++++----------------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index f51441c1..e518f7e7 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -151,9 +151,10 @@ static int set_signal_handles(void)
 	} while (0)
 
 /**
- * Spawn external command with dropped privileges.
+ * Spawn external command with dropped privileges. If @cwd_fd is not -1,
+ * the command is run with that directory as its working directory.
  */
-static int spawn_command(char **cmd, uid_t uid)
+static int spawn_command(char **cmd, uid_t uid, int cwd_fd)
 {
 	int childpid;
 	int status = -1;
@@ -171,6 +172,11 @@ static int spawn_command(char **cmd, uid_t uid)
 		if (drop_privs(uid) != 0)
 			exit(-1);
 
+		if (cwd_fd >= 0 && fchdir(cwd_fd) < 0) {
+			perror(_("Unable to change working directory"));
+			exit(-1);
+		}
+
 		status = execv(cmd[0], cmd);
 		exit(status);
 	}
@@ -590,9 +596,11 @@ static int setfsuid_checked(uid_t old, uid_t new)
  * Clean up runtime temporary directory.  Returns 0 if no problem was detected,
  * >0 if some error was detected, but errors here are treated as non-fatal and
  * left to tmpwatch to finish incomplete cleanup.
+ * If @copy_content is set, the content is first copied back to the
+ * user-specified directory, which must be passed pinned as @src_fd.
  */
-static int cleanup_tmpdir(const char *tmpdir, const char *src,
-			  struct passwd *pwd, int copy_content)
+static int cleanup_tmpdir(const char *tmpdir, int src_fd, struct passwd *pwd,
+			  int copy_content)
 {
 	char **args;
 	int rc = 0;
@@ -615,14 +623,10 @@ static int cleanup_tmpdir(const char *tmpdir, const char *src,
 			free_args(args);
 			return 1;
 		}
-		if (asprintf(&args[6], "%s/", src) == -1) {
-			fprintf(stderr, _("Out of memory\n"));
-			free_args(args);
-			return 1;
-		}
+		strdup_or_err(args, 6, ".");
 		args[7] = NULL;
 
-		if (spawn_command(args, pwd->pw_uid) != 0) {
+		if (spawn_command(args, pwd->pw_uid, src_fd) != 0) {
 			fprintf(stderr,
 				_("Failed to copy files from the runtime temporary directory\n"));
 			rc++;
@@ -760,10 +764,10 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 	if (setfsuid_checked(pwd->pw_uid, 0) < 0)
 		goto err;
 
-	if (spawn_command(cmd, pwd->pw_uid) != 0) {
+	if (spawn_command(cmd, pwd->pw_uid, -1) != 0) {
 		fprintf(stderr,
 			_("Failed to populate runtime temporary directory\n"));
-		cleanup_tmpdir(tmpdir, src, pwd, 0);
+		cleanup_tmpdir(tmpdir, -1, pwd, 0);
 		created = false;
 		goto err;
 	}
@@ -815,6 +819,7 @@ int main(int argc, char **argv)
 	struct stat st_runuserdir_s;
 
 	int fd;
+	int fd_tmpdir_s = -1;
 
 	const struct option long_options[] = {
 		{ "homedir", 1, NULL, 'h' },	  { "tmpdir", 1, NULL, 't' },
@@ -952,12 +957,11 @@ int main(int argc, char **argv)
 		close(fd);
 	}
 	if (tmpdir_s) {
-		fd = pin_dir(tmpdir_s, &st_tmpdir_s);
-		if (fd < 0)
+		fd_tmpdir_s = pin_dir(tmpdir_s, &st_tmpdir_s);
+		if (fd_tmpdir_s < 0)
 			return -1;
 		if (check_owner_uid(uid, tmpdir_s, &st_tmpdir_s))
 			return -1;
-		close(fd);
 	}
 	if (runuserdir_s) {
 		fd = pin_dir(runuserdir_s, &st_runuserdir_s);
@@ -1344,9 +1348,11 @@ childerr:
 			execcon);
 
 	if (tmpdir_r)
-		cleanup_tmpdir(tmpdir_r, tmpdir_s, pwd, 1);
+		cleanup_tmpdir(tmpdir_r, fd_tmpdir_s, pwd, 1);
 
 err:
+	if (fd_tmpdir_s >= 0)
+		close(fd_tmpdir_s);
 	free(tmpdir_r);
 	return status;
 }
-- 
2.56.1

