Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969712;
	b=ZJZh97QtDfNn0rfvVCTfq74qPa+4L9/c78lWYnzmW/s46jUgVigHQq9Ie+SAqJ8wakT9
	 hnifz+0odoNGSI+4dbIu8qsMT3oKdsEi9nBI4OIprPvGbc/x9pzyejIrxI0w2NUu+Oo8M
	 xtcsO8tMkp3TJsaqC/4jfT9bFmTxJVc0eRoQe/lmDb6L3Az/fgrMbbxo/tYBCHGhy62Wp
	 ud3AnHvRf+DHoBVGxNRlfQhNBHZ8+v+qsy56YXYhAozrpLHAKjEAipQOIS4OB5w+bCldH
	 rzt4ximJ4XJtlWyZssMNcfuF0snwaU3sc6BOyJwRrzFRp6tjpNpcuu12uxUFC53Vbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
	b=2rhj7S1fcYd1k20CTOpRe5AYY2Pxo/0eKZ2fZX70iySSlkGp4WXcHVsXZGP3Ab9rzySz
	 4QaAM7zmIIFJbxp8hQwWKMHasBm3HESV+8oYPvwqKlx1kG0vBAGeMD/AtcO3kGtL08ayO
	 fuTe8U6RBc4LjP3X/Co21fRMF0zG5hu/5iS5V0iUTpR4i+779uSo7W+yypOhjKP1hFDvW
	 sny5zdpglCQ08RW0UF5ctyXaeI2UYgYXytI4Y/kqMERlxVViain14p16wOUe8+68bT0Ip
	 CiI9/mXCkd20ledqufbdsasBJUGSFsz0w2GEHTRomwtL1LbQl4tAU2i6osWgOcuXBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDKnMIKA;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B69606A69A
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 20:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B69606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDKnMIKA
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so1020397c88.0
        for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 12:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969711; x=1798574511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
        b=JDKnMIKAlfMOD+2GDpsWhGmGLcwfx4AywXuJP/hmCkptO7Ou6bQTXK3kUPd1VQSWr4
         aDesGZlqB9+tryo/+P5MepLTFtfLOD6wsanbBs8pRchhpGfS0X21k8CC4GXW/7CzCMX2
         cKVx/SK3Qp5dKh4SUa8JX1HShBHuhINZF25QADMGeKpofTR06eq4/djR/gucbJYkMU76
         pm/Ei6iWkUPQMmBhWgrQLMxBT72p7AnCrdHEzCy5VfYE+hz9nmdbaFWmnfGDI9opBegB
         Su+DiGUh7u4ARadtTSKPOI2LJ/uePMbdeJqSum62ysvZh9zHfFchrwdlVZbW0Il3PgmL
         7AGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969711; x=1798574511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
        b=UyPjwWx05bXeTdfDunepV9T1TZMFzM2ZTeJL/xJJXctr3TRU/q9/FVxP/yaoTfKqQx
         XElGA6c9CL6hVTDXlq4w1Ju2uOw4c5RSW2FFyfRYmBsf30++HR2+Tdt1hz1y1QJHFvMP
         7NUgj9+cY9+iHHKWhQzmUBvfHrZP/BUDVjxVBUKGswNHNCYTWpc8SXfkQCXfHBYjtJD5
         lYT+tjVNUdklhTxmirkLae0Dh7snccZSwLFEDiqdyIRYNUA1MBKUEjks0SnzsVJauIVe
         O3QVfk3UnMcLEO+WDamJHO/2jcxQfA3LLyIw4IyEwNOSWqLthsfUQmN37e0/FvCiSPWr
         bq1Q==
X-Forwarded-Encrypted: i=1; AL+hErEMPMalmecgA7eOK2elSzBcR0icJx5qrQpA3TY0S0TQLSXOnqpSx/5EF5CkxsqTf7uQnYZw75fX@vger.kernel.org
X-Gm-Message-State: AB4q+uEePO9YNlzET0P90pGUttWjzXd2WlWwgxd0EW8ouHtSRlQao2h8
	KuxnA0s7Rg1kztfjDYVG/8SxuJtQGdri4f5eKbz6CzGVtXaFQTmu/RF3
