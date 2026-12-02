Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217976;
	b=acPBS4DH8iG49a+6t/JNSGh0Yb8pICleeptiTbSwAptWj9wH0XeexIPsg03wvTo1s09Z
	 e6UNOgMG+/xBP2XAm9hu3sDe6PDeoHQ5M+aCyQPb/9g74lbJi2ceoOBjRanBofW/EWR/w
	 mLPUbQ6WrKrb+nAdx05bw04xm1qCOzqnG7iui7o8Ve4+XX7ekmgDSsmP/dzmDjFmEz6K8
	 YcM/HN90qZ4G93OuTGvAx1QbinHE3dSqufPGBmpfRajmpeh4H7kjYvqRLPFn0+oL+si4z
	 0DzyCaZkweDk2eTTlzM23vs+bPobEyo0OeFmEA81CErWUEQADDsNGMcAhrBwB/5BAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EJpm3PA1vXDdGMSQm9vOO9SqxlqB5zb0GRvTYRSZIxg=;
	b=YzcDs/PXlOTT4l6jE88YmzWzHD4cmLh5YUNCJNsUaa6znyPzlNrU1ScHmdSNlojJQtKv
	 aAn+Ao2nlY8o58o7nJMqRQ2zSut2ailRtHpgo+6X0KyDUlikm9xlv6nrK2xyKGQLoRFuo
	 1e+7k3Uc/5RAZFdpB6Ra8NTD2BH54IvoYSlGDYw9URSW8Ov9Q45XhQXoiOwhlB4pmAksX
	 HeOHuDZxa1paJTY9kjAv+R21vPYuA6NqUKekMjyXTiluyQCoNiySsW5ZMFyfHg6OqetEo
	 qCpnrHnmKq1sTPpIi87/Q+6TRxZbssVKnVs9mex7d9w+9eBOMv8H7f+IvlzIJGmuByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZaw6f1I;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81614606A32C
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81614606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZaw6f1I
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94a08e4f95eso616197285a.1
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217975; x=1796822775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EJpm3PA1vXDdGMSQm9vOO9SqxlqB5zb0GRvTYRSZIxg=;
        b=fZaw6f1ITwjoPZFVUuq5+ZIK4K1TNoEH3QusggmuMnKDs5Z8KXllswkSteqdR/IJM7
         wQkXJdVFr0KiGd2tKQb43anLjw+C9aInQVCWhmQFvBTejsGlRDDWphMiYVjdUzaIlr8k
         3Mm2rXGk1zPR2awViMkAUgIDsyHJeivJjf/ZJaUrJPx1V4LKejV/9MciJYadQQjG49O+
         n2PaErfioMBvlZnz+LfYVVJSt639qgpvU4a6BUsJHASPT1hI7EYNVxZ7MEe3ZBXrvb8k
         1hvGW6bhEb31ccv2tsYHCD1aYKTN0bEAaVASwGTW++mpvUz5GS3I4qsdYUqtWZc+8k7G
         KwAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217975; x=1796822775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EJpm3PA1vXDdGMSQm9vOO9SqxlqB5zb0GRvTYRSZIxg=;
        b=QTlyHzwVvnMmvv5LRvDepm5mAFdSXWep3tenSKTHar1k+BCO3aWs82hXjL5ZRI6fyC
         FiaSScNxoM9UR7W4McPy5jVsRDhSKhP7bXMbDxG5Y2rreyhwOZP43eF6wu0tt/PrMzmL
         dh9v1p28sMx+E9CC1HHh3HnyBS8MbYZ61xsTbHOrb9LDptSiX/da+Rj4GJoSIYS/6Csd
         vLifr839PseJoEF0xNLcVw4RIJWWcUsYHjqWj1NhySJqf7TUMHrD4Ahe4BpR93UzBcxQ
         rtrx69Tmqz0EHpHOjU9zuC7/+47EK39pHlZ+mW3UeN82PbHMIX/Pt/5BctTgaPX7PEIa
         YLMA==
X-Gm-Message-State: APuU4Z8UPmM1E+LVx7pu9gmOLgLEVX3nowI8VPZQzDXRtzxvapPaRMnA
	hHa22j5nDvG1Y9DMXhZHpCaa/HOrSqdoZlKQVL+GHQlSqVi+bUkpL3/CCsmsNxBv
X-Gm-Gg: AZFdTZeUAoDOV1mirB4qVg41ODc3o6jEoZ0rMdU5xFxdKHLfasxLZ+hKsuz8l6AxPJb
	nkv4F/S2F7eEjwmQexYHqurtJ2ygZCEriA208gn1YM6B50LNLAtq1kuebwzL0JEIyiUTwht8k7U
	mdrBv9RArrJGyUwlgzfPEfL9qnt3kJe0BZvk9BxBr9BPhPhriHL5Cy7YfpC5QzkY+naipTVjVCb
	qw1YOGGSQEsrih7G8Zc8b/0Lg2yUtUJ00CCRCF2r4Vuhlvt957ulKhUiGWdoO0ErvdM7fp1yF+9
	NqMdAxzbOd277+oS8x3wg3mO8Gc7Ld0Cnc28QLLbcfU/lDJwF6vJyuegsTiCHWLueBE9zmEczVc
	ckWXBC3UOYM+fuGdygGnikAJnNFQTSxwsKIk1jeJ1NWBjBdT59i+lIfux6i62OsObog0QC/C3y/
	zuCkQt/YBW2wTHADz+n0vVB1iDqP5u5PesBNUosMbm2iuQbP9VJwjqJJN3s/qGmiyI6bX/rloxD
	PG3I6YkCZ0WngjJaiLlJ8xgvsOnAzy2hstTFTuxtKJQ+iu6OSU0v91lSSoJ7qRU+ACYbIUnrxKD
	/Dsl+tnJRhQmnK0APWpGyPjeIGJeRwGXfi1bVWqkhfr4kqrReFOR6QZUa3X4arPNORo+7rUVuJt
	ZAjuFIwX1kXd9HweWBXGSIzG6pvCNfBCumU/b1oATyuurZcWLX20iWqPdyMayu0RCCXUgySY/r/
	0Q8yuHVecqlX/bDmiJVwD0YXaEdDGJ/e1WLtawDueWO8J9kw==
