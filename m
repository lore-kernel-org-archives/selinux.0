Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492192;
	b=Mw55S1gP1Z/4pfOe9+EQl3ujPfHFyafcOG4/biyKbdFJeLQPnrhKLmFcBL3O4ZEwhUN8
	 OGVl+mYsC74CaGkLUOEwB15e8gZB/0ZclyXxc6zUFGJclrD3OK2X+F4E9IEKxMNhczntp
	 5B+3EYiNSSioxkaUuV2K1COAEQGo0SK3L7c0YmFNXD4m9T9qUgVAYXcGwpZF5D+XHHQ+u
	 G2Nqh37x9IoaejFD6/CXqRm8AxKNLXSwFbbcO184Q2N2q1F5HSAeHABpdgPI55htBEhNO
	 AIZ07HMvYcyQtYCVcyirA9kNn9zOSGxs8cYH+cuLX10u+3dPGNdwfNyoAEHtMLfW4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SLf0HfKYQAamVx4CD6FFb9FAf9yHf9wWx6/mTPeVvo0=;
	b=xtWkCjsYGl8wnBYG2bNePo7Qn/SKWyuBKfddaF58MjpfBOlqGzdSXouRNovIvqihnWvu
	 03WJgiDLk3rTOoZ5HyQTXXdImDFe7/94pMMWMJThZCc3Jl2tr+M54htoFjI/ic1ZwdYY1
	 /Krujv475g5bjlOuVrFP7F2XPzwM4mM2/p6PPVQOzTfFW9gG+cMIh+TKkk6oGMEeenEYn
	 5J9K4mSPM3lBfFS0150h9VIx9khOY8EN1JagjsBirhprUk0wewilGqkuvREX4LbLTnIb/
	 zgRpEkwwlzSB5tLqBg3+BsYZuWT+ulMtx7muW8huoEb91OgL8okabsd6ykm2G9HgY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwiThqYG;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E8B606A69A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E8B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwiThqYG
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c91e29ebaso753174185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492191; x=1799096991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLf0HfKYQAamVx4CD6FFb9FAf9yHf9wWx6/mTPeVvo0=;
        b=lwiThqYGWepGdGjfTmGClhPampo/SL15JHCaBBNOWQcjuSslrpvFlz8JLx8zgv4Xcv
         BoIexnE806vaCIUbXLOxfZSi2tzxF8oLv3cH1VnmdG1xepJzJ0Vg8MnabcE7ZyiioZ3r
         EVwZojM7KmG6LUG4jG0l5t8BitegjN06CqUE1mRiLQQG+NT3r5hb2W8N6mPjvolSKEjY
         GwIFeFLKt+iw9TaKbc4HMorq5OshgX25r5ZnHtHe2IkNhslP7VQ8UcWM3vBOf7ZhcWFK
         fl2WLgR+bP1IR+RKBDteLd6GWd0zVhWXB0JBhe6GE/M9OD/6uknH5YQbWgs0cl/WUzbU
         66jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492191; x=1799096991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SLf0HfKYQAamVx4CD6FFb9FAf9yHf9wWx6/mTPeVvo0=;
        b=ZLR89Xy9fP4111rR3C7ws19l9w8j2+zAPDNNX/d8YINCNu7GEdeBSAS5TC4FwUMozS
         9P/PbTImSw2a/quV4zF9s0oAgazdcjK2K9FRay3UoA5bz0GV+dNzdJ4EQ7IdbnHfLkEG
         u4bjVeL3YLnstNK+XaQnOjTsZZppilMqMyWgPHjqmhDlAb8rK2lt0pFAHoc5RM+5kBA/
         pwITviLmlbvRtp7fAfw8+IZ2f0JGkYIh6gEZkrtqglZ2zKOdlYB9yGQ4SoeqTH+ISTde
         UYm8Qs5TRrvEbyp/8eHIbWuu1e2LhCCFnQ4Rk3D9scuFQzUe4Ark5/PU20iD8f0OPBYC
         620A==
