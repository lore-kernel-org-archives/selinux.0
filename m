Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677115;
	b=r9qZtRPxF6C68LsXp2Jb0B98PuZiId3bRhpwaNdshs0O4sbsVOim78sOhbXERM1pkndF
	 SIYu5zScCOECLE4fD4amX5C71/epg+8c4WHJ33Ehe33fky4gdS3yA0PFwdFog8RPe+tER
	 Pgr0DDr49oRl96B60WlOPwJ1ygTpXJ9xO/7F8tyE0yaK4vRh1RRtN10eIEihIRRRo2s+7
	 Q3KVE4/ktNXHjVfiloDnt1nGu0GiNULoGVI4RsBRdYmtRtfYNMaujk4O5J4t3t/frYZWL
	 smn56AFpDDpt7z5tj30Mk7yqKrawh0MmC3anBW8BJN+7CfZ9gvKguweUoiyxVSr4DTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677115;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MBVdLf2Y6hlaFrA0Z5RL8TydsxSmI7M5YNf312wp35k=;
	b=oWAuW61opNwUpzy/BTvjzx23ydHuIx+EcFIU+qj1alLiSSg/+bvLFYSfHKiinoetTVIF
	 fr/Js4ArlNHABU68M/RMMgE97I2osthl+vQMX7LS6yc4MqmWD5ta1zxBlzxHEZGWIpntB
	 MqUhN10aiPQ+pB2ytmE+2hLBgogPY5si1pmRbAwbP9GShVznr6cNgsCodznHLi+T57opt
	 KjMaKRttaMVeMWlSHlE6UQDCsslxQLe4RcmXx19cb1sx8h6yWbxHhL/T+7WhtGmNlaLso
	 YPrKya6sf1Y3t/2BuJnTo0UlGqyb++lTehVKRkXDOVpR2ULNQ0k9KioLZ7kPGSxySMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcnQ2cof;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3207606A333;
	Mon,  7 Dec 2026 20:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcnQ2cof
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443861F00A07;
	Mon,  7 Dec 2026 20:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677115;
	bh=MBVdLf2Y6hlaFrA0Z5RL8TydsxSmI7M5YNf312wp35k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mcnQ2cofF9oYsXP3lcowNAdPGV68aAh18zqSn/zz8K1lGnNBGIFDUh606lFZIP8ao
	 TPavDHrXBgvyk3053f/jEx5Lox/Nfi6hlu2WU61/vLa2IeFgiBqqR4mY4dp4UBRDJl
	 jMITvqgvmgktkxkSWNaAqMMSRv3juTKmkT8/enggNoAQO3lvWHeH0ZqXnnuMQWvIVt
	 ieM/xmhszJ92FH+GKsIn4cwT4TR6MpyfTh/veU1Qbax4b1J/H5kqro1VrXa/kr1rhP
	 lHM/nINPSL/zfnnisImccZ6mGV4WuVBZkwg9rpMUgacqkl2A1hVG6+5YqvT1RdBbK/
	 jYZtwoFCNZ0NA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:10 +0100
Subject: [PATCH RFC v2 05/21] perf: copy ioctl arguments without ctx->mutex
 held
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
Message-Id: <20261207-work-exec-update_lock-v2-5-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4760; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ILtx8Ao0mHA7iu6wg5zTrZA9ixigdT4sjEyfjuMk448=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3CdXQQhg3eWc1zU4SOyGZSd3oUi9uZSj3Io
 rdlp/ZeFLqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdwgAKCRCOsFbVPuyx
 LfHjD/4+iB3c0kP10Ym2pA3qpCNL8o4NvGrZDl/z0pYccvCP8BNiXG2pRw+A012F5N4jO8nEW8y
 DQMWlszPD2najbBoinwHifuwBvuBAcGTugCGgsqhE9GFV5d6wA9yB6lCarVQrJdXILKX92VkQzY
 hdCqApbwNqIZlfWbXsLh5uVRRySfSQ29GQSeHU06aajvnywITytxkbii+LVgbI5Tyx3TnTLWpFU
 xr0f4zn4zQ1tqBByA1CupO1IPtzzbMr+mw5UoFer9raqB1C5zAx5UDFCNuXEuUy6RrVqXfAjYa9
 rwlBHZkldpeteti4G9RwR0b4/II+FOfzTG+asbCl+rYkLcSzTfaViie6VM3orZOapZ/cOv+ZgHo
 kpGlGMX0dIktyFH4dKIPkAoDsslysvLpvfCn1Yb0m/O4AzYdHD4Fv9xkZJZMbBRz1WNPo7spQL/
 9yoAum09hf7Abqp9+oqBj0yKzqxHERlXsXludcr4/EEifRw6icqqmPq1KtlDw2A/6B5n2K+W9X3
 h6mA5722B1z1Sr6HXNxSVrN2AVvStD5ppX14ZYTJHiJaacgTh5o29Tl+wk6LgWn8ggyHGNFX4/v
 8jb3X+sgkwE9XKFcK1LUyxfzkW9Vv+r+IWeEM1JX3IWHVXX+4eKj5wMCMP7hJVUcmZS9qzCgfcB
 ZQ1VmHDJuzQHzyA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