X-Gm-Gg: AZFdTZdRvm8RQOdLIlrzqnwGdsX/ak8651t6+IVH/sILDrIONM4JREyUsvQTrClI5rg
	GKHwe4nFTiNCToIuy9LPUe8eNHmkOfipAxs8FFvtVROd7IXkc/CAniiEongIU13aBJ4cg8gBfQq
	DnyL6b4A6sB+rSuKQZwdmiZrSUE1zIXfqgRZ+BTPTJZ1jWg9kIDRBlBuJVFK6w61mk1ILyyeZMJ
	bcqIfBn0HQab8sCHaKYzmIB2wB1VMtRCSYDpXJsfAos53wjgm23KRYqrrzOSzRndzqMbqAf/a3/
	STekyAYsX1RgUW0Mikn+Qetl6t0PZeaSFI1ftIk57+aj/0E/i44w7ZGm2Ls2sdmvlR55B6CcE93
	UyWb5aCdsbWL1JLoL6HIStGCEuBwKSQhK4sjUHS6OF/cLVWd0wgGRUE/fdGddIYHP/XQ0awVGRt
	Zike1kmkslzcZbbLNQOm/DBvOy8sq5br7ueeVY2my5GBFOBrofInoAlekqNONwqe64+QRBX9iJl
	JJoVPBUinfwat1qoxmFcEqSQ6bMbDDl1zTD3BezfI5kq1IpV9azZiUWeZ6plLrGYO2xGHNYfod1
	KwnKbrxRxSOqBSjLVDwY1xyu+sni/ezszpt2qD11uTmMPzCiDVNSMAcFNLGgAu0OcbhfM7MbLd4
	fZl1pnrsyBQKCuFzgjxxDqmm3n1QtARpLKq61r6F3J3KLRs4P5LQE/C1sOrdWDX/SNwE=
X-Received: by 2002:a05:701a:cbd5:10b0:199:e38c:29a0 with SMTP id a92af1059eb24-1c9b83721aamr2682045c88.31.1797969711133;
        Tue, 22 Dec 2026 12:01:51 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:50 -0800 (PST)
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
Subject: [RFC PATCH net-next 2/6] tcp_diag: factor the hash table walk into tcp_diag_dump_table()
Date: Tue, 22 Dec 2026 12:01:43 -0800
Message-ID: <20261222200147.131735-3-dave.seddon.ca@gmail.com>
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

Split the body of tcp_diag_dump() into a helper that takes the
inet_hashinfo to walk and reports whether it reached the end of the
table or stopped because the skb is full.

A later patch walks more than one established hash table in a single
dump and needs both. No functional change: a completed walk now records
the end of the table in cb->args[1] on every path, which the next call
already treated as "nothing left".

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/ipv4/tcp_diag.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 67a21b3cf910..4aa2020b8262 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -317,20 +317,22 @@ static void twsk_build_assert(void)
  */
 #define SKARR_SZ 16
 
-static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
-			  const struct inet_diag_req_v2 *r)
+/* Returns true when @hashinfo has been walked to the end, false when the
+ * skb filled up and the walk must resume from cb->args[].
+ */
+static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb,
+				const struct inet_diag_req_v2 *r,
+				struct inet_hashinfo *hashinfo)
 {
 	bool net_admin = netlink_net_capable(cb->skb, CAP_NET_ADMIN);
 	struct inet_diag_dump_data *cb_data = cb->data;
 	struct net *net = sock_net(skb->sk);
 	u32 idiag_states = r->idiag_states;
-	struct inet_hashinfo *hashinfo;
 	struct sock *sk_arr[SKARR_SZ];
 	int num_arr[SKARR_SZ];
 	int i, num, s_i, s_num;
 	struct sock *sk;
 
-	hashinfo = net->ipv4.tcp_death_row.hashinfo;
 	if (idiag_states & TCPF_SYN_RECV)
 		idiag_states |= TCPF_NEW_SYN_RECV;
 	s_i = cb->args[1];
@@ -542,7 +544,7 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			sock_gen_put(sk_arr[idx]);
 		}
 		if (res < 0)
-			break;
+			goto done;
 
 		cond_resched();
 
@@ -551,12 +553,22 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			goto next_chunk;
 		}
 	}
-
+out:
+	cb->args[1] = hashinfo->ehash_mask + 1;
+	cb->args[2] = 0;
+	return true;
 done:
 	cb->args[1] = i;
 	cb->args[2] = num;
-out:
-	;
+	return false;
+}
+
+static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
+			  const struct inet_diag_req_v2 *r)
+{
+	struct net *net = sock_net(skb->sk);
+
+	tcp_diag_dump_table(skb, cb, r, net->ipv4.tcp_death_row.hashinfo);
 }
 
 static struct sock *tcp_diag_find_one_icsk(struct net *net,