X-Gm-Message-State: AB4q+uFPcObDgfjQ5nhvAq286VW/1WYL8wWS4oB6936H+EJxA4ie6lPQ
	IqcVIUnE0AOpTLPIhoWMJjS42abAlsCrbZFkSBPvQ7RCRv9RgoridT8lMcHUwewX
X-Gm-Gg: AZFdTZcO4AcVR3xL4LoCGev4q4GhkJjDS3YfUcH9pR2TaNfQhgF3H2+3+fpePMskv3j
	tHXqsTOyEvDIn36KeuXu/r+XK9eqEvz6Kilm/MPX6bwjdyqeHvW5EM2xzhk0ien+yV10RKdryAy
	PoMNqCm3Kbrl9Sv/6RaRcEXGke1F8O4eZwQrNJHuHVnAbgQJsdcZl7R4h4H3QEnp7eYJPBpcJgj
	GOef1TlI3BzCct53K2xuIXGMCuAK3NsO69clQmwbsrC2UP0bPx1r1XnOpj2sg3san2GcQUtdjS7
	IGY7NwHki27dkQdRuZ4amUqnM80RZ4TqUP3OhfRxrOW1A6Wt/qGVJGLgYDy/cjpVAWUur+OT1j4
	4gOJ7rWJ1auYlxrcbSkLlsH6Pw6Jq7S22foWdPs/hbQVISvfTL8h5YsbscKsXNSxF4Cg6XPWoBQ
	cQICz4/v+e4FWETdItvqRBWtG5HxNsWPrZYozExAEJxP9XmDsUqYQeS6MmaaTqpzTVdzeGbMBnz
	KGHGcSr7TKMWqZepiQoYpDqxEgflp9N3j8xNIif/XwHdxx69NwobRX9e/mq5NVC4qmm7pLtiHdc
	R5sAwmH/n+VqymHd3ODy1S3nov9kvIVq9rlNG//s/KVo5QCC6XeEaduHCb8nyKWodZvwKxLZtYt
	qh0XvsWLlrIpk4c1Shr8kBK1XNf32pTSS337KQOSSUaSIThbFi19tH6tkMD8UxE1NXY88QBoaar
	pYc8xskHSMvn764acgnNq2+A+5AKqAE62qX3YabAH0spJrsawrgJSS2+MRuvYPXPjVy6EH
X-Received: by 2002:a05:620a:f10:b0:964:2580:4f3 with SMTP id af79cd13be357-96425800987mr771181285a.79.1798492190567;
        Mon, 28 Dec 2026 13:09:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 272/423] restorecond: reread the watch list of the user instance after a queue overflow
Date: Mon, 28 Dec 2026 16:03:43 -0500
Message-ID: <20261228210648.3758819-272-stephen.smalley.work@gmail.com>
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

All directories that restorecond watches share one queue of inotify
events. When the queue is full, the kernel drops events and queues one
with IN_Q_OVERFLOW in their place. The system daemon rereads its watch
list then, which relabels every file on it, but the event loop of the
user instance (-u) only looks at events with a name and passes that one
over. Another user who may create and rename files in one watched
directory, such as a group-writable ~/public_html, can keep the queue
full, and the files that the owner creates or moves in any watched
directory meanwhile keep the label they had.

Reread the watch list in the user instance as well.

Reference: ANT-2026-IJXB1C38
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/.gitignore                 |   1 +
 restorecond/Makefile                   |   8 +-
 restorecond/tests/test_user_overflow.c | 112 +++++++++++++++++++++++++
 restorecond/user.c                     |  17 +++-
 4 files changed, 134 insertions(+), 4 deletions(-)
 create mode 100644 restorecond/tests/test_user_overflow.c

