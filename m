Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828025;
	b=2ZHrnC1cvqVP9kUnmcfxcK+j8s/nreIL523uY4J9ReORXQY+mHK8Bcgjofld9A9saEfn
	 5yMxPBr3YGjAhVXBYSdXyf2kcy6qGLI0pnLBqLVN5P+cmD2o0/CuL0ojEqSfVI0H6ST1V
	 7k0hDzpEICM+MZ0CHnFJcRT7PIx7p6lXAY66jQbAnV4HfotyjZ2wn0rNnbaIz7QgFxUro
	 Qbsz6t8HHWjm/Ce6WxyDZsP7jrJJ3zukjFOsCMqviYK+qpeh2l0cCCHhD7+DIqssz7qW6
	 ZY9nffWnHEgid1TMnN5mnNJgabYD7+vbnHIzUI6uDB7Uvy5SomLn8MfbXZBZ+0BInNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828025;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6KVD0cMIWR92CkXbNEihDBwgybSrScUQoCTKRJfQChc=;
	b=UqF0tX97tuISaHETMFdnaAk25elpR3HF6BTQWuD+C6lotgCkXivBnlBcQ7q/c9022HsW
	 wAgmyKAY2BeAIu2Ir++yMDLc2T0B5K2RsyNmGZ5hhnO9iCJ9dCfmkZ2Z61cJcW53in3Wt
	 c22dNQKIporXFSD2ax+Ip9QBrq1DU/i55H+XH4mX0nJnTGpY9MhEvlJlrFYTtExaJ41B/
	 /2uX4Out4Vh7UdOyg0g2otMCGoxZZi7QND7x8S49aPuLK6NDpg/YDFPSiAgWbhlSxVLnt
	 JTfLQcaLCWJ5Uh0qucV7T5PAytgiGoxX0Bs5VYqtmChswC/ciDrShCeeqh0UtW/MPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBV3Eb6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860CA606ABA6;
	Wed,  9 Dec 2026 14:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBV3Eb6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E3BF1F00A10;
	Wed,  9 Dec 2026 14:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828025;
	bh=6KVD0cMIWR92CkXbNEihDBwgybSrScUQoCTKRJfQChc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nBV3Eb6RIcRnh1AK0xsbozvbt1SnKoATQr3eeTDfiQLtzC94DO4z/PErihH31XYJo
	 qTcGkKwEZUqT2H3vd/m5QBp5UGZrHOrt+K8UGit8EuR/F6pBU8gkwcPJwMApoPIGFj
	 NR9lh4jt2ruupG4wZRS99TGc+cDuQkNBRwYrEKZnCdpqpnVD+qMCMuleZM97IbDvgz
	 YAnA3Gs/lLeY10vePPcW4kg5yXS3l897cpmlvIR9q9ngWuJh4DXyWcXNBLLeBJAU0m
	 CgC37ZiN0N3tUOiEi7zs9NOCPRTRcUhZekOD+cT+MSNk2lRP8nkQlw8JanJWv3YPwC
	 htJZtHGpx4QDQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:58 +0100
Subject: [PATCH RFC v3 15/26] tty: add no_tty_hangup() and no_tty_detach()
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-15-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=7211; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NJqvXBqdMhmBMJVeBk1RGuapnB5yAS4aJb+4UUXhJ4w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsrJNP3I78zRPBNyyqTVw8PNZCR6B7lUgi6Q
 vRVtQ8UPR2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrKwAKCRCOsFbVPuyx
 LfTPEACdDJPUrQ1cg/9eBG5imtPiF1FZ3YKiORyIHutSWUy3cBTxoj8wNfkR3ReOlYFZWBNsaOk
 lj42IkHyepRiuTyr8nvFlMg2Zlm8RpIScbEKCNuO0DCGzxKPTmUNr476H8BGFTsMQTsxSq0yJsI
 Xtdf65Zz/euDl9m0J8Ab+z0Kl1nvGkO/rEISKI7UZZ7GAGVnbVOdWsAIcWMEn9aeAo2t4tPJq8z
 HZNJLOFyooVtbjSYXdjad4SwDDw8vCFFtwhCuO/eeI5c6TEurbNCoxgAZzK5OdxANZZ75H+YMZx
 fnqBMoky+vF65+hhaOJ1cT1JgM5xOTpStsiAxMUtmLrA58u12SgrS5jgi8VlfQ1DP4WWn6lBK6V
 tBfOLJiW/2bnp3r0kEeM8lR6gHVcHLzeXZcwcKw/uEUbeO+YcvNUTbzhyQztJj5i28LwAmDnM+u
 vF5Jaew3P10dxTm32M1hvA98bMNBeTyCkKvMplb4c8llp8yhQ4OV1xcPgCkjUrDBtySd64njkOX
 8V4IuK01FTTU25mTPoCLXxCvz9/aZxJVbCACx71zu1hyUfdDsakkqMgoHj+xDWm+3tXBF70ZX1g
 WYHMclqq5uliwxFYFDtjw9xdZAJvFtYtPwdc407VqWauiTbp6IaRPnEVukXAD7bgbO8eFoGGkOJ
 s6WVHKuXE/mDtJA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