X-Received: by 2002:a05:620a:2586:b0:949:6193:acc3 with SMTP id af79cd13be357-949bab0bb6bmr7680876085a.48.1796217975352;
        Wed, 02 Dec 2026 05:26:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:15 -0800 (PST)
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
Subject: [PATCH 04/19] newrole: use a per-command pam service only for a single command
Date: Wed,  2 Dec 2026 08:25:33 -0500
Message-ID: <20261202132549.117317-4-stephen.smalley.work@gmail.com>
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

Use a per-command pam service only for a single command.

Reference: ANT-2026-P5HU9JDU
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.1 |  7 +++++++
 policycoreutils/newrole/newrole.c | 28 ++++++++++++++++++++++++----
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/policycoreutils/newrole/newrole.1 b/policycoreutils/newrole/newrole.1
index 05eaab31..66f0763b 100644
--- a/policycoreutils/newrole/newrole.1
+++ b/policycoreutils/newrole/newrole.1
@@ -60,6 +60,13 @@ then the pam service name listed in that
 file for the command will be used rather than the normal newrole pam
 configuration.  This allows for per-command pam configuration when
 invoked via newrole, e.g. to skip the interactive re-authentication phase.
+The per-command pam service is only used if \-c and the command are the only
+.IR ARGS ,
+.B \-p
+is not specified, and the command consists solely of letters, digits, spaces
+and the characters _./=:,@%+\-.  The command is then run by a non-login
+.I /bin/sh
+rather than by a login shell of the user.
 .PP
 The new shell will be the shell specified in the user's entry in the 
 .I /etc/passwd
diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index a2280baa..5f5d7ccc 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -1123,6 +1123,8 @@ int main(int argc, char *argv[])
 
 	int fd;
 	pid_t childPid = 0;
+	const char *shell = NULL; /* shell to execute in the new context */
+	bool login_shell = true;
 	char *shell_argv0 = NULL;
 	int enforcing;
 
@@ -1210,6 +1212,7 @@ int main(int argc, char *argv[])
 	memset(&pw, 0, sizeof(pw));
 	if (extract_pw_data(&pw))
 		goto err_free;
+	shell = pw.pw_shell;
 
 #ifdef USE_PAM
 	if (read_pam_config()) {
@@ -1219,7 +1222,21 @@ int main(int argc, char *argv[])
 	}
 
 	if (app_service_names != NULL && optind < argc) {
-		if (strcmp(argv[optind], "-c") == 0 && optind < (argc - 1)) {
+		/* Characters without special meaning to the shell. */
+		static const char plain_chars[] =
+			"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
+			"0123456789 _./=:,@%+-";
+
+		/*
+		 * The service of a command may skip re-authentication, so
+		 * only use it if nothing but that command can run: it is the
+		 * sole shell argument after -c, is free of shell syntax, and
+		 * is run without the caller's environment by a non-login
+		 * /bin/sh, which reads none of the caller's startup files.
+		 */
+		if (strcmp(argv[optind], "-c") == 0 && optind == (argc - 2) &&
+		    !preserve_environment &&
+		    !argv[optind + 1][strspn(argv[optind + 1], plain_chars)]) {
 			/*
 			 * Check for a separate pam service name for the 
 			 * command when invoked by newrole.
@@ -1230,8 +1247,11 @@ int main(int argc, char *argv[])
 				char *app_service_name = (char *)hashtab_search(
 					app_service_names, cmd);
 				free(cmd);
-				if (app_service_name != NULL)
+				if (app_service_name != NULL) {
 					service_name = app_service_name;
+					shell = "/bin/sh";
+					login_shell = false;
+				}
 			}
 		}
 	}
@@ -1358,7 +1378,7 @@ int main(int argc, char *argv[])
 		optind = 1;
 
 	/* This is ugly, but use newrole's argv for the exec'd shells argv */
-	if (asprintf(&shell_argv0, "-%s", pw.pw_shell) < 0) {
+	if (asprintf(&shell_argv0, "%s%s", login_shell ? "-" : "", shell) < 0) {
 		fprintf(stderr, _("Error allocating shell's argv0.\n"));
 		shell_argv0 = NULL;
 		goto err_close_pam;
@@ -1406,7 +1426,7 @@ int main(int argc, char *argv[])
 				  "aborting\n"));
 		goto err_close_pam_session;
 	}
-	execv(pw.pw_shell, argv + optind - 1);
+	execv(shell, argv + optind - 1);
 
 	/*
 	 * Error path cleanup
-- 
2.56.1

