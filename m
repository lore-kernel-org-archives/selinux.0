Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217975;
	b=x+oiPCABEJEUrgd8c4IVkaAbYxfKNSGkR6V9xNCqMe3plgsAqXvU9qBmdmIn5RSP0mnq
	 lAwHmG1DIvgI2bHoiwfQC6ykSwBQMfuWVg4bZTh7S1Yc+poTq/clcZcx1GLxY8DbUSlan
	 gRWSzFFw1TY9cn/cqytlNIT0/6fJArJykQfuHMN/qBBSJenmIk3m8SFe1b2u/ygDvw4zr
	 K4wIs+F9ZvtHRR+0LN1mHjh+0QD3AoeG05qDXKd5G42Esc0W18BYgs7L+bnb0tH+yoZ3j
	 yQlFWAMmiYfRGhtADUcJYVoh8RzUF+vcCUjCUVxRFzt4RNgL7HqunsefH5l4mj7ya6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r9P/HpDxN/NHJ0Xj8haB+bm309qVIznRWw48jUG6Qe8=;
	b=PzCB6G0Ep40u7uO/uOQkleu73v5l7WJ7H1J4yLkPsFHM2nAATWsS3m1p9ZRpc9C7OViP
	 TN00m/RoC4qjxX/HPZSHlL5D6n8nCcznA484Fzbkd0C6WC4iKnYONarDB/QajXZrSpcLo
	 mVhFjCshNLD9AZLN014YveFgyLg70pIvRVGipbijmP9gVafbUAs9cTqzQo2bAPJKSiG4E
	 PjY8dMWUvr+z2RNLh4dNml1sD6ZeazvfvbLNXaG0Ay6FcWpPp2RER1o+70Q5lroJcldVY
	 fjLMCVlg8Oikg2odq2DSMo3voIlaBKy9E/XDJf2BMza5i0r/IMm7C/9rO+QgwLgVoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiOkqL+I;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF941606A31A
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF941606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xiOkqL+I
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94960131b30so1174340885a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217974; x=1796822774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9P/HpDxN/NHJ0Xj8haB+bm309qVIznRWw48jUG6Qe8=;
        b=xiOkqL+IhXx12GzVDz3u8B9HSTfbH8BeIv3WBDOwObgdS33Q8tRireQyOLxK+MIUpc
         XMkshaf/Bj2ZgWkkXb/CA6JNCAsOfF9qECgxhF8OGJLF1MM60BSz1ltzBD5lbKkhCIxp
         MFHDq1FRiUv1DZBabxy48OEL/X4pTw14CVdu6H0lqqlpsMC14IKyprI+Rr4jaIbiNsny
         kGNvSiNowK6YWf7bQFqN9VUiv6Ac8ZohXzgyRO64SxoCQocE28ZzbeYOSZOB/q+z0BGx
         70WdP6GpegoeKRG2YdK0WcUAztXPz0XwPRW3HsyI8XJlc2c8vDbNP8sPN3diimO+JqmT
         6mUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217974; x=1796822774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9P/HpDxN/NHJ0Xj8haB+bm309qVIznRWw48jUG6Qe8=;
        b=MSeAfl5FjWAMBMunNP+rM+0TqJ0ggNOPhv5cxYYhzEiFiOgaoHBFmKzGFsWEr+kKLe
         X58g5Qxft+KDraDKjsh8xzhSBDGJstQjwgiaztGgRcUcYUELdlQiS3tPi3Vw6AxqBFXs
         EDj66GJzt5oYrNf6ymbE7kZnrgEycw9mr+cIv8f1JubpGbhpWBv72IktQQ3bnJxY5pIM
         zLVUnXnPlJh6hrAI1AI3wK9OY8rMeLBTXcllmDEa4nPGzpvOYFdbZtBL140ruXJI8Eif
         T69tQkdG8TeK55SP7A7EW5ALJyc2sFGHLX/fvN6O2ltJ/uC+pLKOM2yENT9WEDhFu7Ev
         6g2w==
X-Gm-Message-State: APuU4Z8oKUJ+W2VS8EBq9uQzTSA3NmkfkjcXBmJVQcid5ZPuVXlD8m3C
	kSxFZ+SRQvg+OZanf/Pmv66hVPfKSzrPPoKOxK/11hevI3uQzInKM3ndKJ4/lm3n
