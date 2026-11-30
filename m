Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057700;
	b=ZGtq6rbo2jAJos/Oy5Wdg1OsA+tpNv+wyjCxSJ7mv6lfkdLW/QMKohdGOQGOkU3i2WnI
	 jQf5JH3v0YC8Fu4X/U7118uPfa+K10cts1VMD2a8PhcH/vxxYhtCgzfceiNMXs9FYW/xl
	 L8KgOoo+RjLtHd60gi12UZzzF3rvZwDFfjEYlIXJFNPXmLHvO21inLshXxVTzLfkG6QJZ
	 5rBjvQ0MGmvhAu0XLoKTCgrnJTIpP+jj++VMkcmH0HGAvf68oOqzlu8xAGec0U/Q3a9/2
	 mhGpCJjN44PJn6YAirtRKE7h0ZyieFwpNyFOZeDr/ROMx58SOvOVbx3SF4gIP9uYgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
	b=B9NulImjEm6wrwpjb50bA2yRXGAfwWm00qXASeIngh8vggWfdNxfik+XbxpEYJouYStN
	 s7nYxO45LC9irsSq79mOiioYUhPyL+C+uKYwUi1u+4XETg6ACUFqmCcM7s1PhxtGOqBlt
	 tSA0p7m7QN8j3MtLwjEJux7QtTFaWDHLklLm0TTublJW2o8vkGTAxcklrR83jVhyaboeM
	 Byte7q3Ze7hg8Y+9NJ2QbaIkMZYZx+JC2V9nJvkJ7AQUCuCJcrPXKC6wvC61iyY25EGmS
	 Lr5GRcBe2CXH2czGbfWEc52FyDPiP3NnGrCZsZ4CBcfxVg5TZ02FWOpB8Wln3sQoJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3PYRzqS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FFF606A320
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 16:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FFF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3PYRzqS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8342754f8f.0
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 08:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057699; x=1796662499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
        b=r3PYRzqS2MsX3e6Q4vm/qX3qeRmVKg1e4MP1QjhJE05MHIZ3ZE+MKW6CZ0I2rY2vHi
         sSgpdyiShbOIP1gKctLFaKMdpBKdcuNTLXM2sdj5x1mTpEqLOgdmW57tEoBNR7aLTvII
         KiWobS59tEohPi0tG0QzN6p24cRTioyUYYcCytn2RrhR7KFPbryNuBmhsh+2kmrokZCQ
         mH1Qnjeyl4FfPbfizjaT2JyfkA5jrISiEuLPLqQCSjmYluGhLUZj7OrbiL/oYromtezL
         5D7qNfCr5pGYkMOT6wVSGF8Re/MqpIRupvJdX18M0b+R3C2FIxMXrboAFc0NZwvDIuOQ
         5bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057699; x=1796662499;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwxjCfXAvqHW2MA4RDiXNFkO6W5fXg68t9vh6IV+ZYs=;
        b=qifHngquoBtJHdKNy7Ou5wFklTROP8IxyxqhH6RayxJvF221Db/8YvGYMd5jb5cf5Q
         OrzR1AiG5Qmdt/RqRWVjEXbpkPENxoglLTJ1ucciII8011jbc51JiDVVh7bgrZ9apof0
         kJG43t1etEYzM75+MYQv/DjuFIyx6rVpGg6fHL+Bm4qk6ohttkwUYybNVO2Yu6+DluFI
         f3nDOPwP0fLYdHIVgbrgPCm/VgaCHrlYM7o1Rb61ibHtMHLepywZFUoDyfQwcbL9hHDF
         ECNje4PoxJMEpqQhd7nLE+d3iDjga/659Nah2h5d9mnLYY7BK/ET3TJGKHJroDv2ziXE
         iJBw==
X-Forwarded-Encrypted: i=1; AL+hErECE7fQWxa7T2MkfBa14QktlLdoFO2r6pPT84gLiIfUsoqTRC1X41JT8ISqIeZ4wIvbvyQmaXY3@vger.kernel.org
X-Gm-Message-State: APuU4Z8b2LIoaFs3FldlFq8vaobwrl9kONGA6WU3v3AQMldxPaYtC3Jd
	n6fPPx1/adJIHAiG23D2XTtQjKDFnxgCqygCw9OE1V7P04hjjzvK7w6hzCI6o0lP
