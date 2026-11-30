Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061115;
	b=u9hi4GBOb+6NOx1eUkBuiQb9eSISSPGE5q7HtPiyYRSZ3n0yTU51pG5nGVK23QcQHP/G
	 rvI6vq77uKANIcH/KSVUse7fZhDu6dS8ayMPIU/kuaML8u6YV+0QtYHUDnsV70ACsjNrz
	 /E1ELCALg17k8mOiD7hTYAfGHmIH8dOIpFiNxXrOcof/hqRwUV3bSXNGdN8kKjo+Bn145
	 PmJs2LWJrSwQIjmUdEO4rcN6CCnEuA6OURQ1w5w+eT1AVmCnhvujKIOR/ni94sayL9sDp
	 15LNYB7eDZ/OD8Gmq02aNlgx/XAVlKk/Y3SsJst8pB32gxl0gKuBZ4eo4aCRvVaSwuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
	b=D3E98oTWliGzatr5N/a9jWHIfDO7CtWZaTM4vh5pLTvhs7JIBN0jAEBjxr0nPsBJ9FvX
	 anuOzTPNxMhR7lrM9HBCmZpouIQ85IEjyhfZs48PgrqMhVwkitvpStq3UlByd33Gn7LNZ
	 8MGv2e0sab8IVUH4WwSDAbwN+UnZDx/bhB0jPWkFLagWoyKRUZ2BOg/dHaWoasDGUEn9u
	 OabMtTUthNpBluybz7nXA1lb/9+NsztKk7iYFQ01OogbspMDUu3oSw/C8mZQJXaenCTLk
	 kqdAQNWsh8wniDZeiFm0yfvUbw6MxWgSiNxMwrumkzvMIbdxaIlIXM6F8gZHZwmcyzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwxcmBiT;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D91606A31C
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 17:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D91606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwxcmBiT
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6886008f8f.2
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 09:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061113; x=1796665913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
        b=vwxcmBiTPm6Ww5kSaURF+RrXP89a50hAKZt5evUpvSmYjyyWUCWq588MsAdsjwpeSM
         SjQVyf30MymOz91bMyhIMG5exL8bG8gi8T8CqrY+yenaois2XkZtQJvlW+mbJ3fZClH1
         IvYza7UygTYD41jenqBXElnCuFUn0oHVWqBoDnTJUjochox5fHX4Pm360mn/WQ6Ng17K
         o2LTfLNOyafFq9Ba4YMvaUxxkRgtVAM6uo1xeO3uwKRPtqmMg97QRlROPRMWqSyxcYMl
         4A2Ia03qu7tzKv5G+1UJS8UrRrujoJX1IRQ4y1Ug+qbcSHygu/ftT1Q8kXOl+f17VqD2
         eLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061113; x=1796665913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Cbp1fur11PrrzQ1OFD3XU48yX2sIKLIDnA7P5SonAA=;
        b=jVDeFrO/IFyQZCz0Tf9dEcDvsY13YvC3JJueyZ87OzgxiOyfejvT8FrToLOiDMO6gP
         JpXiC4GLLQf18s9sv+vP9cVOMSMkscTU8LksnrnWzeJMgKL0sMvVWyBu/fY3xVIlY2bP
         gYB0MWLRwXsLarvbr92PCYfQB+ANeimFdZoloTzbV5TDlyNObaWPJgPnWS3IU/VthdLm
         B+JfPgMSgc4zW+tRmPEmpzR9E0ZM8ft0cNuT+8MowCjgqzn3BXO7iUn8e9EmekDRaobo
         7TUpscYZh3e0YeI6/Kp4y1j/bwYG6p1C3vW83su5ukecggHaEZoJ2XJ2qCRuPnCeBGkF
         2O/w==
X-Forwarded-Encrypted: i=1; AL+hErFgrinlBLBtiV078GcfnIM4YCqkKqFzChXWYy+1lA0dHFYRdG1J024BnlNQu3V4IMYHQ4JogxIV@vger.kernel.org
X-Gm-Message-State: APuU4Z/ctm8CCRSFM3POyFMHVfU37QGJbuciFS77zKf9efH1UkWsLXXH
	XV/kxtU/U8IX+cB6ly9wnFj+V7Am2ucnlSTwncjNhdaB7EGM+S19aPTX
