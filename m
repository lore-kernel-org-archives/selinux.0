Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660231;
	b=j713/JHhzTbiPMapPAablpi4U1pRTyAcPNh5DX2/UWCvsW9Nm7wQYzbXbxoz8ezGoMTs
	 dgMD1S418nce7aOOlWkboVEL59f9KsvSC32QRub7oAxk6S3AA9Pbd6O+nAz2WRVMOl+RZ
	 g0VvRU3Ux0YzjtedsDk8ggvB3hXxwA5O9qZjC1s+Cyf144E0zVRMW7k6xvXEkbm/8V+qc
	 3iLtymYuY/mouQkzfZxDd24CbCmfk3UbYXBED75RXSpZk97v+8IeonRDzvzK463MYEesA
	 BFMWvw3MW+WmvmvZ1ac7OBgAhh1sOvVMtfg2PiKz30xDtuiu6o0tR7NIhnyJKlo0nqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ktw8hXq9pWc4kkojAs56ChTzxFxE+fqJpK6GWhpYwrw=;
	b=ZisOdpeTirsIJmVn67KANGUZtE73DiXX9/fmxPBTN+PEMAniFnG3V/7X07t/Q3JfrM4M
	 ogYpowTnGipGQQowL28eiQ/Yvr9f1+LNbIEE731JkfEscluWzflyfZcPJAyZmTOFWDrTJ
	 x9ee2YkQOk2ikVvWs+mVjDtdfR6xAbzerf0p5uD/tLsS9UjXCHJldaK3FALL59I+hV2ZL
	 cVIl8Zfe1B5q7c+PrPL7+HHfyp7wZVgvHdiJbHORaQBp1hD1hRnWIA4pLbr1wbBMK+qCx
	 ZcV8MbMnxuUXmJEkIOOzPqqzAOSzV+ZRDZuRwmN7jCp2lbkNcoxDav9Fj4Wx2uKQA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDwE3LAw;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1010606A683
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1010606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDwE3LAw
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92651848f35so48070286d6.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660230; x=1799265030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ktw8hXq9pWc4kkojAs56ChTzxFxE+fqJpK6GWhpYwrw=;
        b=xDwE3LAwQuxPPd3YnbeMkK0QviFKq/hk1Qo08mHibW3x8Gjx35NOrOJ0c/uEDSMNvz
         xn4Mzo01qG7PsCDhgUoInJErUUMZ6XvVAvafs7VdXfz7bn9myP1hDjS5AFEV44+iQsEw
         Wdtjao3xshpJcquyP6eWXMdaXuDQgb9kUa4EmFYDD2NjRIwqlQyzpmt6k6s4l5vVBHwp
         inhNSL4WiYAsGxw7aDt8NN53OC+Kg0xUfWAjf2ztqcHmEFcrgCdM0Iv5lNdDHfDEhCpG
         kviLxMUrbRZNRRTOD5INQ//lbYNVU//BiJUO7FAZmHQpb5jbhmPK0sdksvYyZ3cpynEp
         RB1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660230; x=1799265030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ktw8hXq9pWc4kkojAs56ChTzxFxE+fqJpK6GWhpYwrw=;
        b=CpoFugjTvAPJYzieV9qdyrcy9dElngYYgEuuUY/Zj6LXiurOTTtYK7WII01voPXdca
         crx1AuLr3OroC9+1EGdZuyrNXKlE6pu8d26XJ6Vncarx0lgt7xgUx+fexJzH0b35ztH/
         L7dLI8m9mCrtT+0tiujL1YIoDlnirTzo7pgo6GqMqO6jqFBJbM31ITlRkHHLfZPp/UXL
         Dp/A6w+5XS/Nb3e4wGi8xQ00iCImZ52jlCiFHCNq5NGpsFaPl5HHsUOfZ5FQdvIPvCHM
         hbQt5jFz8mt2mMva1RGtDzRRcSF+Zq4keUJMXRsN1Ob3DyRO/T2WlC+lKR9LsnwRFpaW
         DRGA==
X-Gm-Message-State: AB4q+uEmiXvWyzrWdMpbMhoQdpPsB5Df0KmfIHcdVJvvh40DSZfPswy3
	Md4eD2BNI+NO2hGPIHgUQgKakYadbyqV8OSFUmkvN6DIs1BC/xdbnwPKfFUPoCTZ