SELinux and AppArmor take the controlling terminal away from a task
that execs into a context that may not use it. They call no_tty() for
that with exec_update_lock held. For a session leader no_tty() sends
SIGHUP and SIGCONT to the foreground process group and then takes
tty_lock() to detach the terminal from the session.

tty_lock() is a mutex that tty_release() holds across the close method
of the driver. And tty_port_close_start() waits in there for the output
to drain, for up to 30 seconds by default. So everyone who needs the
exec_update_lock of that task waits for that as well.

The signals have to be sent where they are sent now. The task itself may
be in the foreground process group and its SIGHUP has to meet the signal
handlers that exec has just reset. But the terminal can be detached once
exec_update_lock has been dropped.

So allow to do no_tty() in two steps. no_tty_hangup() sends the signals
and doesn't sleep. no_tty_detach() detaches the terminal. A task that
isn't a session leader loses its terminal in the first step as that
doesn't need tty_lock(). no_tty_hangup() returns whether the second step
is needed.

Split disassociate_ctty() into the two halves for that. No functional
changes for the callers of no_tty() and disassociate_ctty().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 drivers/tty/tty_jobctrl.c | 121 +++++++++++++++++++++++++++++++++++-----------
 include/linux/tty.h       |   6 +++
 2 files changed, 99 insertions(+), 28 deletions(-)

diff --git a/drivers/tty/tty_jobctrl.c b/drivers/tty/tty_jobctrl.c
index 37929fb56174..642bfe02417b 100644
--- a/drivers/tty/tty_jobctrl.c
+++ b/drivers/tty/tty_jobctrl.c
@@ -238,37 +238,15 @@ int tty_signal_session_leader(struct tty_struct *tty, int exit_session)
 	return refs;
 }
 
-/**
- *	disassociate_ctty	-	disconnect controlling tty
- *	@on_exit: true if exiting so need to "hang up" the session
- *
- *	This function is typically called only by the session leader, when
- *	it wants to disassociate itself from its controlling tty.
- *
- *	It performs the following functions:
- *	(1)  Sends a SIGHUP and SIGCONT to the foreground process group
- *	(2)  Clears the tty from being controlling the session
- *	(3)  Clears the controlling tty for all processes in the
- *		session group.
- *
- *	The argument on_exit is set to 1 if called when a process is
- *	exiting; it is 0 if called by the ioctl TIOCNOTTY.
- *
- *	Locking:
- *		BTM is taken for hysterical raisons, and held when
- *		  called from no_tty().
- *		  tty_mutex is taken to protect tty
- *		  ->siglock is taken to protect ->signal/->sighand
- *		  tasklist_lock is taken to walk process list for sessions
- *		    ->siglock is taken to protect ->signal/->sighand
+/*
+ * The first half of disassociate_ctty(): hang up the foreground process
+ * group of the controlling tty. Doesn't sleep unless @on_exit is set.
+ * Returns false if there's nothing left to detach.
  */
