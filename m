Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742539;
	b=jVijpkXKZYDbTWiDE36QHWLQLrr6ETVC0X1zTGc0Pm3I97OzNZjX1XKaGeyQ2wTeIoBF
	 mHxgKdJJhnKl48FtR+1zT/yiJpUdOthK48mqGtU3aJ9mnUierq99LrEF6+VD74o44eakq
	 WgKqTJMFapoOyBtuXWfYHDXiRnWbSqslSPHYgq1/0fbzutqLqcOxLwR5UbidEYHy68blE
	 EgNpMH5BtsbvRjBau7QlqaDWyapxkZ0NM3KirKI2ZV+gneI7fwrzQ6SOCjLd2QjR2KRqp
	 8l+t+Ke4045ZYjda12EYpdmj6c6Ake33vryjHlAfsMQIc/YOGcEhYBq0IQOdgNL+1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ylZFh6j0oLmBhqQgROTPnFLxwCSBzKq0Y3k4vbFEJDg=;
	b=vK7J5t1R+KUcY/0zhA/H5xg+nJp4SFPqUxtCZtQHMvoIvr8Ap8PqpWjgQvdJsd11ak8G
	 4NLlBEn+f9dECWREP+4XABcMsuVLEvZhLp1xlFDnhzJYWU6+RqIZcSCwJml7nLgNkL1GV
	 6dHHpdQRs/syTFbTdUlEhG9Hz8xwmdSICXuKvddBn382IZwBv0W8M1jGlx+742ZTJvR84
	 agEwc2U3JOTdBhYRw7k1ZhpmDZPBGB7YXibjnD7J3uHYx/A1T4PF5EbPrRsvhikL/RbaT
	 tkQ2qa7HjU474GZbAjiFy9Zn+wOjh1iD7zfTPObsEy86v3BmlsFLNBJukEX8wZeF7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhpwS0XF;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB68A606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB68A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhpwS0XF
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56226c4b58aso49324591cf.2
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742538; x=1799347338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylZFh6j0oLmBhqQgROTPnFLxwCSBzKq0Y3k4vbFEJDg=;
        b=QhpwS0XFeOHhHVqwL7Q99Ht+ukR3K6E9ujnyZtYu4rUeNbJwlIrP5YFJZHNJp4PrKm
         jrG++B0Hyk1iGRBnkMTZ/5V0Eef4ASWpUyT2X9Oaf8t4zu7en8PbdBMWc5l4awhFXHUw
         F4BFZAx6fTlhCKNa6dZhycMicO+JgiD38Rf/5P/jknDjtKchhNKgm+tJ3iElmoivFk+T
         TeAaYmA3gg3nMW7gGtoNu6UDY1XWWT+Gf/JYejeA1foujjuCrQJhold8hfQUQREnpcem
         MFn5n8v/q3qqwHv5msbxFjLqSdBfX4yeS2o/zuSaxBKkcL5oRK8Z7XZ4Ir3v7OOwzHS7
         ZXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742538; x=1799347338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylZFh6j0oLmBhqQgROTPnFLxwCSBzKq0Y3k4vbFEJDg=;
        b=1M4Yf9VBL5SmlbcPBbieUwjEyTUGlx/z7muTp1bj9hO74uNpcJ/aklt18YfAvk8DgF
         +9bSqtnuLK4uN5pf5dkto1o/KasY29VNs27arGH/1bel3ENPzLOsBkMASu8tk60TAvPL
         v4itgpKHUyWUXx36X5R7xK8pRZT3UgsieXndo7iPaUhXeYqjio1tVHLOxRAi5DWRstYd
         WaUdjpekKV5ZXFAwjWmCPdcjtH4Z9uJs7ocls4WD3xYL99/4J/3gyIS/OlTH8Yff7BE1
         vSnXq12WGTJphocTF/r9tjL5dl3uu3djoY8oNT6gRIWVaYUmWny23J1zuh244VyfVbqD
         6Xbw==
X-Gm-Message-State: AB4q+uHPUUfkVmpIWorLTJAOgG8SY2RMPpPlQyZ+ljGwUuvckbYKXyWC
	SHO0FV3Z6QZpIdI6j6yL13OD7UCwwUCRF7MZui7ZIsPLu/shOnrqo1Hvi2tWS7X4
