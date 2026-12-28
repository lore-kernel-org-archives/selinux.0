Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492066;
	b=Fx/J4LZrRpEigFIbdfOU20IVBU7X+T09A1D8mrEbefKrUyMPev0gzk019+ztelB5w2wh
	 I4qjJjOYztYWFKrqijkc3cUTkpgDlBMENk54+SrCdsWKCqURKlk0u5NTFtS/rr3u7kqX/
	 aFbn8aGQk3C/Dd38wMz6HTh1gQ3dy0oxBMcK4hrZrA0R3EuAbugyUXyhXEG7/WaQ2Mlhx
	 qrAePbR1hQIguj3q0wVRtmZWO6n8B0raAnQiyd4xe7CB1RUNy0Eh+dNxhR5v0NmweYdFC
	 O3H85oRngg1aBxsHiILzJaPRCzOYIRz7XaPLGiwTWQgqLShYsr1+ngw2mj0sa+/zr6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tGczhs7XxcXR74PfTx6Z86ZL7t/GQ3Hkl0Q7eYQAwDQ=;
	b=aryOrRo9xJJ0X8oojA+Q3Qd17e6B5XKOv7FhKhxZZMsp3a7b9ptPgLEBRO72veTe1m59
	 OcmHiF41c6GjWcR2xOEDxY6dvexRLq3qoyMBBXZ3suH4FQucIJpazalwLJ4kOT+40D0mP
	 L68bxWJ4EQYMBPIMWvA40RII70swDLjmHjUA7zmwGl2KY7/zauHx4CPRczDxDTXm4tBOL
	 NVQmuwq7IjS0oXGkflj4SC7hDcN0hrOuEhBZOQPVgrlyXkflkVUEnEIOctdGcT5Pzm4Ge
	 iztLmAFIdUUw/PC4sN+gGgvsEf8bZSp8ErDhHIBCSlXLLY9hFOhHSuodMGL9SX65yrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P+lOSj/z";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE339606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE339606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+lOSj/z
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9543c361cb3so691776285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492065; x=1799096865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGczhs7XxcXR74PfTx6Z86ZL7t/GQ3Hkl0Q7eYQAwDQ=;
        b=P+lOSj/zMcYF8ZKgJISo7ejYa/GKjPq2eyKLv3uJ0sR4DbYKn+tDCa1W+j8DL7GuAB
         oQgbQywcdxd8x22vEnAzxqQ11RoRgnq0iz/UBGFMrkOBC0eU1Xe1VMsOu7JY0d5ZzVca
         ZFR9/sXx7Lmz09++ihz/9lYgui0OvZIA4sG76pQrQw7x7u58Wv+nE96zJb9ZgwKaMsuJ
         ScM9f3u4eUGwn/r3OUdDSOA6vs2D995KXF3sdcdLC4mBciRUuQBFsBQV6Fxahgjz1gYt
         Us7PjMC7sxaw0ujASTrYxbeBU7odyLrHEO/stpawRJoI5e9PzawO186tctGmIfSyY9mg
         FQUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492065; x=1799096865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGczhs7XxcXR74PfTx6Z86ZL7t/GQ3Hkl0Q7eYQAwDQ=;
        b=kNWo4K8dSEgSmDz3iu2+Aw7zJrn2mtY+SMyO1ry36SMTRlgAirseC8tg7lo6li7jNQ
         8mRi+4C2c5+T701iHYghTJDzQcive+nsGQ3D3O8CLkOOB7wwmEAKTD8k0afuYJf+hpUy
         cU6g9y/GJBFMkQGsHxvxC/mOgrH4HPcgfVYlmqBxuh3PxGoW9JichdubwNA7lO9tIB8a
         Sxai3+ZQ/s+6z8Rgohu2Chdt/RXh3mcrfkZMKs7pZeLB4FxLxHEhFOw3bBNlCq+vknM5
         /T2sOfFg2nAsWt75J4pXHQdN8JCG37vglYtlfYdMHaqCpb39h1tljNAHtTsjXrovccFj
         OnUQ==
X-Gm-Message-State: AB4q+uHn82mwntAurFPieIxcTVtU3Hk0sD3jjd5cqrm8Zgigc/cMJLGw
	Hqla032LAtkLLhJWoq0J9L40Aa76KpNqnowhtFZY3Xnrqhb9+r4I5NdaHG9lTRvm