-void disassociate_ctty(int on_exit)
+static bool ctty_hangup(int on_exit)
 {
 	struct tty_struct *tty;
 
-	if (!current->signal->leader)
-		return;
-
 	tty = get_current_tty();
 	if (tty) {
 		if (on_exit && tty->driver->type != TTY_DRIVER_TYPE_PTY) {
@@ -297,9 +275,21 @@ void disassociate_ctty(int on_exit)
 			kill_pgrp(old_pgrp, SIGCONT, on_exit);
 			put_pid(old_pgrp);
 		}
-		return;
+		return false;
 	}
 
+	return true;
+}
+
+/*
+ * The second half of disassociate_ctty(): the tty stops being the
+ * controlling tty of the session and of its tasks. Takes tty_lock() and so
+ * may sleep.
+ */
+static void ctty_detach(void)
+{
+	struct tty_struct *tty;
+
 	tty = get_current_tty();
 	if (tty) {
 		unsigned long flags;
@@ -331,6 +321,39 @@ void disassociate_ctty(int on_exit)
 	read_unlock(&tasklist_lock);
 }
 
+/**
+ *	disassociate_ctty	-	disconnect controlling tty
+ *	@on_exit: true if exiting so need to "hang up" the session
+ *
+ *	This function is typically called only by the session leader, when
+ *	it wants to disassociate itself from its controlling tty.
+ *
+ *	It performs the following functions:
+ *	(1)  Sends a SIGHUP and SIGCONT to the foreground process group
+ *	(2)  Clears the tty from being controlling the session
+ *	(3)  Clears the controlling tty for all processes in the
+ *		session group.
+ *
+ *	The argument on_exit is set to 1 if called when a process is
+ *	exiting; it is 0 if called by the ioctl TIOCNOTTY.
+ *
+ *	Locking:
+ *		BTM is taken for hysterical raisons, and held when
+ *		  called from no_tty().
+ *		  tty_mutex is taken to protect tty
+ *		  ->siglock is taken to protect ->signal/->sighand
+ *		  tasklist_lock is taken to walk process list for sessions
+ *		    ->siglock is taken to protect ->signal/->sighand
+ */
+void disassociate_ctty(int on_exit)
+{
+	if (!current->signal->leader)
+		return;
+
+	if (ctty_hangup(on_exit))
+		ctty_detach();
+}
+
 /*
  *
  *	no_tty	- Ensure the current process does not have a controlling tty
@@ -348,6 +371,48 @@ void no_tty(void)
 	proc_clear_tty(tsk);
 }
 
+/**
+ *	no_tty_hangup	-	first step of no_tty() for a caller that can't sleep
+ *
+ *	A task that isn't a session leader loses its controlling tty right
+ *	away. A session leader only sends SIGHUP and SIGCONT to the foreground
+ *	process group. The tty stays the controlling tty of the session until
+ *	the caller calls no_tty_detach(). That has to happen before the task
+ *	returns to userspace.
+ *
+ *	no_tty_hangup() followed by no_tty_detach() is no_tty().
+ *
+ *	Locking: doesn't sleep.
+ *
+ *	Return: true if no_tty_detach() has to be called.
+ */
+bool no_tty_hangup(void)
+{
+	struct task_struct *tsk = current;
+
+	if (!tsk->signal->leader) {
+		proc_clear_tty(tsk);
+		return false;
+	}
+
+	ctty_hangup(0);
+	return true;
+}
+
+/**
+ *	no_tty_detach	-	second step of no_tty()
+ *
+ *	Finish what no_tty_hangup() started for a session leader: the tty
+ *	stops being the controlling tty of the session and of all its tasks.
+ *
+ *	Locking: takes tty_lock() and so may sleep.
+ */
+void no_tty_detach(void)
+{
+	ctty_detach();
+	proc_clear_tty(current);
+}
+
 /**
  *	tiocsctty	-	set controlling tty
  *	@tty: tty structure
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 833bb7b97ceb..6cb68185c0df 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -344,6 +344,8 @@ void disassociate_ctty(int priv);
 dev_t tty_devnum(struct tty_struct *tty);
 void proc_clear_tty(struct task_struct *p);
 struct tty_struct *get_current_tty(void);
+bool no_tty_hangup(void);
+void no_tty_detach(void);
 /* tty_io.c */
 int __init tty_init(void);
 const char *tty_name(const struct tty_struct *tty);
@@ -366,6 +368,10 @@ static inline void proc_clear_tty(struct task_struct *p)
 { }
 static inline struct tty_struct *get_current_tty(void)
 { return NULL; }
+static inline bool no_tty_hangup(void)
+{ return false; }
+static inline void no_tty_detach(void)
+{ }
 /* tty_io.c */
 static inline int __init tty_init(void)
 { return 0; }

-- 
2.53.0

