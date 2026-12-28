Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492068;
	b=WjPatuYj9HAQ3KGeu6TP8v0YJKhl8M/j+5QP/xCQdgCxJ2RuB9VC1rU8uDkvG/7OFK04
	 LgpBD/KfGTJPrhxIEwBhRc1jJftfPc4RqR9q0NVGNUux6UVoU1Yyv1Q+r8dXjRK7WT8uF
	 wwmoMw1al/WCrWD76Uucb0P2u5ctpcLwT6Ta2l206hJFcCnyFpcFo3tP9KxMC4jgkk7dC
	 X4fnWZ6VbiGv2mLreesaJxsPDcOVD88ak7h4nZDUfHm0ckDAW+NE6aaoGonfnlZeUxIDj
	 TXoE3ssFW65w1OlLOl4hm2d3VlyDP2GB6hX8w9BFbEj2lIv8G2HAjnKjAVmX28gtHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8F01mWzddW/38w2UMTt4KZphVIWz2UFEy2FouqR8JE=;
	b=H6XjV6ggHYb3i+FacO9YPMctx31Yp4UhptxKbRz82ecRoMT3oXjEHsgc/1v8i92BYMei
	 UBiSOVLprsDEOlz1sIHPxlwKu2USYpqKicfFuTy3xl+Tk5YLVQrEkOlMrFAX+J3TIZXwp
	 pdvGr8Bd6Jyiz/wig8jfUt2tUnG0NyBcVCqVo5iciK5k+2CRubx8M4AUueU9GUwjOBKfC
	 nairPvbXMwl9m0Du/+OsN0Z8pgLZE3HYth3m5CaRpLnBb+lM3wFBQ885wZp3RKDLpwdz9
	 V5fDUAojSPJl3XNOQOAxJq4dNuRBkf+41RVuvcAP6pNj31FsgImzpTASvl4XnyfcFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pa14bF3+;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325C1606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325C1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pa14bF3+
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfeb0so631826885a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492066; x=1799096866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8F01mWzddW/38w2UMTt4KZphVIWz2UFEy2FouqR8JE=;
        b=pa14bF3+ot92nYEKPjRNBWUGQXuBI9OA4ikCntdeGSQUArhwUwm0QYeiiOZG1IjvCi
         D2BvBLHUWLUzvOJadislJABdeXsZxSoTJTG/B4bgnHiV2oB5rje/WcNHoJhjkddxfiYJ
         okrtUwG0RrwIxCKzS3l7mjDEAzflKZlAZeehw9BBkq1xfv9ULdX9epGzkMjMlZ9DTB+8
         EjlsDdUiLfQX1dTy8WTngN5y5LQoRPIopG79Ka+Lpy5YTP0rqcLQ8b2mg5obFvZW0uuP
         /6XZgUWAvl6OaokwkeIyXC9z/Q/AT9t96GU42kug8PWqHiHx4XqLWAFONaAohL3/Dr8V
         HLVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492066; x=1799096866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8F01mWzddW/38w2UMTt4KZphVIWz2UFEy2FouqR8JE=;
        b=szJio/8nJK2Kg9lxFlc8CwjOzSJiCfSjKWU3zPwxw08xeNV6cn6yiHTLk37cCQzoDZ
         4k9A4lbcv9q/pQvOKctyyd/HI/+ilDDXxl40cH3Jn35SlWXYNIxCFWj2XcJfF37iMq1W
         jVhs189awkjVol2ec6gJZiWlZ2KxdoK2FJKrP0SHWSPUhIoIqfKZunKp+T32QFuXl/Qv
         qI1rja1ageUFJRPpesIUvcyZPcuOHLI4kRwl2H5+DR8spI2dz8UOn89xC6s4DdKNJqfe
         vj9+PONdznELx0/14sdiB48F8wZMjzocqsucmj10az7l4dAfTuomu/9FTI1lXgfkhhYA
         xVVw==
X-Gm-Message-State: AB4q+uFy5mX7PVHt9IGbzTN+IXLpaD/0VKoMWPXf0azlJoe1Vjajsl2V
	sxi41qBg3MfF8j2z1bP5rbs7pCYIdogyV0bcGck2sgBMFqlwj0gxPNW8sg8CTsPC