X-Gm-Gg: AZFdTZdfJaMC69Mv7b1DiDJVrc8bsC3WEM36DqLVXA0vUMfNFk83jvk33gkvAu47Bwi
	sNy0OCuF1WV71xKn8wjh2qS8R2tH6POymbqGSPw8nfFH2bW5kZ1DhPTOVoV3W5K0Wy7kQzmRKMa
	uWBdVnDyDRYFI7nFxF34FTFKJyB0iWjTTpIS8YnSc4n3nRF2Hzd6cka7/sfQDn9357m/74DKfw+
	uEzfE821j+bHsMvJ7LdCQGERzDvt39z/vZ7EB9g762hVKCk/G30yan6EVDe7+wieCYSgowBoAB7
	yvu9tJFawvOlwx6BqZ6JEoPQV3qFAZVyrydCwS4j0UU2J6elRVqV279cPq5aXowYjxwwE/c3kA4
	wCIMOn2YO/eFXsf2QQzb8Jzm3CnvOKa5hHY46Ozm+y9jrDdK7vCg8nI9x+MaFxbbVR8dl9pRI8O
	ZqutRTxFgMagITq/MEC7a3VCu7G4bcBEXaiEO+ax2I6y68soYNGRG9HvZu1TZ/X7Cjq/R19A7kt
	jhoj4/mLf/n8FPZ3A5IOVOMWShrVtPGbuvkw1xHBl0NO+FrQfr07TNulukQ8QToa4vjOpbwTnGy
	tLl1XjDh8EIUSya2p34YXPdBz0r6L1ysIIiMNts9OLUowJEfm1Nwh0X4tben+vR5akXnj4atga4
	vvTVHReNY8yWacAcf8kuRC/Pavu1rOCVme0g9JtIGf80y9I4xtLOWjEIiw5HU2m23AhM1wJEHxB
	c2MYO0QAvYff89e+LwsuRchnYTsMzagJmPA2FlGUR5HFwskHrmGhEMn9+fH/I+HD4owFlv
X-Received: by 2002:a05:6214:ccd:b0:924:86d2:3a7a with SMTP id 6a1803df08f44-9249fe663abmr473611016d6.38.1798660229641;
        Wed, 30 Dec 2026 11:50:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 14/37] sandbox/seunshare: do not take mounts that cannot be read for none
Date: Wed, 30 Dec 2026 14:47:44 -0500
Message-ID: <20261230194807.4107545-15-stephen.smalley.work@gmail.com>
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

seunshare gives the sandbox a /proc of its own and takes it away again
if it shows something that a mount of the caller on a name in /proc
had covered.  uncovers() reads /proc/self/mountinfo for that, and
returned 0, nothing uncovered, when getline() returned -1 and the
stream had no error.  That is not always the end of the file: getline()
of glibc 2.35 can fail to allocate the line without setting the error
indicator.  The sandbox then keeps a /proc that shows what the
caller had covered or made read-only.

Take the mounts for read only when the stream is at its end.

The test preloads a getline() that fails in this way where the mounts
are read for the second time, with a file of the caller mounted on
/proc/version.

Fixes: 298dc31c1970 ("sandbox/seunshare: give the sandbox a /proc of its PID namespace")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                     |  4 +-
 sandbox/seunshare.c                  |  5 ++-
 sandbox/tests/fail_getline.c         | 57 ++++++++++++++++++++++++++++
 sandbox/tests/test_seunshare_proc.py | 15 ++++++++
 4 files changed, 78 insertions(+), 3 deletions(-)
 create mode 100644 sandbox/tests/fail_getline.c

diff --git a/sandbox/Makefile b/sandbox/Makefile
index e4b17cf9457e..c9cca31182c7 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -43,10 +43,10 @@ install: all
 	install -m 644 sandbox.conf $(DESTDIR)$(SYSCONFDIR)/sandbox
 	(cd po && $(MAKE) $@)
 
-tests/fail_caps.so tests/fail_readdir.so: tests/%.so: tests/%.c
+tests/fail_caps.so tests/fail_readdir.so tests/fail_getline.so: tests/%.so: tests/%.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -shared -fPIC -o $@ $< -ldl
 