perf_ioctl() calls _perf_ioctl() with the mutex of the event's context
held and a number of commands access userspace from there:

- PERF_EVENT_IOC_PERIOD copies the period from userspace.

- PERF_EVENT_IOC_ID copies the id to userspace.

- PERF_EVENT_IOC_QUERY_BPF copies the query from userspace and the ids
  of the programs back.

- PERF_EVENT_IOC_MODIFY_ATTRIBUTES copies the attributes from userspace.

This is the same problem as for read(). If one of them faults the mutex
is held for as long as the fault takes and an exec of the task the event
counts for hangs with exec_update_lock held:

  locks held by perf-ioctl/217:
   #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360
  locks held by exec-task/216:
   #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
   #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40
  locks held by stat-reader/218:
   #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0xc5/0x1280
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x13b/0x2870

Copy what comes from userspace before the mutex is taken and what goes
to userspace after it has been dropped.

PERF_EVENT_IOC_QUERY_BPF doesn't need the mutex. The programs of a
tracepoint are protected by bpf_event_mutex. So call
perf_event_query_prog_array() before the mutex is taken.

Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/events/core.c | 62 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 37 insertions(+), 25 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 68574a7ac68f..a44d00aa2b4b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6650,10 +6650,16 @@ static int __perf_event_set_bpf_prog(struct perf_event *event,
 				     struct bpf_prog *prog,
 				     u64 bpf_cookie);
 
+/*
+ * What perf_ioctl() gathers before it takes ctx->mutex and what it copies
+ * back once it dropped it.
+ */
 struct perf_ioctl_ctx {
 	unsigned int cmd;
 	unsigned long arg;
 	struct list_head filters;
+	u64 value;
+	struct perf_event_attr attr;
 };
 
 static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
@@ -6681,22 +6687,11 @@ static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
 		return _perf_event_refresh(event, arg);
 
 	case PERF_EVENT_IOC_PERIOD:
-	{
-		u64 value;
+		return _perf_event_period(event, ctx->value);
 
-		if (copy_from_user(&value, (u64 __user *)arg, sizeof(value)))
-			return -EFAULT;
-
-		return _perf_event_period(event, value);
-	}
 	case PERF_EVENT_IOC_ID:
-	{
-		u64 id = primary_event_id(event);
-
-		if (copy_to_user((void __user *)arg, &id, sizeof(id)))
-			return -EFAULT;
+		ctx->value = primary_event_id(event);
 		return 0;
-	}
 
 	case PERF_EVENT_IOC_SET_OUTPUT:
 	{
@@ -6745,19 +6740,9 @@ static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
 		return 0;
 	}
 
-	case PERF_EVENT_IOC_QUERY_BPF:
-		return perf_event_query_prog_array(event, (void __user *)arg);
-
-	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES: {
-		struct perf_event_attr new_attr;
-		int err = perf_copy_attr((struct perf_event_attr __user *)arg,
-					 &new_attr);
-
-		if (err)
-			return err;
+	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
+		return perf_event_modify_attr(event, &ctx->attr);
 
-		return perf_event_modify_attr(event,  &new_attr);
-	}
 	default:
 		return -ENOTTY;
 	}
@@ -6820,12 +6805,39 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 			return ret;
 	}
 
+	/*
+	 * A copy from or to userspace can sleep in a page fault. Don't hold
+	 * ctx->mutex for it.
+	 */
+	switch (cmd) {
+	case PERF_EVENT_IOC_PERIOD:
+		if (copy_from_user(&ic.value, (u64 __user *)arg,
+				   sizeof(ic.value)))
+			return -EFAULT;
+		break;
+
+	case PERF_EVENT_IOC_QUERY_BPF:
+		/* Looks at the tracepoint's programs under bpf_event_mutex. */
+		return perf_event_query_prog_array(event, (void __user *)arg);
+
+	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
+		ret = perf_copy_attr((struct perf_event_attr __user *)arg,
+				     &ic.attr);
+		if (ret)
+			return ret;
+		break;
+	}
+
 	ctx = perf_event_ctx_lock(event);
 	ret = _perf_ioctl(event, &ic);
 	perf_event_ctx_unlock(event, ctx);
 
 	free_filters_list(&ic.filters);
 
+	if (!ret && cmd == PERF_EVENT_IOC_ID &&
+	    copy_to_user((void __user *)arg, &ic.value, sizeof(ic.value)))
+		return -EFAULT;
+
 	return ret;
 }
 

-- 
2.53.0