X-Gm-Gg: AZFdTZe6cDXIM9NCowxd6wBgL/hyPcIfEaW3JvUgjHpmtShzZN0EiIjAeIri0DNmepw
	CPZ3HW9r7i20kIfaofwZ1p3cfJQ1miRM7XbJ7R7WVnf6jnHutJrqxR4pSH2qCy2i8Wq2AZDkDKK
	iYGp9vq5jPKRcp2wfsyvRjCLcTiwO93eSG3k6UXfvZL/4VXkE7KrpWs8P9KBA3MBd/h4eqPicrT
	zJKvjhm1j1/sMVbpT+aSDA40lcUZtZIC8x6HDsjumxJ344pRPI8A9kJisaSft79mp39tlo75KCs
	h7ydqGyzKeHM1lBrBSy9riSuHjCE4JtvxvheTo7zxLVS6PcREyaCKc0b4/NYCSdDT3EDIHTn9RA
	hTEx54t6EZslsj4WO9bTmZuJIqUCo5FrVQgt9aQF/4dpXBqRoeUxXf5UzEUr5cMFYeI4Dl+HcMK
	rkzGEF/Bbl5+92JUadK4r0fzWyDlYn7MkkTIedvcm8PeEOJaQAOggSmqWlzrWjsUjIWJtKBDERe
	JFYi1EGgr6z/fTwobXkcf0CcSUma4uH7fryR09N10RX3wwZhqBXuHj+Kza5M9fYV9Idt2lFiWf1
	zjWyo46uToaDDvrWqmhiX2I5iVENIvVokzQGyOmoUu5qjfGlmAycQDXUBrKUnH0mshmzgUkSTlj
	b1PS+5X4X+dNOBXjdQ0LZDfWQjfxM4rn+hDLtzjkVZO35C/wjkid9fgrsoC34N+Dczo2qet1s81
	tmvg9VgL9DKIFUewFLMXYjeEI4s2EDSeduu7Z44drn6PDHHDOa4zCmGMGEP/QMU7zdO4dAxYPEP
	3fXaSpMVZoEXjT7bg==
X-Received: by 2002:a05:620a:690e:b0:94e:4830:40b3 with SMTP id af79cd13be357-9562cf91760mr3929551785a.66.1798492064768;
        Mon, 28 Dec 2026 13:07:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 059/423] mcstrans: close the oldest client when the client table is full
Date: Mon, 28 Dec 2026 16:00:10 -0500
Message-ID: <20261228210648.3758819-59-stephen.smalley.work@gmail.com>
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

mcstransd keeps a connection for as long as the client leaves it open.
Since commit 7bc1b61139e0 ("mcstrans: cap max clients") it holds at
most 8160 of them, and closes any further connection as soon as it has
accepted it.  A client that connects and never sends a request takes
one of these places until it goes away, so while 8160 such connections
are held, by one process or by several, no other program is answered.
libselinux takes the closed connection for a context that has no
translation and returns the context as it is: contexts are displayed
raw and a label such as SystemHigh is not converted, as if mcstransd
were not running.  Nobody gets an error, and the daemon logs nothing.
Before that commit, the same connections took the daemon to its limit
of open files, where accept() fails.

Clients are not expected to stay.  libselinux opens a connection for
each request and closes it after the reply.  When the table is full,
close the oldest client instead of the new one.  The table holds the
clients in the order in which they were accepted, and one connection is
accepted in each turn of the poll loop, which also answers the requests
that have arrived.  A client is therefore closed to make room only
after 8160 others were accepted behind it, however many places one
process holds.

The oldest client goes whether or not it has a request waiting.
Preferring a client without one would let a process that keeps a
request waiting on each of its connections have the newest client
closed, the one that has not sent its request yet.

A program that keeps an idle connection to send requests later may now
find it closed, and has to connect again.

The new test runs process_events() with a table of four clients; for
that, MAX_CLIENTS can be defined by whoever compiles mcstransd.c.

Not changed: an idle connection stays open without a time limit while
there is room, there is no limit per user, and connections are still
accepted one per turn, so a process that connects again and again
makes the others wait for their turn.

Reference: ANT-2026-B0I9Q1XP
Fixes: 7bc1b61139e0 ("mcstrans: cap max clients")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/src/mcstransd.c           |  17 ++-
 mcstrans/tests/.gitignore          |   1 +
 mcstrans/tests/Makefile            |   9 +-
 mcstrans/tests/test_client_table.c | 192 +++++++++++++++++++++++++++++
 4 files changed, 215 insertions(+), 4 deletions(-)
 create mode 100644 mcstrans/tests/test_client_table.c

diff --git a/mcstrans/src/mcstransd.c b/mcstrans/src/mcstransd.c
index 3db58a17c915..4bde3bbbf465 100644
--- a/mcstrans/src/mcstransd.c
+++ b/mcstrans/src/mcstransd.c
@@ -39,7 +39,9 @@
 #define RAW_CONTEXT_TO_COLOR 4
 #define MAX_DATA_BUF 4096
 #define MAX_DESCRIPTORS 8192
