Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561996;
	b=l5y9SN0a+2HHdEopk+QsoWo7qvOYb0gVy4Jtg6gx7SiLO8pHQSXVzVFcgaeAceIOoK50
	 VA3KwRCNBn9pYr0DQZEF22aOymk1S6djC1Y3kzVdofb0xI6z9+9sauxdQH8lrOA9bL5FK
	 yT0Y3g7h7gEIWSCC4E4LrWA66vuU0yOaRBqO1e3dIHKRZENbd3uZw2UTnYdwQyg/7YJap
	 WTlY5qYEErMoyt5NBPLEUzULshid18XSgcsX0wYk74/qXpl03eRnbO16Ya8GOKYF5+LPg
	 7XO7gQqmaP05BgdRIwk864/uJTx2kfeQlUARilnvSItuTc5RhnOvADh+hUu6cuEb6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
	b=NUbCnSUvwt3ZM8HRMAi9FfcH5/nitHaMbBRlTMe16ShTdlvAVX1tsDRaCD/mlE7Umt7H
	 E1CAcZ2lGH5hqR3vBhH0t4w5VlG+7bZ3lxPQlEnobScESoAfLS/Tck5crAMcWmk7jD4sG
	 A5eblhQakKWg+XYVTA9hC/BZPbS38+VqiphDhtGa0Slso+r9fLECb5YsOkyNsay7PXM9A
	 SrU0xdUCOs6GWBD3HowG3nVJoci8Uh4vhR9H6Q/fVuvIqRoF8AZJZ1JpueOQ8V5zQfNNS
	 14ePdceZXbUMwJkAQs70dJNuO88x0erTWpqGUogQro83E3Gc3V0X0r9LoIuTI/m9PeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocPci0jn;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2D9606A687
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2D9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocPci0jn
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so2723115a12.2
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561995; x=1799166795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
        b=ocPci0jnCKO46EixWYN3T4C3NV3OmFRr/kcV3y79oSOkwPyKS3RlprqoVWmLj6e5/k
         WlpFi5H8nMWFOfJqjgy6jJ5+PqzPjuVbHWL5zqv1ZLZbbMvy1WWfXyNqGdlE1IBX9VPd
         GcDoMDrx40AF4MmPmz/Ls7BqEkyxXN+UjJNrhz/8zJt39tkFAVZYiK36Ijmq1I5m37D3
         BhOScrOD52JEe6YM5b+lE58vd2t3tsjZv288rUUO1DhPD43i9oZhSdJl5+qW1TmxK10P
         P2PlglLgMZGbZbPDmxlQHCHvVPSOGIDpiJ22gWK+GDxZcT69nAOWpfBeOwDLD9piD8LF
         0mew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561995; x=1799166795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
        b=0Ip6lRAC4tqq006AHIzJEsX82ngeajA+Yg48o9fqZHByer1f1ClSv0DGgrDcGw51zp
         bM5A5bdoJmpqxUbi9ZG28jmHYC51akO1NwkzrD2yQC6Ql42Ul8KLXUHFtqtE4NQfotur
         2JAWNMI8mMf5WJ7J6/8OUeyMcUtIfqBqW3+kkldf2nx7r7t01qILjc5q//dFF0ln+O2Q
         p9NhQmoKc4mzwDbVbpQGMPf+BEUgOOJatEHYBvEhJPucxS6tbzOB881RwVsXqdg+7Pqf
         76KSEP8yAA9Z29qWYMRuoP5zpA+vsc5KXbwKiv+UfFk8/+ezp/LhOEsjr3azyg1y/Pdf
         5KSA==
X-Forwarded-Encrypted: i=1; AL+hErEUowHznaFwGOOPXeT4QKrKPoxjBIBFBQDaBxcbcNENykVYaQGVWdlU/f+NcqyEkPPt4RQakUrd@vger.kernel.org
X-Gm-Message-State: AB4q+uEz7GrsIK2mO+MAKlniU0TzJtTg2vRRdjGj+MsWA4O1wG46EVZq
	RsF/GcFBty/Y0GGc6HCNWO3psvJAT9zGe/TfT0nZNA5jrERKSmAhg21T
