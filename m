Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758318;
	b=F+yiwDNBZB2di2tmlsi71RhTuQgXGLmAZRI5JP9L+Y+2W0Aiv+zLQFZ3iAoA/OMOq7Na
	 miK1phwfU56Qx+N5xYdQAT0ajm8j9qa+k43BzXnHuc3YZ1SpxCnUnpB7gM/3Tllf+T25J
	 aZ/CNvZrpnyVkMtSJgq7db/NnBV9IWE3HQSB3tLExjjdOwTbauN4p/cMRk6xROVIkuDkf
	 wbrmgygvTpUYS6zA01tOqNMzmozaOrR65Ie0xOBfwnbUtkuQ9CZeIdTndJp31RQXo3f/g
	 mMHOPfTvuGxAWZqv8A6X/d7neM0KMHCURxFGbXR4aAQI7JHSqJ16nWZQ7Hh+6eOdPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kq/375heDA/0Ctx9UsZzdPuiLo0t4ewGrKhhjPlK4f4=;
	b=topdc2cXwESiVq2LlxZh8MO+ti2n1qW5zjHjkEgaSDrVbBeUhdQeIFnDsDMXSpMoeLam
	 ClUINX0op8q/2Z1DjzTVtroojU4/V3zJKmGga8ZI4rmCR4T9bIpIm5RiXu/XrlzjlGemR
	 ophPzAcXq/qsi7H37M4W+mBjoHaOr7hUx9fTLnGmhvQc8zeDkTYJ9zsbj4wcQo/IqXLO6
	 w1420wWL1vVuISKGouisfJBb/iRQAyEd628CWpzuC+GreTXz7/Kr6nV7KpDTJL4581CRr
	 AgJc9yAVvHsfVd9+MQFr+2rxcQMYuJJRpfrcde8LBMIX2U/rxsJRA8p8mhtzUlOXEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdNYkOuU;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318FC606A339
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318FC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdNYkOuU
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94a7badcc59so20870285a.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758317; x=1797363117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kq/375heDA/0Ctx9UsZzdPuiLo0t4ewGrKhhjPlK4f4=;
        b=MdNYkOuUa996OE6M2+UAX6n49YMQbS57vzMYt7msxtJ8qluSLBe2YQbGqGXATq2+o0
         Qo8d2QWxZSjaCGWpaRkYsHa2I874h9kh9JjYuNxoXAevzcaRD8wy0dfVcHAVz3kl/Cg0
         lNhT/at9iBaIMICPeqg4coYt8f4B+/Pp/rF3U8FOdrLdUNSF2lgWyKOIoRTNbUZIceao
         djbTnO3t2q35cxkdAnpme5UfBBunJPsJevs6m/ljgI5yJXrLZP8zuKyX1hXRa1wHjuj8
         iQOYVb+buOGWvw8zq0lQyhAyQxGLQFZq2N1T7vaGRJrVWgf4ZDEjqunmH63649LIpwQY
         4W6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758317; x=1797363117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kq/375heDA/0Ctx9UsZzdPuiLo0t4ewGrKhhjPlK4f4=;
        b=DEETIalqs9USQjmySCiOfl7FalPMJWfULiGhcazo5+tzj8Vb9OR6tL1Eluzdhs2kIv
         UkY37wEe5l6H1qQzvVf4RMzNNUM0n5lYJR7hjlVIOZCgutMqJQTVlRX4oqvElKgyvq82
         uIMXlT6TOWYKLi/97jNdLBqmgJgcsNiZLCfntNBRfNXSCKGkTvP7qyU/JhirHFhMBX+i
         7j55fFTomnW+Z/H0H1E2jYpaFJ81MgbPGhr6AlBQe2JMjKyOflmbZDi1FIdLO3joNehC
         0Ev49pBcTfn/6hfwvQxvivHrMUq15Rc9TycQ1xKl1M7CkbkIctD4Q6zTT3vQ1tvQCdMw
         8Tng==
X-Gm-Message-State: APuU4Z85Fj29GMGNwecntoPpYCrDIJQ3bCJrAnXG+PuwbZO1ys/N7CXQ
	FqOEHSwPlB+HO8Kd5s9EFUdQQcJImXD7ZcBZsOsb477Gg/+hX3t3FOnKMMR2ABCj