+#ifndef MAX_CLIENTS /* the tests set a small number */
 #define MAX_CLIENTS (MAX_DESCRIPTORS - 32)
+#endif
 
 #ifdef DEBUG
 //#define log_debug(fmt, ...) syslog(LOG_DEBUG, fmt, __VA_ARGS__)
@@ -321,9 +323,20 @@ static int process_events(struct pollfd **ufds, int *nfds)
 				}
 				last_accept_err = 0;
 
+				/*
+				 * A client is not expected to keep its
+				 * connection open. When the table is full,
+				 * make room instead of turning the new client
+				 * away: the clients follow the listening
+				 * socket in the order they were accepted, so
+				 * close the oldest one.
+				 */
 				if (*nfds > MAX_CLIENTS) {
-					close(connfd);
-					continue;
+					log_debug("Closing oldest fd (%d)\n",
+						  (*ufds)[1].fd);
+					close((*ufds)[1].fd);
+					(*ufds)[1].fd = -1;
+					adj_pollfds(ufds, nfds);
 				}
 
 				if (setsockopt(connfd, SOL_SOCKET, SO_RCVTIMEO,
diff --git a/mcstrans/tests/.gitignore b/mcstrans/tests/.gitignore
index 51fefda6fa2f..2c9cfccb05cf 100644
--- a/mcstrans/tests/.gitignore
+++ b/mcstrans/tests/.gitignore
@@ -1,3 +1,4 @@
 /test-color-range-error
 /test-include
 /test-read-back
+/test-client-table
diff --git a/mcstrans/tests/Makefile b/mcstrans/tests/Makefile
index 93693cc5e113..ced06d7b4097 100644
--- a/mcstrans/tests/Makefile
+++ b/mcstrans/tests/Makefile
@@ -13,10 +13,11 @@ ifeq ($(LIBSEPOLA),)
 endif
 
 .PHONY: test clean
-test: test-color-range-error test-include test-read-back
+test: test-color-range-error test-include test-read-back test-client-table
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-color-range-error
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-include
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-read-back
+	./test-client-table
 
 test-color-range-error: test_color_range_error.c ../src/mcscolor.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(COLOR_WRAPS)) -lselinux
@@ -27,5 +28,9 @@ test-include: test_include.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
 test-read-back: test_read_back.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
 
+# mcstransd.c is compiled as a part of test_client_table.c
+test-client-table: test_client_table.c ../src/mcstransd.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $< -lcap
+
 clean:
-	rm -f test-color-range-error test-include test-read-back
+	rm -f test-color-range-error test-include test-read-back test-client-table
diff --git a/mcstrans/tests/test_client_table.c b/mcstrans/tests/test_client_table.c
new file mode 100644
index 000000000000..d853e96f9bf4
--- /dev/null
+++ b/mcstrans/tests/test_client_table.c
@@ -0,0 +1,192 @@
+/*
+ * Runs process_events() of mcstransd the way process_connections() does, on
+ * a listening socket of its own and with a client table of four entries.
+ */
+#include <assert.h>
+
+#define MAX_CLIENTS 4
+
+int mcstransd_main(int argc, char *argv[]);
+#define main mcstransd_main
+#include "../src/mcstransd.c"
+#undef main
+
+#define RAW "u:r:t:s0"
+#define TRANS "u:r:t:Low"
+
+enum { IDLE, ANSWERED, DROPPED };
+
+static char root[] = "/tmp/mcstrans-clients-XXXXXX";
+static struct pollfd *table;
+static int ntable = 1;
+
+/* The daemon proper is not linked in. */
+int init_translations(void)
+{
+	return 0;
+}
+
+void finish_context_translations(void)
+{
+}
+
+int trans_context(const char *incon, char **rcon)
+{
+	assert(!strcmp(incon, RAW));
+	*rcon = strdup(TRANS);
+	return *rcon ? 0 : -1;
+}
+
+int untrans_context(const char *incon, char **rcon)
+{
+	(void)incon;
+	*rcon = NULL;
+	return -1;
+}
+
+int init_colors(void)
+{
+	return 0;
+}
+
+void finish_context_colors(void)
+{
+}
+
+int raw_color(const char *raw, char **color_str)
+{
+	(void)raw;
+	*color_str = NULL;
+	return -1;
+}
+
+static int client_connect(void)
+{
+	struct sockaddr_un addr = { .sun_family = AF_UNIX,
+				    .sun_path = "socket" };
+	int fd = socket(PF_UNIX, SOCK_STREAM, 0);
+
+	assert(fd >= 0);
+	assert(connect(fd, (struct sockaddr *)&addr, sizeof(addr)) == 0);
+	return fd;
+}
+
+/* What libselinux sends for selinux_raw_to_trans_context(). */
+static void client_request(int fd)
+{
+	uint32_t hdr[3] = { RAW_TO_TRANS_CONTEXT, sizeof(RAW), 1 };
+	struct iovec req[3] = { { hdr, sizeof(hdr) },
+				{ (char *)RAW, sizeof(RAW) },
+				{ (char *)"", 1 } };
+
+	assert(writev(fd, req, 3) == (ssize_t)(sizeof(hdr) + sizeof(RAW) + 1));
+}
+
+/* What the daemon has done with this client since the last call. */
+static int client_state(int fd)
+{
+	uint32_t hdr[3];
+	char data[sizeof(TRANS)];
+	struct iovec resp[2] = { { hdr, sizeof(hdr) }, { data, sizeof(data) } };
+	struct msghdr msg = { .msg_iov = resp, .msg_iovlen = 2 };
+	ssize_t count = recvmsg(fd, &msg, MSG_DONTWAIT);
+
+	if (count < 0 && errno == EAGAIN)
+		return IDLE;
+	if (count <= 0)
+		return DROPPED;
+	assert(count == (ssize_t)(sizeof(hdr) + sizeof(data)));
+	assert(hdr[0] == RAW_TO_TRANS_CONTEXT);
+	assert(hdr[1] == sizeof(TRANS) && hdr[2] == 0);
+	assert(!memcmp(data, TRANS, sizeof(TRANS)));
+	return ANSWERED;
+}
+
+/* One turn of the loop in process_connections(): at most one accept(). */
+static void daemon_turn(void)
+{
+	assert(poll(table, ntable, 0) >= 0);
+	assert(process_events(&table, &ntable) == 0);
+}
+
+int main(void)
+{
+	struct sockaddr_un addr = { .sun_family = AF_UNIX,
+				    .sun_path = "socket" };
+	static int clients[MAX_CLIENTS];
+	int i, newer, newest;
+
+	assert(mkdtemp(root));
+	assert(chdir(root) == 0);
+	sockfd = socket(PF_UNIX, SOCK_STREAM, 0);
+	assert(sockfd >= 0);
+	assert(bind(sockfd, (struct sockaddr *)&addr, sizeof(addr)) == 0);
+	assert(listen(sockfd, SOMAXCONN) == 0);
+
+	table = malloc(sizeof(struct pollfd));
+	assert(table);
+	table[0].fd = sockfd;
+	table[0].events = POLLIN | POLLPRI;
+	table[0].revents = 0;
+
+	/* Fill the table with clients that connect and send nothing. */
+	for (i = 0; i < MAX_CLIENTS; i++) {
+		clients[i] = client_connect();
+		daemon_turn();
+	}
+	assert(ntable == MAX_CLIENTS + 1);
+	for (i = 0; i < MAX_CLIENTS; i++)
+		assert(client_state(clients[i]) == IDLE);
+
+	/* One more client is answered; the oldest one has made room. */
+	newer = client_connect();
+	client_request(newer);
+	daemon_turn();
+	daemon_turn();
+	assert(client_state(newer) == ANSWERED);
+	assert(client_state(clients[0]) == DROPPED);
+	assert(client_state(clients[1]) == IDLE);
+	assert(ntable == MAX_CLIENTS + 1);
+
+	/* Nobody is dropped for a client that fits. */
+	close(newer);
+	daemon_turn();
+	assert(ntable == MAX_CLIENTS);
+	newer = client_connect();
+	daemon_turn();
+	assert(ntable == MAX_CLIENTS + 1);
+	assert(client_state(clients[1]) == IDLE);
+
+	/*
+	 * It is the oldest client that goes, whatever the clients are doing:
+	 * the last one that came in is still about to send its request, the
+	 * others have theirs waiting.
+	 */
+	for (i = 1; i < MAX_CLIENTS; i++)
+		client_request(clients[i]);
+	newest = client_connect();
+	daemon_turn();
+	assert(client_state(clients[1]) == DROPPED);
+	for (i = 2; i < MAX_CLIENTS; i++)
+		assert(client_state(clients[i]) == ANSWERED);
+	assert(client_state(newer) == IDLE);
+	client_request(newer);
+	client_request(newest);
+	daemon_turn();
+	assert(client_state(newer) == ANSWERED);
+	assert(client_state(newest) == ANSWERED);
+	assert(ntable == MAX_CLIENTS + 1);
+
+	for (i = 0; i < MAX_CLIENTS; i++)
+		close(clients[i]);
+	close(newer);
+	close(newest);
+	daemon_turn();
+	assert(ntable == 1);
+	free(table);
+	close(sockfd);
+	assert(unlink("socket") == 0);
+	assert(rmdir(root) == 0);
+	printf("PASS client table cases\n");
+	return 0;
+}
-- 
2.56.1