X-Gm-Gg: AZFdTZfo9uNDBGeVNYMIceImfqA5GmfiJtX7A/1gNlb9aodcpPvae5/RP+Zwg78Jvk0
	5YTEbdgpmNbd/tb74Jopsg871YWJrXNXB1Q5HQD0XuFJb8GH+Itfu5JpijpftUE0jzy65v6YuTS
	KYAjIeNObmbN7WaNuAzwnh290JhLtpBCWNNr9JHWWS+ekxxnMgeTCVBpEesluDK6LZ/YF0H0B1V
	3lbAbvNPkhHvbkPXwOp1A307cgkfDRb1SUdFb11b374/HV0Mr3TlsMU9fUqWr4OOMveK/ldb6p1
	O32I5ALiZJJ/ZM1IuozdKEaQVyTtyvu4eJIoR1b2Pw3ysXsuwjHDw+pVeAf+nDhL7eCTvEDOocg
	dhXb88CkYwKy+LK4pQfQJH4dFatBTI4nHkvQDjOyhYIEvjiCl5cj/R7GeR63ymJCY+knDN+pQyS
	4ivcPXQQJ0qkxMGQLhzaQo4IUixAuIbDpfBQKTRUTpR79UzyOzQKpXTCJ9/qZSCCPbeWlbHeIzX
	9rUwKxVzPIM+FWAtLTrvtqWXd+SQepMCU+aVc/o52rcFitIgYZQ2pAWYYEmlyf4N4X/3cI4F7Xx
	ePzWP7hDa1vkey1UP7tgrA==
X-Received: by 2002:a05:6000:4904:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4abb3c37a2dmr64871061f8f.11.1796061113302;
        Mon, 30 Nov 2026 09:51:53 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30030387f8f.57.2026.11.30.09.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:51:52 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	selinux@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	James Morris <jmorris@namei.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Tue,  1 Dec 2026 00:51:09 +0700
Message-ID: <20261130175134.88024-1-petrvaganoff@gmail.com>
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

Add addrlen validation for AF_INET and AF_INET6 before the TCP/SCTP
block, folding in the existing AF_UNSPEC early return. Drop the
now-redundant checks from inside the TCP/SCTP block.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
v2: remove redundant addrlen checks from the TCP/SCTP block (now dead
    code after the unconditional check above); consolidate AF_UNSPEC
    early return into the new switch. Suggested by Sashiko AI review.

Link to v1: https://lore.kernel.org/all/20261130165425.79011-1-petrvaganoff@gmail.com/

 security/selinux/hooks.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..9affbbdf557c 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -5284,11 +5284,21 @@ static int selinux_socket_connect_helper(struct sock *sk,
 	if (addrlen < offsetofend(struct sockaddr, sa_family))
 		return -EINVAL;
 
-	/* connect(AF_UNSPEC) has special handling, as it is a documented
-	 * way to disconnect the socket
-	 */
-	if (address->sa_family == AF_UNSPEC)
+	switch (address->sa_family) {
+	case AF_UNSPEC:
+		/* connect(AF_UNSPEC) has special handling, as it is a documented
+		 * way to disconnect the socket
+		 */
 		return 0;
+	case AF_INET:
+		if (addrlen < sizeof(struct sockaddr_in))
+			return -EINVAL;
+		break;
+	case AF_INET6:
+		if (addrlen < SIN6_LEN_RFC2133)
+			return -EINVAL;
+		break;
+	}
 
 	/*
 	 * If a TCP or SCTP socket, check name_connect permission
@@ -5311,14 +5321,10 @@ static int selinux_socket_connect_helper(struct sock *sk,
 		switch (address->sa_family) {
 		case AF_INET:
 			addr4 = (struct sockaddr_in *)address;
-			if (addrlen < sizeof(struct sockaddr_in))
-				return -EINVAL;
 			snum = ntohs(addr4->sin_port);
 			break;
 		case AF_INET6:
 			addr6 = (struct sockaddr_in6 *)address;
-			if (addrlen < SIN6_LEN_RFC2133)
-				return -EINVAL;
 			snum = ntohs(addr6->sin6_port);
 			break;
 		default:
-- 
2.56.1