X-Gm-Gg: AZFdTZe9F92JvBOxIKDjUWEajlTAynBU8gaIiSNlzjDclmpPQhN2yoYrMRlVdEJW1RD
	2Hq32gqVARDSFDGgUVn7sdiec0SC1pqPBwGq0T9kZrC+HJ9zFJCioxxfy+7LaJzSKLo6t4qZyRR
	QTWCPIEL0hDG3FIBMWlIP/TzIewYFuzEqQLfyVRhp7GTOiYCOnYwFpG4yUnm7fim2rlJLVuUGhj
	gq1/H0LKNkMoMG7V/zXYSaAfMMFS4iCOYSD5h1zv0D2x0D3AhzELOQwJJay+70cy2A6dR+ESHgU
	PGXlhmAguYv7cBeA4rdYMNyWV1m5LjbVhUr7465S20bbROAJFN/NIIEM8PLc0fp4KSlCTGWdxtP
	osPpdMzJhDft9kO8ga66GiLTacIllnMZEqp1M83NbrdGrc61w2MbFkU9zTtjvsLJZTnnFeLnHSp
	vpJcsbS+RfyI4tysVG5nylwSggThizyJfQqddKTtBGNIW9byEIdppZiEzvIPiEq0I/Mf51Lc/Hb
	RXxr0xmrWpJ3WPw2HdjDPZjl+8ZTBPd9aiM3oDW7Bcn+k2dD7x7vQp1Mj0whRQ+NxI9FMKp1MxK
	iL4/mKpiIQi+y1mPcn+96Ljn34ydquPYBZ1LVn8R2t7x96HtnZF/36hpWkhFdpZNNEyPB7xN1gU
	McwBH2rUOtJXWMALnM+bjB4PLFWvsMj7d2yp8FFbP6ZD8Xf+UPjbz1vG0C5ebBA9fOdQQQpqg3y
	w=
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19249420a91.43.1798561994878;
        Tue, 29 Dec 2026 08:33:14 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:14 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] SUNRPC: Recognize the RPCSEC_GSSv3 auth_stat values in replies
Date: Wed, 30 Dec 2026 02:32:17 +1000
Message-ID: <20261229163222.2650404-10-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

RFC 7861 adds four auth_stat values with which a server refuses an
RPCSEC_GSS_CREATE. rpc_decode_header() takes them for an unparsable reply
and fails the call with -EIO. Fail it with -EACCES instead, and add a
tracepoint that shows which one the server sent.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 include/trace/events/sunrpc.h | 40 +++++++++++++++++++++++++++++++++++
 net/sunrpc/clnt.c             |  7 ++++++
 2 files changed, 47 insertions(+)

diff --git a/include/trace/events/sunrpc.h b/include/trace/events/sunrpc.h
index 5b5ad7778ca4..942acbeb8e4c 100644
--- a/include/trace/events/sunrpc.h
+++ b/include/trace/events/sunrpc.h
@@ -543,6 +543,46 @@ DEFINE_RPC_REPLY_EVENT(stale_creds);
 DEFINE_RPC_REPLY_EVENT(bad_creds);
 DEFINE_RPC_REPLY_EVENT(auth_tooweak);
 
+TRACE_DEFINE_ENUM(RPCSEC_GSS_INNER_CREDPROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_LABEL_PROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_PRIVILEGE_PROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_UNKNOWN_MESSAGE);
+
+TRACE_EVENT(rpc__gss3_refused,
+	TP_PROTO(
+		const struct rpc_task *task,
+		u32 auth_stat
+	),
+
+	TP_ARGS(task, auth_stat),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, task_id)
+		__field(unsigned int, client_id)
+		__field(u32, xid)
+		__field(u32, auth_stat)
+		__string(servername, task->tk_xprt->servername)
+	),
+
+	TP_fast_assign(
+		__entry->task_id = task->tk_pid;
+		__entry->client_id = task->tk_client->cl_clid;
+		__entry->xid = be32_to_cpu(task->tk_rqstp->rq_xid);
+		__entry->auth_stat = auth_stat;
+		__assign_str(servername);
+	),
+
+	TP_printk(SUNRPC_TRACE_TASK_SPECIFIER
+		  " server=%s xid=0x%08x auth_stat=%s",
+		__entry->task_id, __entry->client_id, __get_str(servername),
+		__entry->xid,
+		__print_symbolic(__entry->auth_stat,
+			{ RPCSEC_GSS_INNER_CREDPROBLEM,	"INNER_CREDPROBLEM" },
+			{ RPCSEC_GSS_LABEL_PROBLEM,	"LABEL_PROBLEM" },
+			{ RPCSEC_GSS_PRIVILEGE_PROBLEM,	"PRIVILEGE_PROBLEM" },
+			{ RPCSEC_GSS_UNKNOWN_MESSAGE,	"UNKNOWN_MESSAGE" }))
+);
+
 #define DEFINE_RPCB_ERROR_EVENT(name)					\
 	DEFINE_EVENT(rpc_reply_event, rpcb_##name##_err,		\
 			TP_PROTO(					\
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 2f076b4bfd54..ad0a0d03ca76 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2911,6 +2911,13 @@ rpc_decode_header(struct rpc_task *task, struct xdr_stream *xdr)
 		pr_warn("RPC: server %s requires stronger authentication.\n",
 			task->tk_xprt->servername);
 		break;
+	case rpcsec_gsserr_inner_credproblem:
+	case rpcsec_gsserr_label_problem:
+	case rpcsec_gsserr_privilege_problem:
+	case rpcsec_gsserr_unknown_message:
+		/* RPCSEC_GSSv3 refused an RPCSEC_GSS_CREATE (RFC 7861) */
+		trace_rpc__gss3_refused(task, be32_to_cpup(p - 1));
+		break;
 	default:
 		goto out_unparsable;
 	}
-- 
2.56.0

