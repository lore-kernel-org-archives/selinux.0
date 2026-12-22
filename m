Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969713;
	b=lK7+u4HsX9SnyBABUkiHVRXO0PB3bCz6vY7yOgYg2/OYG8k2PszZof5ecQ1x4egYfuE3
	 d69KvqLTk5q4sX8XLohhI1zeSMmYjb6eUZcKxUJW6EYifR1dhS2uClpwu38BYyiEkm8TM
	 dCBLLYX0WlE/UkINtggSangevmElnj8Z3BJBa1qK5/CtqNH9ipEwcy9J6wu3WGXI+H5Vm
	 m760Dzdgv0iPT9XSSINCM1FzgBj+N5NFyH2uQrkHih2O58ci6KB+BeDg+73O7ypziFqkB
	 MEoXMbX/a4auyPmqdS7qlyU22kGXxZdQlKYfZCMirLY/RpnNOB+Mej3cax7THkxQ0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
	b=x9daWu642jGcTLBdxI9qFC0x+12u8ahGZ14K4F7uGzB6x/IkEoq7Iome71Twir78IEt9
	 SmAFAbwY+Y58PLQDHK0vBHB1DymHkKf9E/tFllIIL3Gb2IWVHeeNQyUxmd3gxvTaBchxx
	 J42ul45Yde0bULFJ0i2Rp1QC/Wt5+2KitygbPmJrZ3lbKQU6zdBjbMnR2q7wfJ5DHMTbV
	 1+ICC/5pSD9i6+cswMwt6mr0s+ormwpP8/MNTilkEw2B2ja1cpmvwOtPJBn33yO9fNN0e
	 wbZOC+fauWK+FhaQwRrMC+chnK0DPF7Q+RSA/vawzYGvmx/1CIcKLAght7hKGw9emyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1ScSxWS;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F31F606A6AF
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 20:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F31F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1ScSxWS
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso2112781eec.0
        for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 12:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969712; x=1798574512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
        b=e1ScSxWS6Znj7cr1a79kOhx9jdYJd4AqWB9wNmDPIEXIkOEkbHmEnyBfeL7a90Wwub
         cYgbVUgK/M8hF09EIob9oFVXRFhQ47lTnjYIdccNbssR3V0Q1gEStDbUHJXUsRDwfmvR
         uJSjvNAIDlUy/KVOI2AzHXd36soAxBF/3yAuOhqYs83RinkXoTz1v/7T+dWvXGtFugwj
         cTniBm5V1P91QNzj4QAKFd6GyVNxf7PJhLt5nxgrRld0ZgnWv1dGFwUPvYYxAgtkm/S/
         ZltkOvK8KD6j3Sl0fYKH+ebHXiEfihk8J6ZBzVO8GgPoqQ99PnUN07i+j+p0xA0kLJx1
         pTCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969712; x=1798574512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
        b=G+Ak4me5qDJROGeGi9U1djUFODHhz3+pxVomnO7FAz/p9JLX+FoICkuuIv5OgzYm+f
         vaI0uBi+Qr66sRD3lrri6pxjhVSR5+k7M3XnAZxyGbFcF0bO4hXn8mG89gSgzOgpfsTG
         l1Ug1tMg5l/EZyLxS1uskB9VmPhWq/38ABBW3bCSSU21saYcXuih0ygycRI4FpOe8rG7
         PyQOMmHKgU8u3TCS5ws4miRed+ao1e4T4VeINI5PfzFd1thdR4g2D6cTkY7ToC1CX3dv
         XbExOQp0Zwb7rIZwP5CggucPzelJ6i2nMcHrQk1PbMF76CZAB71wVLe73o5Tr072YIJj
         CjwQ==
X-Forwarded-Encrypted: i=1; AL+hErFZWMuBC4FBRjmxXkbtzCyU/bDPg7YE+ogpiYJDf4Ardl6+lQ6ZwdQfF2ox6ctUHeqAszfw+XZl@vger.kernel.org
X-Gm-Message-State: AB4q+uFW6SkTnoOWAs8+sLnrUL+BpfJmuh23pfpLT4j+00EqCi0hHWzB
	WucW9RHwm7aroP8erNvoakElgdcc/9I/LOf7PSRQ3/qBx9N3yDRpNKAR
X-Gm-Gg: AZFdTZd7ts6WFs7OBFE6X2zudbNEC6a7Gghinh2aM9xRm0haNdyAC5N4IQJSTxKMAPk
	uNb2EdOLlU0MLhYmi7Pd9ev0NEEwwWZD3WRf8as/h5FDin+DwfCoEy5SrVD3kB+pMChupu20YCO
	r5QmwfzWS43GVdg2Z/0Q9ibfZzXvO50P68UT1cBndZbXQ3u83JGLk0z0GV8ltQtlBW/GAq/vD5z
	FlQKJ4nLSEksQDYQycspa7+2U+Yp0veruVxVr+IT6JKLG8sF8m3BB79YBIh+4l9BER0vAcGpSKe
	OFYg/njmfsUMExJkitulc7a429xxkdo5kxsp8qsBN7Wt+YcSgrAjoYCWyfr/HjMl2Ean+GgdRP2
	h/2a7uPZV5Q0pT4P/eqghERAYAWnu3fGLE7rwudznn2jLxonVpM97UFNqosZ5C5lCGFr4N37BVW
	1r1iPmqjsVxZmeJ4Mx/fH1jg4MU9WoOocznfbaiEduOpeCZlIKOPs4P5hdwuGLVg6OpfynZg5ks
	a9hoRluG3lOt3AgDXlLoq7DQBiJGAsS4B4N7XoH3MsGfeB/JinCYW06DXQVz4hQxp0ebjVGgkSG
	hI6RwAroZnbuGXfaV/WoUNSaz55lhfZQrEG8eLVqSUOsDtiiP66NN80JDZwRzbxf4lKGSlym2aC
	b6Vh9/9UMXza/uDn+N1d1tdXlVMKvABLSm42SxeA7DPGZ71oOU4KxsnsbPy66z0daRtE=
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr4485927eec.27.1797969712160;
        Tue, 22 Dec 2026 12:01:52 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:51 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 3/6] inet_diag: add INET_DIAG_NETNS_COOKIE