diff --git a/restorecond/.gitignore b/restorecond/.gitignore
index 6e49ab0602a7..8682c7a57b02 100644
--- a/restorecond/.gitignore
+++ b/restorecond/.gitignore
@@ -1,5 +1,6 @@
 restorecond
 tests/test_watch_dots
+tests/test_user_overflow
 tests/test_user_stdin
 tests/test_log_escape
 tests/test_linked_home
diff --git a/restorecond/Makefile b/restorecond/Makefile
index 32508753f8bd..9a322a0680e3 100644
--- a/restorecond/Makefile
+++ b/restorecond/Makefile
@@ -57,11 +57,14 @@ relabel: install
 	/sbin/restorecon $(DESTDIR)$(SBINDIR)/restorecond 
 
 clean:
-	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_log_escape tests/test_linked_home tests/test_user_stdin tests/test_watch_openat2
+	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_user_overflow tests/test_log_escape tests/test_linked_home tests/test_user_stdin tests/test_watch_openat2
 
 tests/test_watch_dots: tests/test_watch_dots.c watch.c stringslist.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
 
+tests/test_user_overflow: tests/test_user_overflow.c user.c restorecond.h
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)
+
 tests/test_log_escape: tests/test_log_escape.c watch.c stringslist.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
 
@@ -74,8 +77,9 @@ tests/test_user_stdin: tests/test_user_stdin.c user.c restorecond.h
 tests/test_watch_openat2: tests/test_watch_openat2.c watch.o stringslist.o utmpwatcher.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< watch.o stringslist.o utmpwatcher.o $(LDLIBS)
 
-test: tests/test_watch_dots tests/test_log_escape tests/test_linked_home tests/test_user_stdin tests/test_watch_openat2
+test: tests/test_watch_dots tests/test_user_overflow tests/test_log_escape tests/test_linked_home tests/test_user_stdin tests/test_watch_openat2
 	./tests/test_watch_dots
+	./tests/test_user_overflow
 	./tests/test_log_escape
 	./tests/test_linked_home
 	./tests/test_user_stdin