X-Gm-Gg: AZFdTZeWYvNGuw+IHOv5+G69PMpTGPw4sGLoPLSdXOQLOpxftSX8ygbjB2SaD3VD+pB
	ILWIoivZ0Nauc6NBMUd/MzKlZRcygcz9RNNKs7bWBPFhy5NDjXF4VMAKXo4idT+ycOvAdGvKzKS
	kBvx8crb60GAuym+dTTbaFRDtgTmKIPLj2s9zRDm22sH9Va1U7/bF3WD3hDmaG2yLUAjSk52Jry
	JzjmCPgN+zWa/DFxKJMCPwD5Z9qV0Mz/KS9Qcbpl6F7lUFe5nmYR3hATJ6De8idiVDmyF3VNCDs
	fp40ow4asGndSrtVpmHhdAvjSlNaCm94Xqr5WQGpQ9AB8Q2LW2jRkFXph1A8fO8zJNeKYb156Y5
	t4dFlT/8t4sf++UW73JiIFbHiG77DejWo2FfyfWk0IiitvIXp7JnzGrkDqSz/fvoBkAZ3DSSZ7u
	1PUbAIpaaXsyTg+pXwticJ2TbmIjBCPVR/DOFvO0cCkRItDBi1w4oOlAhMr18DA+NA72b+RFksz
	ZViGpsMWOczXu5MCUyTwqFOFqJAveWNsUJ1dXk6Xae304zAJ+wDPShkkmGLWHOqFflN4RrpUsUx
	cWJ/U3kRqICVLYfF4pKy2dTDPVVocGjyP8O+ZRnZJXRd4t+SGykazRgOEdUg+mUjQHERH9uH1WC
	E2BcDPjRM2ZQHavcrFhSNS8tfkK9qBfyy3Z3pe9P/VtLahzcmyw74o8l/ii8WYvv6wX6jRIdhsZ
	S8dBqBNRPPz2elQOhteYtb1UJgO9f3wrtrCZFJeWZbhz7uci6oIw4Qs1f0sdT1qb0mo2dMQDRHW
	D/BdAqibzRa8C5cag==
X-Received: by 2002:a05:620a:a78d:b0:951:ff81:1d96 with SMTP id af79cd13be357-9562d089ecemr2580780685a.72.1798492066041;
        Mon, 28 Dec 2026 13:07:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 061/423] seunshare: let /var/tmp be a symbolic link that root has made
Date: Mon, 28 Dec 2026 16:00:12 -0500
Message-ID: <20261228210648.3758819-61-stephen.smalley.work@gmail.com>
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

On a system where /var/tmp is a symbolic link, for example to /tmp,
to ../tmp or to volatile/tmp, "seunshare -t" stops before it runs the
command:

    $ seunshare -t ~/sandbox-tmp -- /bin/true
    Failed to open /var/tmp: Not a directory

The sandbox command passes -t for the sandboxes that have a temporary
directory of their own.  Up to 3.10 the mount on /var/tmp was made by
its name and followed the link.

-t mounts the directory on /tmp and on /var/tmp.  The second mount
point is opened with O_NOFOLLOW, after the mount on /tmp.

Walk the path of /var/tmp one name at a time, before any mount of the
caller is made, and follow a link only as long as root alone decides
where the path goes: once a name is looked up in a directory that
another user can write to, with or without the sticky bit, no link and
no ".." is followed, and seunshare stops with a message that names it.
/var/tmp is then mounted from the mount that was made on /tmp, which
gives it the same nodev, nosuid and noexec without a second lookup of
the name.

A /var/tmp that is a directory is handled as before.

Reference: ANT-2026-8L7ZC2BS
Fixes: 3a8d304c6d75 ("sandbox/seunshare: rewrite to pin directories before use")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                        |   1 +
 sandbox/seunshare.c                     | 100 ++++++++++++-
 sandbox/tests/test_seunshare_var_tmp.sh | 186 ++++++++++++++++++++++++
 3 files changed, 280 insertions(+), 7 deletions(-)
 create mode 100644 sandbox/tests/test_seunshare_var_tmp.sh

diff --git a/sandbox/Makefile b/sandbox/Makefile
index d84c3b51b0b4..2ca9c0456a57 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -53,6 +53,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) tests/test_empty_name.py -v
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
 	@$(PYTHON) test_sandboxX.py -v