-test: seunshare tests/fail_caps.so tests/fail_readdir.so
+test: seunshare tests/fail_caps.so tests/fail_readdir.so tests/fail_getline.so
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
 	@$(PYTHON) tests/test_seunshare_sockets.py -v
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 1a63682eb75d..dd2ddbe1f2cc 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -1442,7 +1442,10 @@ static int uncovers(int id)
 			 !is_empty_dir(m.point))
 			rc = 1;
 	}
-	if (ferror(f))
+	/* Nothing is uncovered only if every mount was looked at: getline()
+	 * can fail without an error of the stream, as when it has no memory
+	 * for the line. */
+	if (ferror(f) || (rc == 0 && !feof(f)))
 		rc = -1;
 	free(line);
 	fclose(f);
diff --git a/sandbox/tests/fail_getline.c b/sandbox/tests/fail_getline.c
new file mode 100644
index 000000000000..241d758ac933
--- /dev/null
+++ b/sandbox/tests/fail_getline.c
@@ -0,0 +1,57 @@
+/*
+ * Preloaded into seunshare by test_seunshare_proc.py: getline() has no
+ * memory for the first line of /proc/self/mountinfo when that is opened for
+ * the time that FAIL_GETLINE names. As with glibc 2.35, the stream has
+ * neither its error nor its end-of-file indicator set then.
+ */
+#define _GNU_SOURCE
+#include <dlfcn.h>
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/types.h>
+
+static FILE *failing;
+static int opened;
+
+FILE *fopen(const char *path, const char *mode)
+{
+	FILE *(*real)(const char *, const char *) =
+		(FILE * (*)(const char *, const char *))
+			dlsym(RTLD_NEXT, "fopen");
+	const char *when = getenv("FAIL_GETLINE");
+	FILE *f = real(path, mode);
+
+	if (f && when && !strcmp(path, "/proc/self/mountinfo") &&
+	    ++opened == atoi(when))
+		failing = f;
+	else if (f == failing)
+		failing = NULL;
+	return f;
+}
+
+static ssize_t read_line(char **line, size_t *size, int delim, FILE *f)
+{
+	ssize_t (*real)(char **, size_t *, int, FILE *) =
+		(ssize_t (*)(char **, size_t *, int, FILE *))dlsym(RTLD_NEXT,
+								   "getdelim");
+
+	if (f == failing) {
+		errno = ENOMEM;
+		return -1;
+	}
+	return real(line, size, delim, f);
+}
+
+ssize_t getline(char **line, size_t *size, FILE *f)
+{
+	return read_line(line, size, '\n', f);
+}
+
+/* What getline() is with the headers of glibc, when it is optimized. */
+ssize_t __getdelim(char **line, size_t *size, int delim, FILE *f);
+ssize_t __getdelim(char **line, size_t *size, int delim, FILE *f)
+{
+	return read_line(line, size, delim, f);
+}
diff --git a/sandbox/tests/test_seunshare_proc.py b/sandbox/tests/test_seunshare_proc.py
index 412b8ca7f45b..b8fddc45e8ce 100644
--- a/sandbox/tests/test_seunshare_proc.py
+++ b/sandbox/tests/test_seunshare_proc.py
@@ -216,6 +216,21 @@ class SeunshareProcTests(unittest.TestCase):
         self.assertKept(report)
         self.assertTrue(report["sys read-only"])
 
+    def test_mounts_unreadable(self):
+        "Verify that mounts which cannot be read are not taken for none"
+        shim = "tests/fail_getline.so"
+        if not os.path.exists(shim):
+            self.skipTest("%s is not built" % shim)
+        # seunshare reads the mounts once to see how /proc is mounted, and
+        # again for what its own /proc uncovers: there getline() fails, and
+        # the stream has neither an error nor its end
+        report = seunshare("mount --bind /proc/sys/kernel/ostype "
+                           "/proc/version",
+                           env=dict(os.environ, LD_PRELOAD=shim,
+                                    FAIL_GETLINE="2"))
+        self.assertKept(report)
+        self.assertEqual(report["version"], report["sys"])
+
     def test_mount_refused(self):
         "Verify that the command runs where the kernel refuses a new /proc"
         # in one more user namespace, this mount cannot be taken away
-- 
2.56.1