X-Gm-Gg: AZFdTZeEhjozXqKQ0TO2uT2QjtGqViG68tmVr92MvPiXGw00UNpmMIsiJ1OjLJ4XZbZ
	5CdM/pP/1/gAABkrvZP+FxnrV6V40V4nw6Kb3PNzrcgE8AGgL1xV9n9D1MXqNh0mYekdho8NU//
	ZeJRXz8vZkNUjD3UgPhEoO/ddGHR57XdniD3CZtHGSR/d7TFtDbLgKqKdHxDHZqbbcTl8/sXBJd
	UlBtzeknRGlYXTElWzTL4gfndd/t5MmUkR3MUSERLwfWIL9Hka+XlMr8UUkvxyaLyas79+Bi26Y
	qBFhjWOtQY5TKF2WldkSaQH4ogULmep9TS+rWXnEKB3wypWEjsa0WD3B3+nme60039jtI0Q17lE
	CZqiu1cSiNiEIu/JHNL8dbN7bHSnk99xlwGtkAtU8OuJQJTxWe+c2Mgk67jkCOg8IEswfnBfXWz
	Zpx1PbPyWLdqqZZAX41qzVM0KagnRQMfsgudFSC1n+F/XMTSWduahjNkg6tJu6z7uoOCSHuPoNO
	o+I5hvixHSTjAStBPeb7Ii42y1dkYqZkaP7p+tTsbfKzTxrxi9CVLTioIhwrtVdDZ5magaJVyYO
	J8o9VreXzBPNt9riex+iomVMcn/I56rDqDYvBNgwF70=
X-Received: by 2002:a05:6000:47d4:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4abb400ae31mr43472459f8f.38.1796057698409;
        Mon, 30 Nov 2026 08:54:58 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm66190095f8f.44.2026.11.30.08.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:54:57 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	selinux@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	James Morris <jmorris@namei.org>,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org
Subject: [PATCH] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Mon, 30 Nov 2026 23:54:22 +0700
Message-ID: <20261130165425.79011-1-petrvaganoff@gmail.com>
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

During fuzz testing, the following issue was discovered:

BUG: KMSAN: uninit-value in netlbl_conn_setattr+0x3cc/0x5d0
 net/netlabel/netlabel_kapi.c:1144
 netlbl_conn_setattr+0x3cc/0x5d0 net/netlabel/netlabel_kapi.c:1144
 selinux_netlbl_socket_connect_helper security/selinux/netlabel.c:569 [inline]
 selinux_netlbl_socket_connect_locked security/selinux/netlabel.c:597 [inline]
 selinux_netlbl_socket_connect+0x23b/0x320 security/selinux/netlabel.c:615
 selinux_socket_connect+0xe8/0x140 security/selinux/hooks.c:5052
 security_socket_connect+0x83/0x130 security/security.c:4708
 __sys_connect_file net/socket.c:2049 [inline]
 __sys_connect+0x19f/0x270 net/socket.c:2066
 __x64_sys_connect+0x3e/0x50 net/socket.c:2072

Local variable address created at:
 __sys_connect+0x94/0x270 net/socket.c:2061

selinux_socket_connect_helper() does not validate addrlen against
sizeof(struct sockaddr_in) for UDP and RAW sockets, unlike TCP/SCTP.
A short connect(2) with addrlen=2 causes netlbl_conn_setattr() to read
uninitialized sin_addr from the kernel stack.

Add an addrlen validation switch before the TCP/SCTP block to ensure
sin_addr and sin6_addr are reachable before netlbl accesses them.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
 security/selinux/hooks.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..f8854bfa62ce 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -5290,6 +5290,17 @@ static int selinux_socket_connect_helper(struct sock *sk,
 	if (address->sa_family == AF_UNSPEC)
 		return 0;
 
+	switch (address->sa_family) {
+	case AF_INET:
+		if (addrlen < sizeof(struct sockaddr_in))
+			return -EINVAL;
+		break;
+	case AF_INET6:
+		if (addrlen < SIN6_LEN_RFC2133)
+			return -EINVAL;
+		break;
+	}
+
 	/*
 	 * If a TCP or SCTP socket, check name_connect permission
 	 * for the port.
-- 
2.56.1
