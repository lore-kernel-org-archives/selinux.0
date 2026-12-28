Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492041;
	b=hXXiLsfFCDQqkQtGQ2BoJrzJxg2XceIvqncJffXMAzPlrWqXsc3MXOr0kX1p3mVopfPh
	 mZgIv8IBV3WF7BlZ00Z5ygJmUs8ygHe3b45gXn6IOFU55UqI5BICvVNvaN8lL1/w8kIUv
	 2i9EcNPZ5W2n5mMabCyRZJ+XpIBZ+EDEGMzL76XfrpKCQuFBnU1IixNe99n13uIhIp5wx
	 whrnb7X5wVLZqKgw1GfG2IdvKtQTM+DbqGc+YKHd1SkFXurlaTZ/LOWbQA/6iD6G04O5b
	 RxQEaBKqbSjI/rtg86ICO4NvgH26znN62lE5TYSRSl6iB0+SS3THrFCnPTu1pNn6u8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RAhkXNuJvjUoFYYBsWHb1AtEGDM1P6kiO5JRIPpQ8fE=;
	b=JRpCwgqivJ1KFJMtGoe66IFz6s7QHjPxW0F7qLmHAUZQunsXK5zIwOakerepPKh++iC1
	 yx/aiCAw1pexWAuazeLQIdwcZ3LRG8RimWpokWj3ICXWSrUhD0ZRl+o+2IEdAUpnjdbdo
	 qFWt4lxIIhUv7WRtJ1q3yW4EvZYke4jAqubBwvrZfrMmh/WtxROSgp8nvkIXYtqKPnVOE
	 hQiHHCEFZl1Z/ZwkFoPu3jtRTgVR1mJ+qM6CK2qVTn8mUiPr0oN3bynlMCE630nf2IAF0
	 ZzRs2lpuapMKjnSdqnrze0/4jy1oumdBrrl4aR3dAeIpTvW34rh6duZB9Zb/Yq/P/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rxq3NfF6;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C27606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rxq3NfF6
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95284f2cf2aso575082885a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492039; x=1799096839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RAhkXNuJvjUoFYYBsWHb1AtEGDM1P6kiO5JRIPpQ8fE=;
        b=Rxq3NfF6ZHgkKMQaNUl9fy2Y8LrnMfMcLyip9lWr7caqcxt+AfrvxqFrZNKhWBAgxo
         VmwN9rB7dW1n3Ka9CMlLruRZooE+kInvNkvFbc04ZRbLVwu7I+XEnDwcQLcU+QKWwB4n
         7+Vspxj8zFHKE5Rlk2ANHjckk8MmnEism+XoU6DRn2u9xMeE7Z8Lg3MHBq++EwKRJdiy
         dr/ni/bGf+llBnfNSgsdOQhS+qetDOGm5WAVubULpenZfBfHyzslyPZLsD21A0FV/zd2
         KTj5GGPkxcuafmDepdZ47f3qDzYoJgrMIEjWY3jRhlC5A8sW9KE+S8SSFSJ+35zaJmfa
         fy+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492039; x=1799096839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RAhkXNuJvjUoFYYBsWHb1AtEGDM1P6kiO5JRIPpQ8fE=;
        b=LZAcm4uCrqvNsILEsWmZN2FQXeLXshiR5iC3MRdurE9j+jxbcN+yW+KwORFvRJuJxa
         5xofKNUpSlruHXJa1DWPLS+nxUbrC+I+yUYBySwS4sVZfKtH5jrkZangJbmJURhr9J8s
         gzC8AVUAMlVIEITSC0NA5njxcbF5Ozbdyy71X/yok3KkvQnd4Ldpe/ifWaui2PQl/vc8
         nBIodBi7/DE+WECP9Cua+btr4meO2i/DShHcPH4YXnpf9jKOCpOFZl7dtcLiKZFExLly
         Kh3tl8U1WMbJEXOal5I0lX7S1Ut+GS9S0GYdyQMRtuwHTfQMRNp5U2bxAsnOFn1h/tOF
         nxcQ==