+	sh ./tests/test_seunshare_var_tmp.sh
 	@$(PYTHON) tests/test_save_prompt.py -v
 	@$(PYTHON) tests/test_seunshare_signals.py -v
 	@$(PYTHON) tests/test_interrupt.py -v
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index de073a17a756..9a2281193057 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -312,6 +312,82 @@ static int pin_dir(const char *dir, struct stat *st_out)
 	return fd;
 }
 
+/**
+ * Return an O_PATH fd for the /var/tmp mount point, which root may have made
+ * a symbolic link. The path is walked one name at a time, so that root alone
+ * decides where it ends: once a name is looked up in a directory that someone
+ * other than root can write to, with or without the sticky bit, no further
+ * link and no ".." is followed. Root owning a link found there means nothing,
+ * since moving a link only takes write access to the directories around it.
+ */
+#define VAR_TMP_MAXLINKS 40
+static int pin_var_tmp(void)
+{
+	char first[] = "tmp", target[PATH_MAX];
+	char *path = NULL, *rest = first, *next_path;
+	const char *name;
+	struct stat sb;
+	bool trusted = true, up;
+	int fd, next_fd, links = 0;
+	ssize_t len;
+
+	fd = open("/var", O_PATH | O_DIRECTORY | O_CLOEXEC);
+	if (fd < 0)
+		goto err;
+
+	while ((name = strsep(&rest, "/")) != NULL) {
+		if (!name[0])
+			continue;
+		if (fstat(fd, &sb) < 0)
+			goto err;
+
+		up = !strcmp(name, "..");
+		if (!up &&
+		    (sb.st_uid != 0 || (sb.st_mode & (S_IWGRP | S_IWOTH))))
+			trusted = false;
+
+		len = readlinkat(fd, name, target, sizeof(target) - 1);
+		if (!trusted && (up || len >= 0)) {
+			fprintf(stderr,
+				_("Error: /var/tmp goes through %s inside a directory that is writable by users other than root\n"),
+				name);
+			goto out;
+		}
+		if (len >= 0) {
+			if (++links > VAR_TMP_MAXLINKS) {
+				errno = ELOOP;
+				goto err;
+			}
+			target[len] = '\0';
+			if (asprintf(&next_path, "%s/%s", target,
+				     rest ? rest : "") == -1)
+				goto err;
+			free(path);
+			rest = path = next_path;
+			if (target[0] != '/')
+				continue;
+			name = "/";
+		}
+
+		next_fd = openat(fd, name,
+				 O_PATH | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+		if (next_fd < 0)
+			goto err;
+		close(fd);
+		fd = next_fd;
+	}
+
+	free(path);
+	return fd;
+err:
+	perror(_("Failed to open /var/tmp"));
+out:
+	if (fd >= 0)
+		close(fd);
+	free(path);
+	return -1;
+}
+
 /**
  * This function checks to see if the shell is known in /etc/shells.
  * If so, it returns true. On error or illegal shell, it returns false.
@@ -1208,6 +1284,13 @@ static int sandbox_init(void *arg)
 			goto childerr;
 	}
 
+	/* Pin /var/tmp ahead of every mount, it may point into /tmp */
+	if (tmpdir_s) {
+		fd_var_tmp = pin_var_tmp();
+		if (fd_var_tmp < 0)
+			goto childerr;
+	}
+
 	if ((XDG_SESSION_TYPE = getenv("XDG_SESSION_TYPE")) != NULL) {
 		if ((XDG_SESSION_TYPE = strdup(XDG_SESSION_TYPE)) == NULL) {
 			perror(_("Out of memory"));
@@ -1254,15 +1337,18 @@ static int sandbox_init(void *arg)
 				    MS_NODEV | MS_NOSUID | MS_NOEXEC) < 0)
 			goto childerr;
 
-		fd_var_tmp = open("/var/tmp", O_RDONLY | O_DIRECTORY |
-						      O_NOFOLLOW | O_CLOEXEC);
-		if (fd_var_tmp < 0) {
-			perror(_("Failed to open /var/tmp"));
+		/*
+		 * Reopen /tmp to get the mount just made and bind that one:
+		 * nodev, nosuid and noexec are inherited from it, whereas a
+		 * remount would have to resolve the name /var/tmp once more.
+		 */
+		close(fd_tmp);
+		fd_tmp = pin_dir("/tmp", NULL);
+		if (fd_tmp < 0)
 			goto childerr;
-		}
 
-		if (seunshare_mount("/tmp", fd_tmpdir_r, "/var/tmp", fd_var_tmp,
-				    0, MS_NODEV | MS_NOSUID | MS_NOEXEC) < 0)
+		if (seunshare_mount("/tmp", fd_tmp, "/var/tmp", fd_var_tmp, 0,
+				    0) < 0)
 			goto childerr;
 	}
 