X-Gm-Gg: AZFdTZf3LfWhNCvS1aSZH1SwoAGyaf9MjbvdEgl3sjq8TG6kgntvC1SlqsQL2CsVWB1
	4sMYomdBpK+XC46x2Yp5C/77NwmWa22U3XKNy2rny/ErXiVoKanndQRHZHdWZqApztXqIwv9CEw
	a0YOwvpYo4l+tNQOvy+GZdliSxJhEtLbfMw72kDj62hpVJ+tSLZXGFSpBcufz15nm+kzkeIZAnY
	pHLKa5QCmgrFCoNuL1G1Ocj2XybdgGRS4pQ/a9+eg7dYgT+vWb173ex/ks3UAmpH8OGUIuAO6wM
	WdG03PcTkaXZCtBn0IuyzZo05fU8eKCZgIu/1Hn01buXocnvtEOBjwdIg822oFyJSedijOG4W+f
	7z1s77xUrCTisRaKYjYhjk5mGJjHGfJYcfIlxDldQis2nenZxoYuDi8013WRm3PNJEJFL4bgfPG
	eyuAIAI+cQGhBv6AuK8rUc5vd7t8yenxOZbN529ux+bwgC6+aaDD4hNuOfnE9tWT9FeOmSAWrLJ
	tt6zzxctHL3HBjHvJ0cuUs7qGT7IiUmiJAPnzWht+enjXVlktYjqdkcgmAcK4Gs2zsmcKjUxieW
	IAmJHdBwYDGW7N5Nnoi8FoTGYcwZEp12euZ2lIU47vCKgndB+ozwCPvuc9YnblhN5Qn8pbImYB9
	hVgRzJ/VZY4c6PTTNPhdVr6lQthfZ8h/sA7IT9ziVVf2dIpKxfJAoxsGqmqvKMIm7zhBYWvYr8c
	5U2e0eFiiGHYZaLksEblDCiRZoKng4Lz5QDXr2ueFPhiqyx08=
X-Received: by 2002:a05:620a:29c5:b0:939:6dfa:48fd with SMTP id af79cd13be357-949ba9d921dmr7134271585a.51.1796217973710;
        Wed, 02 Dec 2026 05:26:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:13 -0800 (PST)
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
Subject: [PATCH 01/19] newrole: re-open the tty via /proc/self/fd
Date: Wed,  2 Dec 2026 08:25:30 -0500
Message-ID: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Re-open the tty via /proc/self/fd.

Reference: ANT-2026-KUJ6DR10
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.c | 31 ++++++-------------------------
 1 file changed, 6 insertions(+), 25 deletions(-)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index d1385142..a1b5e582 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -752,7 +752,7 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 		return 0;
 
 	/* Re-open TTY descriptor */
-	fd = open(ttyn, O_RDWR | O_NONBLOCK);
+	fd = open("/proc/self/fd/0", O_RDWR | O_NONBLOCK);
 	if (fd < 0) {
 		fprintf(stderr, _("Error!  Could not open %s.\n"), ttyn);
 		return fd;
@@ -1103,9 +1103,9 @@ int main(int argc, char *argv[])
 	pid_t childPid = 0;
 	char *shell_argv0 = NULL;
 	int enforcing;
-	int rc;
 
 #ifdef USE_PAM
+	int rc;
 	int pam_status; /* pam return code */
 	pam_handle_t *pam_handle; /* opaque handle used by all PAM functions */
 
@@ -1319,32 +1319,13 @@ int main(int argc, char *argv[])
 	}
 
 	/* CHILD */
-	/* Close the tty and reopen descriptors 0 through 2 */
+	/* Make the tty re-opened by relabel_tty() descriptors 0 through 2 */
 	if (ttyn) {
-		if (close(fd) || close(0) || close(1) || close(2)) {
-			fprintf(stderr, _("Could not close descriptors.\n"));
+		if (dup2(fd, STDIN_FILENO) < 0 || dup2(fd, STDOUT_FILENO) < 0 ||
+		    dup2(fd, STDERR_FILENO) < 0 || close(fd)) {
+			fprintf(stderr, _("Could not replace descriptors.\n"));
 			goto err_close_pam;
 		}
-		fd = open(ttyn, O_RDWR | O_NONBLOCK);
-		if (fd != 0)
-			goto err_close_pam;
-		rc = fcntl(fd, F_SETFL, fcntl(fd, F_GETFL, 0) & ~O_NONBLOCK);
-		if (rc)
-			goto err_close_pam;
-
-		fd = open(ttyn, O_RDWR | O_NONBLOCK);
-		if (fd != 1)
-			goto err_close_pam;
-		rc = fcntl(fd, F_SETFL, fcntl(fd, F_GETFL, 0) & ~O_NONBLOCK);
-		if (rc)
-			goto err_close_pam;
-
-		fd = open(ttyn, O_RDWR | O_NONBLOCK);
-		if (fd != 2)
-			goto err_close_pam;
-		rc = fcntl(fd, F_SETFL, fcntl(fd, F_GETFL, 0) & ~O_NONBLOCK);
-		if (rc)
-			goto err_close_pam;
 	}
 	/*
 	 * Step 5:  Execute a new shell with the new context in `new_context'. 
-- 
2.56.1