diff --git a/restorecond/tests/test_user_overflow.c b/restorecond/tests/test_user_overflow.c
new file mode 100644
index 000000000000..ccbb6204a188
--- /dev/null
+++ b/restorecond/tests/test_user_overflow.c
@@ -0,0 +1,112 @@
+/*
+ * Check that the user instance of restorecond rereads its watch list when
+ * the kernel reports that it dropped events.
+ *
+ * All watched directories share one queue of events. When it is full, the
+ * kernel queues one event with IN_Q_OVERFLOW in place of the ones it drops,
+ * among them the events for files that restorecond is to relabel.
+ *
+ * user.c is compiled into the test. The events come from a pipe, and the
+ * functions of watch.c are replaced by ones that record their calls.
+ */
+#define _GNU_SOURCE
+#include <sys/inotify.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "../user.c"
+
+int debug_mode = 0;
+int run_as_user = 1;
+int master_wd = -1;
+const char *homedir = "/";
+volatile sig_atomic_t terminate = 0;
+
+static char calls[1024];
+
+void exitApp(const char *msg)
+{
+	perror(msg);
+	exit(2);
+}
+
+void read_config(int fd __attribute__((unused)), const char *watch_file)
+{
+	strcat(calls, "read_config ");
+	strcat(calls, watch_file);
+	strcat(calls, "\n");
+}
+
+int watch_list_find(int wd __attribute__((unused)), const char *file)
+{
+	strcat(calls, "watch_list_find ");
+	strcat(calls, file);
+	strcat(calls, "\n");
+	return 0;
+}
+
+int watch_list_isempty(void)
+{
+	return 0;
+}
+
+static int failures;
+
+static void check(const char *what, const char *expected)
+{
+	int ok = !strcmp(calls, expected);
+
+	printf("%s: %s\n", ok ? "ok" : "FAIL", what);
+	if (!ok) {
+		printf("calls:\n%sexpected:\n%s", calls, expected);
+		failures++;
+	}
+	calls[0] = '\0';
+}
+
+/* Queue an event as the kernel does, the name padded with NUL bytes. */
+static void queue(int fd, uint32_t mask, const char *name)
+{
+	char buf[sizeof(struct inotify_event) + 16] = { 0 };
+	struct inotify_event *event = (struct inotify_event *)buf;
+
+	event->wd = name ? 1 : -1;
+	event->mask = mask;
+	event->len = name ? 16 : 0;
+	if (name)
+		strcpy(event->name, name);
+	if (write(fd, buf, sizeof(*event) + event->len) < 0)
+		exitApp("write");
+}
+
+int main(void)
+{
+	static char watch_file[] = "the watch list";
+	GIOChannel *channel;
+	int fds[2];
+
+	if (pipe2(fds, O_NONBLOCK | O_CLOEXEC) < 0)
+		exitApp("pipe2");
+	channel = g_io_channel_unix_new(fds[0]);
+
+	queue(fds[1], IN_CREATE, "first");
+	queue(fds[1], IN_MOVED_TO, "second");
+	io_channel_callback(channel, G_IO_IN, watch_file);
+	check("the files of the events are looked up",
+	      "watch_list_find first\nwatch_list_find second\n");
+
+	queue(fds[1], IN_CREATE, "first");
+	queue(fds[1], IN_Q_OVERFLOW, NULL);
+	io_channel_callback(channel, G_IO_IN, watch_file);
+	check("the watch list is read again after an overflow",
+	      "watch_list_find first\nread_config the watch list\n");
+
+	io_channel_callback(channel, G_IO_IN, watch_file);
+	check("nothing is done without an event", "");
+
+	g_io_channel_unref(channel);
+	return failures ? 1 : 0;
+}
diff --git a/restorecond/user.c b/restorecond/user.c
index 30236784ed10..2c773bc7a7f1 100644
--- a/restorecond/user.c
+++ b/restorecond/user.c
@@ -106,8 +106,9 @@ static int dbus_server(GMainLoop *loop)
 #define BUF_LEN (1024 * (EVENT_SIZE + 16))
 
 static gboolean io_channel_callback(GIOChannel *source, GIOCondition condition,
-				    gpointer data __attribute__((__unused__)))
+				    gpointer data)
 {
+	const char *watch_file = data;
 	char buffer[BUF_LEN + 1];
 	ssize_t bytes_read;
 	ssize_t i = 0;
@@ -137,6 +138,18 @@ static gboolean io_channel_callback(GIOChannel *source, GIOCondition condition,
 				printf("wd=%d mask=%u cookie=%u len=%u\n",
 				       event->wd, event->mask, event->cookie,
 				       event->len);
+			if (event->mask & IN_Q_OVERFLOW) {
+				/*
+				 * The kernel dropped events, and any of them
+				 * may have been for a watched file. Reread the
+				 * watch list, as watch() does, which relabels
+				 * every file on it. The rest of the buffer was
+				 * queued before that scan.
+				 */
+				read_config(g_io_channel_unix_get_fd(source),
+					    watch_file);
+				break;
+			}
 			if (event->len)
 				watch_list_find(event->wd, event->name);
 
@@ -317,7 +330,7 @@ int server(int master_fd, const char *watch_file)
 		c, g_io_channel_get_flags(c) | G_IO_FLAG_NONBLOCK, NULL);
 
 	g_io_add_watch_full(c, G_PRIORITY_HIGH, G_IO_IN | G_IO_ERR | G_IO_HUP,
-			    io_channel_callback, NULL, NULL);
+			    io_channel_callback, (gpointer)watch_file, NULL);
 
 	/* Handle SIGTERM */
 	g_unix_signal_add_full(G_PRIORITY_DEFAULT, SIGTERM, sigterm_handler,
-- 
2.56.1