Date: Tue, 22 Dec 2026 12:01:44 -0800
Message-ID: <20261222200147.131735-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

Add an attribute carrying the network namespace cookie of the reported
socket, and emit it from the full, timewait and request socket fill
paths when the dump state asks for it.

Nothing sets all_netns yet, so no reply changes. The value comes from
the dump state rather than from the socket: a later patch reports
sockets from namespaces the dump holds no reference on, and reads the
cookie while the hash bucket lock still pins the socket in the table.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 include/linux/inet_diag.h      |  5 +++++
 include/uapi/linux/inet_diag.h |  1 +
 net/ipv4/inet_diag.c           | 19 +++++++++++++++++++
 net/ipv4/tcp_diag.c            | 10 ++++++++++
 4 files changed, 35 insertions(+)

diff --git a/include/linux/inet_diag.h b/include/linux/inet_diag.h
index 704fd415c2b4..ce9acfa5a4a4 100644
--- a/include/linux/inet_diag.h
+++ b/include/linux/inet_diag.h
@@ -43,8 +43,13 @@ struct inet_diag_dump_data {
 	bool cgroup_needed;	/* INET_DIAG_BC_CGROUP_COND present. */
 #endif
 	bool userlocks_needed;	/* INET_DIAG_BC_AUTO present. */
+	bool all_netns;		/* Dump spans network namespaces. */
+	u64 cur_cookie;		/* netns cookie of the socket being filled. */
 };
 
+int inet_diag_put_netns_cookie(struct sk_buff *skb,
+			       const struct netlink_callback *cb);
+
 struct inet_connection_sock;
 int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 		      struct sk_buff *skb, struct netlink_callback *cb,
diff --git a/include/uapi/linux/inet_diag.h b/include/uapi/linux/inet_diag.h
index 21f0d735fbae..0902e15bb363 100644
--- a/include/uapi/linux/inet_diag.h
+++ b/include/uapi/linux/inet_diag.h
@@ -170,6 +170,7 @@ enum {
 	INET_DIAG_SK_BPF_STORAGES,
 	INET_DIAG_CGROUP_ID,
 	INET_DIAG_SOCKOPT,
+	INET_DIAG_NETNS_COOKIE,	/* u64, in SOCK_DIAG_BY_FAMILY_ALL_NETNS replies */
 	__INET_DIAG_MAX,
 };
 
diff --git a/net/ipv4/inet_diag.c b/net/ipv4/inet_diag.c
index 34b77aa87d0a..4119283480e5 100644
--- a/net/ipv4/inet_diag.c
+++ b/net/ipv4/inet_diag.c
@@ -206,6 +206,22 @@ static int inet_diag_get_protocol(const struct inet_diag_req_v2 *req,
 
 #define MAX_DUMP_ALLOC_SIZE (KMALLOC_MAX_SIZE - SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
 
+/* The dump captured the cookie while it could still reach the socket's netns;
+ * the socket may have outlived it by the time the record is filled.
+ */
+int inet_diag_put_netns_cookie(struct sk_buff *skb,
+			       const struct netlink_callback *cb)
+{
+	const struct inet_diag_dump_data *cb_data = cb->data;
+
+	if (!cb_data->all_netns)
+		return 0;
+
+	return nla_put_u64_64bit(skb, INET_DIAG_NETNS_COOKIE,
+				 cb_data->cur_cookie, INET_DIAG_PAD);
+}
+EXPORT_SYMBOL_GPL(inet_diag_put_netns_cookie);
+
 int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 		      struct sk_buff *skb, struct netlink_callback *cb,
 		      const struct inet_diag_req_v2 *req,
@@ -250,6 +266,9 @@ int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 				     net_admin))
 		goto errout;
 
+	if (inet_diag_put_netns_cookie(skb, cb))
+		goto errout;
+
 	if (ext & (1 << (INET_DIAG_MEMINFO - 1))) {
 		struct inet_diag_meminfo minfo = {
 			.idiag_rmem = sk_rmem_alloc_get(sk),
diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 4aa2020b8262..a9317eded2e0 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -226,6 +226,11 @@ static int tcp_twsk_diag_fill(struct sock *sk,
 		return -EMSGSIZE;
 	}
 
+	if (inet_diag_put_netns_cookie(skb, cb)) {
+		nlmsg_cancel(skb, nlh);
+		return -EMSGSIZE;
+	}
+
 	nlmsg_end(skb, nlh);
 	return 0;
 }
@@ -266,6 +271,11 @@ static int tcp_req_diag_fill(struct sock *sk, struct sk_buff *skb,
 		return -EMSGSIZE;
 	}
 
+	if (inet_diag_put_netns_cookie(skb, cb)) {
+		nlmsg_cancel(skb, nlh);
+		return -EMSGSIZE;
+	}
+
 	nlmsg_end(skb, nlh);
 	return 0;
 }