X-Gm-Gg: AZFdTZfWl71cv5UinNW/VH7gpFnMvA3lSY7M+CLFadK7jSJfIkHKZ1ecC8S68056KtS
	gRcIs1Us+0Zr6Cvnup1NifxoLPI1/RP99b6pkQqVTu+M8kEXeO3WAsLJXLuAzjGbXPowFJKVf5H
	7khdzmTRMQo5gIdI4iiWpze1Xm/Ssn+zfOLwMmDQeUCeaJZJ+n6Z3BZTzGrIBL5/+p9WZ1yNUN6
	WLsEvVdX+FFMzAk9S5kZtcCbW0y8uoM7zB01lfTRj5PlD3JcqnEON0EgN7Jk7umCxIgLzuDoFyR
	AnRl8UDup6IyOXntGXOF2ckNcUPL/kuj/8zz97kQ6MvqtQBCqWoZMLo7I8rb3bupUqyyk1Vo1tg
	YvwbG8dsdSdSGNe+sfE0fzv64op9ildjBawhqXAocZxwA4HBiTQ+r2Edi4UtDD7HVFUw6MN0hvX
	v816LMfKiKNipUnyFBKu1BYgSnFPBckuefMC7Ze9xGOSNQXNA3s5Ne3RZFSQr50Mh86byrEYeAe
	oaYd9svIKkac0X3KW2jOmIHU3/XJewHXt18tvTLvJUGxzJbKltppR/RJcu9VVJ5uGg1oRzhv1k3
	BaiT88zJ4lwa0HGAkwP0ZEOKhU1+sR6GA/dqGw8zCzjY8OvvyzVtTmRxuIqVd7hwBplAfv1biPe
	U8OBogEq7OntXt0FVlkxXnrIcSxQdilho2V+bx5rqEV8t138MBfimwIhwN7CpcaZDpySJl0o+bl
	9/v9Svwc5w/soceDHbYvvE+i1c7FPB8vYcpCup6cnNbIWFnY96Mwbhqm2Nndz26CcD/CU=
X-Received: by 2002:a05:620a:8081:b0:949:a623:515b with SMTP id af79cd13be357-94ac2e4a078mr109585785a.22.1796758316957;
        Tue, 08 Dec 2026 11:31:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289e3sm800285a.24.2026.12.08.11.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:31:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/3] seunshare: stop forwarding signals before reaping the sandbox
Date: Tue,  8 Dec 2026 14:31:40 -0500
Message-ID: <20261208193142.31302-1-stephen.smalley.work@gmail.com>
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

Reset SIGCHLD before forking and observe child exit before clearing
the forwarding target. Let the PID namespace handle descendant cleanup.

Reference: ANT-2026-AGBGZBPG
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/seunshare.c | 55 +++++++++++++++++++++++----------------------
 1 file changed, 28 insertions(+), 27 deletions(-)

diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 0fd4ff2c..bf56cc34 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -136,6 +136,11 @@ static int set_signal_handles(void)
 		return -1;
 	}
 
+	if (signal(SIGCHLD, SIG_DFL) == SIG_ERR) {
+		perror(_("Unable to set SIGCHLD handler"));
+		return -1;
+	}
+
 	return 0;
 }
 
@@ -151,6 +156,28 @@ static int set_signal_handles(void)
 			retval = -1;                       \
 	} while (0)
 
+static int wait_for_sandbox(void)
+{
+	pid_t pid = child;
+	siginfo_t info;
+	int rc, status;
+
+	/* Keep the process group reserved while forwarding signals. */
+	do {
+		rc = waitid(P_PID, pid, &info, WEXITED | WNOWAIT);
+	} while (rc < 0 && errno == EINTR);
+	child = 0;
+	if (rc < 0)
+		return -1;
+	do {
+		rc = waitpid(pid, &status, 0);
+	} while (rc < 0 && errno == EINTR);
+	if (rc < 0)
+		return -1;
+	status_to_retval(status, status);
+	return status;
+}
+
 /**
  * Spawn external command with dropped privileges. If @cwd_fd is not -1,
  * the command is run with that directory as its working directory.
@@ -1038,8 +1065,6 @@ int main(int argc, char **argv)
 		 * init (the sandboxed command) exits, the kernel SIGKILLs
 		 * every remaining descendant regardless of process group,
 		 * and does so before the parent's waitpid() can return.
-		 * This closes the setsid()/setpgid() escape the post-wait
-		 * SIGKILL sweep cannot cover.
 		 *
 		 * unshare(CLONE_NEWPID) affects subsequent children only,
 		 * so fork once more; this intermediate process is what the
@@ -1343,31 +1368,7 @@ childerr:
 	if (drop_caps() == -1)
 		goto err;
 
-	/* parent waits for child exit to do the cleanup */
-	waitpid(child, &status, 0);
-	status_to_retval(status, status);
-
-	/*
-	 * Make sure the child process group is gone before cleanup runs.
-	 * SIGKILL each iteration so a descendant that fork()s between our
-	 * signal and its own exit is caught on the next pass. Zombies keep
-	 * the pgid alive until init reaps them, so give this a bounded
-	 * budget; with the fd-based shred in sandbox(1), timing out here
-	 * only leaves a straggler alongside a race-free cleanup.
-	 *
-	 * With the PID namespace above, waitpid() returning implies the
-	 * namespace has been torn down and no sandbox descendant is
-	 * running, so this sweep breaks on the first iteration; kept as
-	 * a cheap safety belt.
-	 */
-	for (int i = 0; i < 400; i++) {
-		struct timespec ts = { .tv_sec = 0,
-				       .tv_nsec = 5 * 1000 * 1000 };
-
-		if (kill(-child, SIGKILL) < 0 && errno == ESRCH)
-			break;
-		nanosleep(&ts, NULL);
-	}
+	status = wait_for_sandbox();
 
 	if (execcon && kill_all)
 		fprintf(stderr,
-- 
2.56.1