diff --git a/sandbox/tests/test_seunshare_var_tmp.sh b/sandbox/tests/test_seunshare_var_tmp.sh
new file mode 100644
index 000000000000..0d55440fff06
--- /dev/null
+++ b/sandbox/tests/test_seunshare_var_tmp.sh
@@ -0,0 +1,186 @@
+#!/bin/sh
+# Regression test for seunshare -t on systems where /var/tmp is a symbolic
+# link: which links are followed, which are refused, and where the sandbox
+# /var/tmp ends up. Everything happens in a scratch root directory inside a
+# private mount (and, unless run by root, user) namespace, so neither
+# privilege nor an SELinux kernel is required.
+set -eu
+
+SEUNSHARE=${SEUNSHARE:-./seunshare}
+PATH=$PATH:/usr/sbin:/sbin
+
+skip() {
+    echo "SKIP: $0: $1"
+    exit 0
+}
+
+# bind_all FROM TO NAME...: give TO an entry NAME for each FROM/NAME, binding
+# directories and copying symbolic links as they are
+bind_all() {
+    from=$1 to=$2
+    shift 2
+    for name; do
+        if [ -L "$from/$name" ]; then
+            cp -P "$from/$name" "$to"
+        elif [ -d "$from/$name" ]; then
+            mkdir "$to/$name"
+            mount --rbind "$from/$name" "$to/$name"
+        fi
+    done
+}
+
+case ${1:-} in
+'')
+    userns=--map-root-user
+    [ "$(id -u)" != 0 ] || userns=
+    unshare $userns --mount true 2> /dev/null || skip 'cannot unshare'
+    root=$(mktemp -d)
+    trap 'rmdir "$root"' EXIT
+    unshare $userns --mount sh "$0" --setup "$root"
+    exit
+    ;;
+--setup)
+    root=$2
+    trap "skip 'cannot set up the root directory'" EXIT
+    mount -t tmpfs -o mode=755 tmpfs "$root"
+    mkdir "$root/usr" "$root/root"
+    bind_all '' "$root" bin dev etc lib lib32 lib64 proc sbin
+    bind_all /usr "$root/usr" bin lib lib32 lib64 libexec sbin
+
+    # seunshare calls /usr/bin/rsync, which may not be installed. Put a
+    # stand-in there that copies the -t directory in and does nothing else.
+    mkdir "$root/usr/.bin"
+    mount --rbind /usr/bin "$root/usr/.bin"
+    mount -t tmpfs -o mode=755 tmpfs "$root/usr/bin"
+    (cd "$root/usr/bin" && ln -s ../.bin/* .)
+    rm -f "$root/usr/bin/rsync"
+    cat > "$root/usr/bin/rsync" <<'RSYNC'
+#!/bin/sh
+[ "$1" = -trlHDq ] || exit 0
+shift
+exec cp -PR "$@"
+RSYNC
+    chmod 755 "$root/usr/bin/rsync"
+
+    cp "$0" "$root/root/test.sh"
+    cp "$SEUNSHARE" "$root/root/seunshare"
+    cp "$(ldd "$SEUNSHARE" | awk '/libselinux/ { print $3 }')" "$root/root"
+    exec chroot "$root" /bin/sh /root/test.sh --run
+    ;;
+esac
+
+export LD_LIBRARY_PATH=/root
+# the leak check needs to fork, which fails after the sandbox's PID namespace
+# has lost its init
+export ASAN_OPTIONS="${ASAN_OPTIONS:+$ASAN_OPTIONS:}detect_leaks=0"
+umask 022
+failed=0
+
+mkdir -m 1777 /tmp /tmp/dir
+mkdir -m 777 /open
+mkdir /var /var/tmp /srv /srv/dir /open/dir /open/sub /victim /root/t
+touch /tmp/host /tmp/dir/host /srv/dir/host /open/dir/host /victim/host
+touch /root/t/sandbox
+ln -s /victim /root/t/dir
+
+out=$(/root/seunshare -t /root/t -- /bin/true 2>&1) || case $out in
+    */var/tmp*) ;;
+    *) skip "seunshare does not work here: $out" ;;
+esac
+
+# check ok|refused TARGET COMMAND: make /var/tmp a symbolic link to TARGET, or
+# a directory if TARGET is empty, and run COMMAND in the sandbox
+check() {
+    rm -rf /var/tmp
+    if [ -n "$2" ]; then
+        ln -s "$2" /var/tmp
+    else
+        mkdir /var/tmp
+        touch /var/tmp/host
+    fi
+
+    result=ok
+    out=$(/root/seunshare -t /root/t -- /bin/sh -c "echo ran; $3" 2>&1) ||
+        result=refused
+    case $result:$out in
+        refused:*ran*) result='command failed' ;;
+    esac
+    if [ "$result" = "$1" ]; then
+        echo "PASS: /var/tmp -> ${2:-directory}: $result"
+    else
+        echo "FAIL: /var/tmp -> ${2:-directory}: expected $1, got $result: $out"
+        failed=1
+    fi
+}
+
+# covered DIR: a command that succeeds if /tmp, /var/tmp and DIR all hold the
+# content of the -t directory instead of the host's, and the topmost mount on
+# /tmp and on DIR is nosuid,nodev,noexec
+covered() {
+    echo "for d in /tmp /var/tmp $1; do
+        test -e \$d/sandbox && test ! -e \$d/host || exit 1
+    done
+    for d in /tmp $1; do
+        grep \" \$d \" /proc/self/mountinfo | tail -n 1 |
+            grep -q nosuid,nodev,noexec || exit 1
+    done"
+}
+
+check ok '' "$(covered /var/tmp)"
+check ok ../tmp "$(covered /tmp)"
+check ok /srv/dir/ "$(covered /srv/dir)"
+check ok /open/dir "$(covered /open/dir)"
+
+# whatever the mode of the directory the link leads to
+for mode in 1777 1770 775 755 700; do
+    chmod $mode /tmp /srv/dir
+    check ok /tmp "$(covered /tmp)"
+    check ok /srv/dir "$(covered /srv/dir)"
+done
+chmod 1777 /tmp
+
+# further links in directories that only root can write to, as the last
+# name and on the way
+ln -s dir /srv/link
+ln -s ../srv /srv/self
+check ok /srv/link "$(covered /srv/dir)"
+check ok /srv/self/link "$(covered /srv/dir)"
+check ok /open/../srv/link "$(covered /srv/dir)"
+
+# the -t directory has a link called "dir": the mount must not follow it
+check ok /tmp/dir 'test -e /tmp/sandbox && test -e /victim/host'
+
+# nor a link or ".." below a directory that others can write to
+ln -s /victim /open/link
+ln -s /victim /open/sub/link
+for mode in 777 1777 775 1775 757; do
+    chmod $mode /open
+    check refused /open/link true
+    check refused /open/link/. true
+    check refused /open/sub/link true
+    check refused /open/sub/../dir true
+done
+chmod 755 /open
+check ok /open/link "$(covered /victim)"
+# a user namespace of one user has no other owner to give the directory to
+if chown 1 /open 2> /dev/null; then
+    check refused /open/link true
+fi
+
+check refused /srv/missing true
+check refused /srv/dir/host true
+check refused tmp true
+
+# in a group-writable /var a directory is still fine, a link no longer is
+chmod 775 /var
+check ok '' "$(covered /var/tmp)"
+check refused /srv/dir true
+chmod 755 /var
+
+# /var can be a symbolic link as well
+mv /var /srv/var
+ln -s srv/var /var
+check ok '' "$(covered /srv/var/tmp)"
+check ok ../dir "$(covered /srv/dir)"
+
+exit $failed
-- 
2.56.1