X-Gm-Message-State: AB4q+uH3UPVzcLZ7fUbLfrdFtnhV1JuBLUIysf0UtbBouHx7OYqsu7/D
	R3RkA3Ta3rgadUi/9KjaBCZ3zOwS5DsuxXJy+XEeCPSf8oaDrnCGJ3kNQQHigF2K
X-Gm-Gg: AZFdTZcQv+TMQgC6JRkpnp8IjfF1tpJP3rdd3+1xXSqazUw+qss30qCsrb5mX+29KXz
	VFHySq96oEtmIPdi+afveX3TFfm5yImUcpd+jPwZKMIY1PQK3nZZtI7TrNeqWqoParSmL55echQ
	qBzCbIADxKRBg8YDnfMES/PpHh3wyZ1Bh3vsRGDOX7mXMBCHLn/+RFf0PMuQgH+/lgxlpZjWexi
	7PF5lLKh/PBTKlZ0EaJOhLasUZJUlzVWJcNiNPgJqDz/24sVUeocN19+ey/UZb3P9SlLhU5DytD
	U89ZBDXrP/NYXEiFxPdmRSxYQFyaurpME4OxWgdOu7vBDNHX4QTGLcFKgvXijAIHc/+zlux0/e4
	0ngrFFSJkc/WRtpPA8adPXcuSyw3i50iLHi/VAhZKwoOQQKCYwr8uJj2K/Ka8sqKqgByAKjGOdN
	U92/wRmKIA4THp2mSsfX5h4I3aisN7ikgRDqFvMzyeKxySzLiS87zp99oc+dw876XrkECw/OkGb
	v3BJqgEbvUNtG2F5yOoJBfHRGcLUbwZz8W7saUpD/jGblcVHKo2uTiDSp29KrAktgoF7rMpMRmg
	TY9eirBZ6Z4Que/z0BaxdUO8f6LpPRxTGZmU02AQZm/Z9gqrLkVSlk/c8wZChL0tXajzQXoAPE8
	Oz4FzE2M0BfgiFL233D1RmK0KM76BZm8++MKnKbF9bO0fVPqghBaYO22rvCeLoFabgwqiyNyQmf
	zK8Zi2AzZv+McYpxyvY0JX7yI9rHDFyayBrUraXWfinUGoPnRiXK+0tccxyNWALBs6UUUa
X-Received: by 2002:a05:620a:2981:b0:93e:c12c:9b6d with SMTP id af79cd13be357-9562cf9191cmr3867357385a.72.1798492039391;
        Mon, 28 Dec 2026 13:07:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 016/423] sandbox/seunshare: move the setup of the sandbox into a function
Date: Mon, 28 Dec 2026 15:59:27 -0500
Message-ID: <20261228210648.3758819-16-stephen.smalley.work@gmail.com>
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

Move the part of main() that runs as the init of the PID namespace into
sandbox_init(), and hand it what it takes over from main() in a
structure. This prepares for starting that process with clone().

No functional change.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.c | 602 ++++++++++++++++++++++++--------------------
 1 file changed, 325 insertions(+), 277 deletions(-)

diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index db06411a998a..b6b5d2d00ef8 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -893,6 +893,315 @@ good:
 	return tmpdir;
 }
 