X-Gm-Gg: AZFdTZcP7kIygQDYtQ/SMt/Re7n24MHcmAef3tBFWsH1e5fkt6INfji9pBjNUYHv7ND
	KoZbkmBN8tmtR1IgxjrBI/qYJGRtyIDuyS7OTvxl+po57FgZdWWByvh6Zd+NyWl+d+w9Hujt38j
	oQ4DH7eDXwu7DaglkGzOn5O48XDbM3oWo+nsnK73xvXE03izxp9ks+nHCSbY3i0fBvpLl10OrDX
	T1eahOZRXgqdPC7Oj4i8oyaq5tIF0GpOMf7rvaCJLQNoqxxTXcpKKNJo42PV5apfRziV9m0fxzI
	qVmDopxcZf3tIVoOfK5/k2xkgjSY/MAO68uEgsmrRs1RSpASlF3D0dTm3kjtWZhHPHEUJPh8toL
	5daSBfiB2TaIQwNIQVDwqCw/SjAulUEYFRJIfVw3ei31q+xrqF0wvTJLgr45JFYI5u3XpG8SVj7
	J+kxe12uR+qLbNNnyr79iLSMa2n2M2E3Z1zDsFfhXstB3GLgzMp/yUzLxYUKtHXeOM0EyorIy50
	jamVaQJoUQovZIc4Hda2dIfML9U08exs2XhyCMDQ56MFX4JUydIRm+1JjfzhdX6ivef7WceT127
	tN8vu2GVRKAI1UrxI0N056a33Q9uka2DHfWHwFWjBbXgg3W37Ez638A887Hdvkr0vnaJrZMAcxX
	VyFHQcIvR0ASXGPT7xcufKai8+6xOt29Jnu5JcoEP7tijuJry9EO7/VlwgAtobXVXV4+7Hgp24h
	UkCb6V/bjTo83BqNv2OPn7a7nfS9WwPZfSGO5IwDPSVHcZhfWPHyWX9W66LdFBSlvYBR1jWG76p
	qF6WkEvz88yFGEbpuM=
X-Received: by 2002:a05:622a:14ce:b0:560:6fd1:f76d with SMTP id d75a77b69052e-5608f42f180mr471105021cf.7.1798742537682;
        Thu, 31 Dec 2026 10:42:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm300041981cf.7.2026.12.31.10.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 5/5] libselinux/tests: hold the clock still in test-raw-context-to-color
Date: Thu, 31 Dec 2026 13:41:14 -0500
Message-ID: <20261231184115.536711-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
References: <20261231184115.536711-1-stephen.smalley.work@gmail.com>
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

The test asks for the colors of a context twice and expects the second
answer from the cache of the library: its stand-in for mcstransd
serves one request and exits.  Since commit 0e83b917085f the library
reuses an answer only during the second in which it got it, so when
the two calls fall into different seconds the second one goes to the
stand-in again, which is gone:

  test-raw-context-to-color: test_raw_context_to_color.c:131: void
  with_daemon(void): Assertion `selinux_raw_context_to_color(RAW,
  &out) == 0' failed.

Seen once in a run of the whole suite while other builds ran on the
host.  Of 6000 runs of the test, 24 at a time, 25 and then 42 failed.

Wrap clock_gettime(), as test-setrans-cache does, so that the library
sees one time for the whole test.  With that, none of 6000 runs under
the same load failed.

Fixes: 0e83b917085f ("libselinux: do not keep a translation of mcstransd for longer than a second")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/Makefile                    |  2 +-
 libselinux/tests/test_raw_context_to_color.c | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 551329bf6da9..6d76ae3c495b 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -336,7 +336,7 @@ test: test-restorecon-alt-rootpath
 
 test: test-raw-context-to-color
 test-raw-context-to-color: test_raw_context_to_color.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=access,--wrap=connect $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=access,--wrap=connect,--wrap=clock_gettime $(PCRE_LDLIBS) -ldl -pthread
 test-restorecon-alt-rootpath: test_restorecon_alt_rootpath.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ALT_ROOTPATH_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_raw_context_to_color.c b/libselinux/tests/test_raw_context_to_color.c
index 00e918079826..28e3aeb3d6fb 100644
--- a/libselinux/tests/test_raw_context_to_color.c
+++ b/libselinux/tests/test_raw_context_to_color.c
@@ -11,6 +11,7 @@
 #include <sys/socket.h>
 #include <sys/un.h>
 #include <sys/wait.h>
+#include <time.h>
 #include <unistd.h>
 #include <selinux/selinux.h>
 #include "setrans_internal.h"
@@ -28,6 +29,20 @@ int __real_connect(int fd, const struct sockaddr *addr, socklen_t len);
 
 int __wrap_access(const char *path, int mode);
 int __wrap_connect(int fd, const struct sockaddr *addr, socklen_t len);
+int __wrap_clock_gettime(clockid_t clk, struct timespec *ts);
+
+/*
+ * libselinux reuses an answer of mcstransd only during the second in which
+ * it got it: keep its clock still, or the second request for a context can
+ * come a second later and find that the stand-in has gone.
+ */
+int __wrap_clock_gettime(clockid_t clk, struct timespec *ts)
+{
+	assert(clk == CLOCK_MONOTONIC);
+	ts->tv_sec = 1000;
+	ts->tv_nsec = 0;
+	return 0;
+}
 
 /* Decide what libselinux finds when it first looks for the mcstransd socket. */
 int __wrap_access(const char *path, int mode)
-- 
2.56.1