+/* What the sandbox takes over from main(). */
+struct sandbox_args {
+	uid_t uid;
+	const struct passwd *pwd;
+	const char *homedir_s;
+	const char *tmpdir_s;
+	const char *tmpdir_r;
+	const char *runuserdir_s;
+	const struct stat *st_homedir;
+	const struct stat *st_tmpdir_r;
+	const struct stat *st_runuserdir_s;
+	const char *wayland_display;
+	const char *pipewire_socket;
+	const char *execcon;
+	char **cmd;
+};
+
+/**
+ * Set up the namespace of the sandbox and run the command in it. This does
+ * not return.
+ */
+static int sandbox_init(void *arg)
+{
+	const struct sandbox_args *args = arg;
+	uid_t uid = args->uid;
+	const struct passwd *pwd = args->pwd;
+	const char *homedir_s = args->homedir_s;
+	const char *tmpdir_s = args->tmpdir_s;
+	const char *tmpdir_r = args->tmpdir_r;
+	const char *runuserdir_s = args->runuserdir_s;
+	const struct stat *st_homedir = args->st_homedir;
+	const struct stat *st_tmpdir_r = args->st_tmpdir_r;
+	const struct stat *st_runuserdir_s = args->st_runuserdir_s;
+	const char *wayland_display = args->wayland_display;
+	const char *pipewire_socket = args->pipewire_socket;
+	const char *execcon = args->execcon;
+	char **cmd = args->cmd;
+	char *display = NULL;
+	char *LANG = NULL;
+	char *RUNTIME_DIR = NULL;
+	char *XDG_SESSION_TYPE = NULL;
+	int rc = -1;
+	char *resolved_path = NULL;
+	int fd_homedir_s = -1, fd_curhomedir = -1;
+	int fd_runuserdir_s = -1, fd_runtime_dir = -1;
+	int fd_tmpdir_r = -1, fd_tmp = -1, fd_var_tmp = -1;
+	struct stat sb;
+
+	if (unshare(CLONE_NEWNS) < 0) {
+		perror(_("Failed to unshare"));
+		goto childerr;
+	}
+
+	/*
+	 * Remount / as SLAVE so that nothing mounted in the namespace
+	 * shows up in the parent. Going through SHARED first leaves
+	 * the propagation from the parent as it is, but turns the
+	 * unbindable mounts of this namespace into private ones: the
+	 * recursive binds below would silently leave them out.
+	 */
+	if (mount("none", "/", NULL, MS_SHARED | MS_REC, NULL) < 0 ||
+	    mount("none", "/", NULL, MS_SLAVE | MS_REC, NULL) < 0) {
+		goto childerr;
+	}
+
+	/* assume fsuid==ruid after this point */
+	if (setfsuid_checked(0, uid) < 0)
+		goto childerr;
+
+	/*
+	 * Now we can pin the source directories in this namespace
+	 * for later use by mount(2). We recheck that each
+	 * directory is the same inode and still has the
+	 * expected ownership as the early validation.
+	 */
+	if (homedir_s) {
+		fd_homedir_s = pin_dir(homedir_s, &sb);
+		if (fd_homedir_s < 0)
+			goto childerr;
+		if (sb.st_dev != st_homedir->st_dev ||
+		    sb.st_ino != st_homedir->st_ino)
+			goto childerr;
+		if (check_owner_uid(uid, homedir_s, &sb))
+			goto childerr;
+	}
+	/*
+	 * NB We don't need to re-pin tmpdir_s, just tmpdir_r,
+	 * since the child never uses tmpdir_s.
+	 */
+	if (tmpdir_r) {
+		fd_tmpdir_r = pin_dir(tmpdir_r, &sb);
+		if (fd_tmpdir_r < 0)
+			goto childerr;
+		/*
+		 * tmpdir_r checks differ in that it is
+		 * root-owned and we also want to validate
+		 * that the mode is still correct.
+		 */
+		if (sb.st_dev != st_tmpdir_r->st_dev ||
+		    sb.st_ino != st_tmpdir_r->st_ino ||
+		    sb.st_mode != st_tmpdir_r->st_mode)
+			goto childerr;
+		if (check_owner_uid(0, tmpdir_r, &sb))
+			goto childerr;
+	}
+	if (runuserdir_s) {
+		fd_runuserdir_s = pin_dir(runuserdir_s, &sb);
+		if (fd_runuserdir_s < 0)
+			goto childerr;
+		if (sb.st_dev != st_runuserdir_s->st_dev ||
+		    sb.st_ino != st_runuserdir_s->st_ino)
+			goto childerr;
+		if (check_owner_uid(uid, runuserdir_s, &sb))
+			goto childerr;
+	}
+
+	resolved_path = realpath(pwd->pw_dir, NULL);
+	if (!resolved_path)
+		goto childerr;
+
+	fd_curhomedir = pin_dir(resolved_path, &sb);
+	if (fd_curhomedir < 0)
+		goto childerr;
+	if (check_owner_uid(uid, resolved_path, &sb) < 0)
+		goto childerr;
+
+	if ((RUNTIME_DIR = getenv("XDG_RUNTIME_DIR")) != NULL) {
+		if ((RUNTIME_DIR = strdup(RUNTIME_DIR)) == NULL) {
+			perror(_("Out of memory"));
+			goto childerr;
+		}
+	} else {
+		if (asprintf(&RUNTIME_DIR, "/run/user/%d", uid) == -1) {
+			perror(_("Out of memory\n"));
+			goto childerr;
+		}
+	}
+
+	if (runuserdir_s) {
+		fd_runtime_dir = pin_dir(RUNTIME_DIR, &sb);
+		if (fd_runtime_dir < 0)
+			goto childerr;
+		if (check_owner_uid(uid, RUNTIME_DIR, &sb) < 0)
+			goto childerr;
+	}
+
+	if ((XDG_SESSION_TYPE = getenv("XDG_SESSION_TYPE")) != NULL) {
+		if ((XDG_SESSION_TYPE = strdup(XDG_SESSION_TYPE)) == NULL) {
+			perror(_("Out of memory"));
+			goto childerr;
+		}
+	}
+
+	if (runuserdir_s && (wayland_display || pipewire_socket)) {
+		if (wayland_display &&
+		    seunshare_mount_file(uid, fd_runtime_dir, wayland_display,
+					 fd_runuserdir_s,
+					 wayland_display) == -1)
+			goto childerr;
+
+		if (pipewire_socket &&
+		    seunshare_mount_file(uid, fd_runtime_dir, "pipewire-0",
+					 fd_runuserdir_s,
+					 pipewire_socket) == -1)
+			goto childerr;
+	}
+
+	/*
+	 * mount homedir, runuserdir and tmpdir, in this order.
+	 * The caller-supplied directories are bound recursively:
+	 * a plain bind would leave out the mounts below them and
+	 * expose what those mounts hide or make read-only.
+	 */
+	if (runuserdir_s &&
+	    seunshare_mount(runuserdir_s, fd_runuserdir_s, RUNTIME_DIR,
+			    fd_runtime_dir, MS_REC, 0) != 0)
+		goto childerr;
+	if (homedir_s && seunshare_mount(homedir_s, fd_homedir_s, resolved_path,
+					 fd_curhomedir, MS_REC, 0) != 0)
+		goto childerr;
+	if (tmpdir_s) {
+		fd_tmp = open("/tmp",
+			      O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
+		if (fd_tmp < 0) {
+			perror(_("Failed to open /tmp"));
+			goto childerr;
+		}
+
+		if (seunshare_mount(tmpdir_r, fd_tmpdir_r, "/tmp", fd_tmp, 0,
+				    MS_NODEV | MS_NOSUID | MS_NOEXEC) < 0)
+			goto childerr;
+
+		fd_var_tmp = open("/var/tmp", O_RDONLY | O_DIRECTORY |
+						      O_NOFOLLOW | O_CLOEXEC);
+		if (fd_var_tmp < 0) {
+			perror(_("Failed to open /var/tmp"));
+			goto childerr;
+		}
+
+		if (seunshare_mount("/tmp", fd_tmpdir_r, "/var/tmp", fd_var_tmp,
+				    0, MS_NODEV | MS_NOSUID | MS_NOEXEC) < 0)
+			goto childerr;
+	}
+
+	if (drop_privs(uid) != 0)
+		goto childerr;
+
+	/* construct a new environment */
+
+	if (XDG_SESSION_TYPE && strcmp(XDG_SESSION_TYPE, "wayland") == 0) {
+		if (wayland_display == NULL &&
+		    (wayland_display = getenv("WAYLAND_DISPLAY")) != NULL) {
+			if ((wayland_display = strdup(wayland_display)) ==
+			    NULL) {
+				perror(_("Out of memory"));
+				goto childerr;
+			}
+		}
+	} else {
+		if ((display = getenv("DISPLAY")) != NULL) {
+			if ((display = strdup(display)) == NULL) {
+				perror(_("Out of memory"));
+				goto childerr;
+			}
+		}
+	}
+
+	/* construct a new environment */
+	if ((LANG = getenv("LANG")) != NULL) {
+		if ((LANG = strdup(LANG)) == NULL) {
+			perror(_("Out of memory"));
+			goto childerr;
+		}
+	}
+
+	if ((rc = clearenv()) != 0) {
+		perror(_("Failed to clear environment"));
+		goto childerr;
+	}
+	if (display) {
+		rc |= setenv("DISPLAY", display, 1);
+	}
+	if (wayland_display) {
+		rc |= setenv("WAYLAND_DISPLAY", wayland_display, 1);
+	}
+
+	if (XDG_SESSION_TYPE)
+		rc |= setenv("XDG_SESSION_TYPE", XDG_SESSION_TYPE, 1);
+
+	if (LANG)
+		rc |= setenv("LANG", LANG, 1);
+	if (RUNTIME_DIR)
+		rc |= setenv("XDG_RUNTIME_DIR", RUNTIME_DIR, 1);
+	rc |= setenv("HOME", pwd->pw_dir, 1);
+	rc |= setenv("SHELL", pwd->pw_shell, 1);
+	rc |= setenv("USER", pwd->pw_name, 1);
+	rc |= setenv("LOGNAME", pwd->pw_name, 1);
+	rc |= setenv("PATH", DEFAULT_PATH, 1);
+	if (rc != 0) {
+		fprintf(stderr, _("Failed to construct environment\n"));
+		goto childerr;
+	}
+
+	if (chdir(pwd->pw_dir)) {
+		perror(_("Failed to change dir to homedir"));
+		goto childerr;
+	}
+
+	/* selinux context */
+	if (execcon) {
+		/* try dyntransition, since no_new_privs can interfere
+		 * with setexeccon */
+		if (setcon(execcon) != 0) {
+			/* failed; fall back to setexeccon */
+			if (setexeccon(execcon) != 0) {
+				fprintf(stderr,
+					_("Could not set exec context to %s. %s\n"),
+					execcon, strerror(errno));
+				goto childerr;
+			}
+		}
+	}
+
+	execv(cmd[0], cmd);
+	fprintf(stderr, _("Failed to execute command %s: %s\n"), cmd[0],
+		strerror(errno));
+childerr:
+	if (fd_homedir_s >= 0)
+		close(fd_homedir_s);
+	if (fd_curhomedir >= 0)
+		close(fd_curhomedir);
+	if (fd_runuserdir_s >= 0)
+		close(fd_runuserdir_s);
+	if (fd_runtime_dir >= 0)
+		close(fd_runtime_dir);
+	if (fd_tmpdir_r >= 0)
+		close(fd_tmpdir_r);
+	if (fd_tmp >= 0)
+		close(fd_tmp);
+	if (fd_var_tmp >= 0)
+		close(fd_var_tmp);
+	free(resolved_path);
+	free(display);
+	free(LANG);
+	free(RUNTIME_DIR);
+	free(XDG_SESSION_TYPE);
+	exit(-1);
+}
+
 int main(int argc, char **argv)
 {
 	int status = -1;
@@ -916,6 +1225,7 @@ int main(int argc, char **argv)
 
 	int fd;
 	int fd_tmpdir_s = -1;
+	struct sandbox_args args;
 
 	const struct option long_options[] = {
 		{ "homedir", 1, NULL, 'h' },	  { "tmpdir", 1, NULL, 't' },
@@ -1082,6 +1392,20 @@ int main(int argc, char **argv)
 		}
 	}
 
+	args.uid = uid;
+	args.pwd = pwd;
+	args.homedir_s = homedir_s;
+	args.tmpdir_s = tmpdir_s;
+	args.tmpdir_r = tmpdir_r;
+	args.runuserdir_s = runuserdir_s;
+	args.st_homedir = &st_homedir;
+	args.st_tmpdir_r = &st_tmpdir_r;
+	args.st_runuserdir_s = &st_runuserdir_s;
+	args.wayland_display = wayland_display;
+	args.pipewire_socket = pipewire_socket;
+	args.execcon = execcon;
+	args.cmd = argv + optind;
+
 	/* spawn child process */
 	child = fork();
 	if (child == -1) {
@@ -1090,16 +1414,6 @@ int main(int argc, char **argv)
 	}
 
 	if (child == 0) {
-		char *display = NULL;
-		char *LANG = NULL;
-		char *RUNTIME_DIR = NULL;
-		char *XDG_SESSION_TYPE = NULL;
-		int rc = -1;
-		char *resolved_path = NULL;
-		int fd_homedir_s = -1, fd_curhomedir = -1;
-		int fd_runuserdir_s = -1, fd_runtime_dir = -1;
-		int fd_tmpdir_r = -1, fd_tmp = -1, fd_var_tmp = -1;
-		struct stat sb;
 		pid_t sandbox;
 
 		/*
@@ -1166,273 +1480,7 @@ int main(int argc, char **argv)
 		}
 
 		/* PID 1 in the new namespace from here on. */
-
-		if (unshare(CLONE_NEWNS) < 0) {
-			perror(_("Failed to unshare"));
-			goto childerr;
-		}
-
-		/*
-		 * Remount / as SLAVE so that nothing mounted in the namespace
-		 * shows up in the parent. Going through SHARED first leaves
-		 * the propagation from the parent as it is, but turns the
-		 * unbindable mounts of this namespace into private ones: the
-		 * recursive binds below would silently leave them out.
-		 */
-		if (mount("none", "/", NULL, MS_SHARED | MS_REC, NULL) < 0 ||
-		    mount("none", "/", NULL, MS_SLAVE | MS_REC, NULL) < 0) {
-			goto childerr;
-		}
-
-		/* assume fsuid==ruid after this point */
-		if (setfsuid_checked(0, uid) < 0)
-			goto childerr;
-
-		/*
-		 * Now we can pin the source directories in this namespace
-		 * for later use by mount(2). We recheck that each
-		 * directory is the same inode and still has the
-		 * expected ownership as the early validation.
-		 */
-		if (homedir_s) {
-			fd_homedir_s = pin_dir(homedir_s, &sb);
-			if (fd_homedir_s < 0)
-				goto childerr;
-			if (sb.st_dev != st_homedir.st_dev ||
-			    sb.st_ino != st_homedir.st_ino)
-				goto childerr;
-			if (check_owner_uid(uid, homedir_s, &sb))
-				goto childerr;
-		}
-		/*
-		 * NB We don't need to re-pin tmpdir_s, just tmpdir_r,
-		 * since the child never uses tmpdir_s.
-		 */
-		if (tmpdir_r) {
-			fd_tmpdir_r = pin_dir(tmpdir_r, &sb);
-			if (fd_tmpdir_r < 0)
-				goto childerr;
-			/*
-			 * tmpdir_r checks differ in that it is
-			 * root-owned and we also want to validate
-			 * that the mode is still correct.
-			 */
-			if (sb.st_dev != st_tmpdir_r.st_dev ||
-			    sb.st_ino != st_tmpdir_r.st_ino ||
-			    sb.st_mode != st_tmpdir_r.st_mode)
-				goto childerr;
-			if (check_owner_uid(0, tmpdir_r, &sb))
-				goto childerr;
-		}
-		if (runuserdir_s) {
-			fd_runuserdir_s = pin_dir(runuserdir_s, &sb);
-			if (fd_runuserdir_s < 0)
-				goto childerr;
-			if (sb.st_dev != st_runuserdir_s.st_dev ||
-			    sb.st_ino != st_runuserdir_s.st_ino)
-				goto childerr;
-			if (check_owner_uid(uid, runuserdir_s, &sb))
-				goto childerr;
-		}
-
-		resolved_path = realpath(pwd->pw_dir, NULL);
-		if (!resolved_path)
-			goto childerr;
-
-		fd_curhomedir = pin_dir(resolved_path, &sb);
-		if (fd_curhomedir < 0)
-			goto childerr;
-		if (check_owner_uid(uid, resolved_path, &sb) < 0)
-			goto childerr;
-
-		if ((RUNTIME_DIR = getenv("XDG_RUNTIME_DIR")) != NULL) {
-			if ((RUNTIME_DIR = strdup(RUNTIME_DIR)) == NULL) {
-				perror(_("Out of memory"));
-				goto childerr;
-			}
-		} else {
-			if (asprintf(&RUNTIME_DIR, "/run/user/%d", uid) == -1) {
-				perror(_("Out of memory\n"));
-				goto childerr;
-			}
-		}
-
-		if (runuserdir_s) {
-			fd_runtime_dir = pin_dir(RUNTIME_DIR, &sb);
-			if (fd_runtime_dir < 0)
-				goto childerr;
-			if (check_owner_uid(uid, RUNTIME_DIR, &sb) < 0)
-				goto childerr;
-		}
-
-		if ((XDG_SESSION_TYPE = getenv("XDG_SESSION_TYPE")) != NULL) {
-			if ((XDG_SESSION_TYPE = strdup(XDG_SESSION_TYPE)) ==
-			    NULL) {
-				perror(_("Out of memory"));
-				goto childerr;
-			}
-		}
-
-		if (runuserdir_s && (wayland_display || pipewire_socket)) {
-			if (wayland_display &&
-			    seunshare_mount_file(
-				    uid, fd_runtime_dir, wayland_display,
-				    fd_runuserdir_s, wayland_display) == -1)
-				goto childerr;
-
-			if (pipewire_socket &&
-			    seunshare_mount_file(uid, fd_runtime_dir,
-						 "pipewire-0", fd_runuserdir_s,
-						 pipewire_socket) == -1)
-				goto childerr;
-		}
-
-		/*
-		 * mount homedir, runuserdir and tmpdir, in this order.
-		 * The caller-supplied directories are bound recursively:
-		 * a plain bind would leave out the mounts below them and
-		 * expose what those mounts hide or make read-only.
-		 */
-		if (runuserdir_s &&
-		    seunshare_mount(runuserdir_s, fd_runuserdir_s, RUNTIME_DIR,
-				    fd_runtime_dir, MS_REC, 0) != 0)
-			goto childerr;
-		if (homedir_s &&
-		    seunshare_mount(homedir_s, fd_homedir_s, resolved_path,
-				    fd_curhomedir, MS_REC, 0) != 0)
-			goto childerr;
-		if (tmpdir_s) {
-			fd_tmp = open("/tmp", O_RDONLY | O_DIRECTORY |
-						      O_NOFOLLOW | O_CLOEXEC);
-			if (fd_tmp < 0) {
-				perror(_("Failed to open /tmp"));
-				goto childerr;
-			}
-
-			if (seunshare_mount(
-				    tmpdir_r, fd_tmpdir_r, "/tmp", fd_tmp, 0,
-				    MS_NODEV | MS_NOSUID | MS_NOEXEC) < 0)
-				goto childerr;
-
-			fd_var_tmp = open("/var/tmp", O_RDONLY | O_DIRECTORY |
-							      O_NOFOLLOW |
-							      O_CLOEXEC);
-			if (fd_var_tmp < 0) {
-				perror(_("Failed to open /var/tmp"));
-				goto childerr;
-			}
-
-			if (seunshare_mount(
-				    "/tmp", fd_tmpdir_r, "/var/tmp", fd_var_tmp,
-				    0, MS_NODEV | MS_NOSUID | MS_NOEXEC) < 0)
-				goto childerr;
-		}
-
-		if (drop_privs(uid) != 0)
-			goto childerr;
-
-		/* construct a new environment */
-
-		if (XDG_SESSION_TYPE &&
-		    strcmp(XDG_SESSION_TYPE, "wayland") == 0) {
-			if (wayland_display == NULL &&
-			    (wayland_display = getenv("WAYLAND_DISPLAY")) !=
-				    NULL) {
-				if ((wayland_display =
-					     strdup(wayland_display)) == NULL) {
-					perror(_("Out of memory"));
-					goto childerr;
-				}
-			}
-		} else {
-			if ((display = getenv("DISPLAY")) != NULL) {
-				if ((display = strdup(display)) == NULL) {
-					perror(_("Out of memory"));
-					goto childerr;
-				}
-			}
-		}
-
-		/* construct a new environment */
-		if ((LANG = getenv("LANG")) != NULL) {
-			if ((LANG = strdup(LANG)) == NULL) {
-				perror(_("Out of memory"));
-				goto childerr;
-			}
-		}
-
-		if ((rc = clearenv()) != 0) {
-			perror(_("Failed to clear environment"));
-			goto childerr;
-		}
-		if (display) {
-			rc |= setenv("DISPLAY", display, 1);
-		}
-		if (wayland_display) {
-			rc |= setenv("WAYLAND_DISPLAY", wayland_display, 1);
-		}
-
-		if (XDG_SESSION_TYPE)
-			rc |= setenv("XDG_SESSION_TYPE", XDG_SESSION_TYPE, 1);
-
-		if (LANG)
-			rc |= setenv("LANG", LANG, 1);
-		if (RUNTIME_DIR)
-			rc |= setenv("XDG_RUNTIME_DIR", RUNTIME_DIR, 1);
-		rc |= setenv("HOME", pwd->pw_dir, 1);
-		rc |= setenv("SHELL", pwd->pw_shell, 1);
-		rc |= setenv("USER", pwd->pw_name, 1);
-		rc |= setenv("LOGNAME", pwd->pw_name, 1);
-		rc |= setenv("PATH", DEFAULT_PATH, 1);
-		if (rc != 0) {
-			fprintf(stderr, _("Failed to construct environment\n"));
-			goto childerr;
-		}
-
-		if (chdir(pwd->pw_dir)) {
-			perror(_("Failed to change dir to homedir"));
-			goto childerr;
-		}
-
-		/* selinux context */
-		if (execcon) {
-			/* try dyntransition, since no_new_privs can interfere
-			 * with setexeccon */
-			if (setcon(execcon) != 0) {
-				/* failed; fall back to setexeccon */
-				if (setexeccon(execcon) != 0) {
-					fprintf(stderr,
-						_("Could not set exec context to %s. %s\n"),
-						execcon, strerror(errno));
-					goto childerr;
-				}
-			}
-		}
-
-		execv(argv[optind], argv + optind);
-		fprintf(stderr, _("Failed to execute command %s: %s\n"),
-			argv[optind], strerror(errno));
-childerr:
-		if (fd_homedir_s >= 0)
-			close(fd_homedir_s);
-		if (fd_curhomedir >= 0)
-			close(fd_curhomedir);
-		if (fd_runuserdir_s >= 0)
-			close(fd_runuserdir_s);
-		if (fd_runtime_dir >= 0)
-			close(fd_runtime_dir);
-		if (fd_tmpdir_r >= 0)
-			close(fd_tmpdir_r);
-		if (fd_tmp >= 0)
-			close(fd_tmp);
-		if (fd_var_tmp >= 0)
-			close(fd_var_tmp);
-		free(resolved_path);
-		free(display);
-		free(LANG);
-		free(RUNTIME_DIR);
-		free(XDG_SESSION_TYPE);
-		exit(-1);
+		exit(sandbox_init(&args));
 	}
 
 	if (drop_caps() == -1)
-- 
2.56.1

