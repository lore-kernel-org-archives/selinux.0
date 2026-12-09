Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827991;
	b=bD/rJ+IofYIyxIx0XQRP3cskgieeuxgWEtkEdi7p/FCBu80SlPq1Y1yqRw6bjdE7BIR7
	 CnpDqed1OezlMn96WZmZXHrtlrnK16BnJE5EXN/zmnuHtA/HjjhZ36kOt7FGZbx7hhwSU
	 V3yP0yKNEtZZxU6RoV08pnjj315ybj4x9RvBPAJbPmxDWg+AWmyBwrnvEqx7hd94p3VVa
	 h07bgDywNNFqN5YZ5j6+Af/gSjSsqf9gBUP/n8IpSDnMJWwEw/rfPJfteIhodCNdKI9oO
	 IiDe3YTUIDbZ3OczqsbhlBAOUjExMYCkoBwEWWqbCZkoatRJNRCyidlz/GrU483a5qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827991;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gQFTDlU1m2AU+vU1kheM09MCRej7LoUWokzqpTSdDXo=;
	b=VzRkaDs21KXEf4hQS7VlaSJcfuuZSStgkdEixWhdD8KVNh8vr61PYlnYQ5jxavhrMwgE
	 uvVUpLYM2BqwMVhH765kzJOcf79cHFt/D2ewxHX+rzpPw9WUskEJSHXunnIa2FXbC/be+
	 axb5mYtHdwcPS+vhkp7cPhDuXbWLaddkte07TFR9oTyvIUnQEFSMw6VIRqBF7UUXWh+YH
	 8XuU/VNhMKt6EO+KV70fpNGVl4jLmDo5RhmrICU7CcbkuX1eKQOj1Kju3cQZf91DAhmMB
	 T0kFDirA2tI6r5OW4hSZGe1tJzw+4M78ErlLR8b/+0L7ogroYJ4YJqGnarsRYDMpX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Giqs4APg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A17606A699;
	Wed,  9 Dec 2026 14:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Giqs4APg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1000C1F00A1B;
	Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827991;
	bh=gQFTDlU1m2AU+vU1kheM09MCRej7LoUWokzqpTSdDXo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Giqs4APgcXR4XIU1hvaC7RQIhcP9x44DjTMxhuIf4WHz5U1dITaBYRWHlfmKQuU41
	 OeQ+ehDNKZyEr8DA+vuY2pLniy6IOn1aHe7wwu+oazJ8/5L3yjCQNBvVOTTOTeAUYf
	 iyqKtzri7Uq7WKfFpck/O/bFifuakRIiIz4UvwBPZPsEJiC81PG1PZJt4Wz4f4mLks
	 5d6LTp8B3JHX+MhaIL4/dqrbOuJSn7xO1E+H06WY7eUFPy6tqPkbWr2+1vqE0MPu71
	 k/uEBqmkCsWgO8YnjTt9hbMohaR1T9z314yS6q9Lqcucr8sPYI5lyL4ythnWRnwDwJ
	 Z3EDMFmwD8cZQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:48 +0100
Subject: [PATCH RFC v3 05/26] perf: copy ioctl arguments without ctx->mutex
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
Message-Id: <20261209-work-exec-update_lock-v3-5-c581732d7247@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4760; i=brauner@kernel.org;
 h=from:subject:message-id; bh=s9AUn9ZMsPhVy4Zli/JVtrTfjnci8XUq5U+zQsMgKWE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsaeZ0hFxHdvsf6oI8SvGFzThiZeFwBhGdcs
 NGCvNuGXz+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrGgAKCRCOsFbVPuyx
 LY9aD/992T34V/d/zEXKe864wMeSxSFJjv3EC3nEXbWIYRh2UMVO1xoQ9ykYZV+DZR9DxJltUVJ
 45+E259YMW+7ZNivHbvnsyVoiELU5SJ1tC4FZRa0dZPz6sm1U9V9HrxN+P4e9i06tRcWti43TXw
 zFInwQCFWY7desd4sRNNR1flu0McDjA2b7VB84Q1nU10KIhjrrT54AZx013ac+uMSGaIUKIxeCP
 RMu7CNrYRVe1vNv14xesLvf8bEdw+/497hyoRis3esJhC5xNNPNaccP9BAlLqDbui3dKsFxMaBl
 CvMMELHGtnHvTOvFUBJUGtfl70iDr33QVIMG+xSR0vxhRGCBDXC3SpEl7X0QuozHEENRR4IMl8e
 sHh2AuHmxL4xoRAISP1NzXrv7vou9Bl0o8Hxkvv54/CzsWMJD7eNWlusFKje+YXPPpv3CrShxe/
 TB3kE9ZWw0/detaiX4pUeZkgIZaTleTGH9qdU3DE8OS6Edr1ePuyXo6PqxVRrjzNiTmkuIS0/FP
 uLMeqEu8uFv0tyMznfPNVLF4pkDSYPvrh2bLaQR+UwWztLR3byRej5cHsHELKe4cpPDQwVGYLqV
 5rznpRa8wgwMM9mePSTutIYwxo16ri1ERJmI+8Ox6gEooycJiCdyzem8n97WkMn9Ms+hey9PAeY
 yl/SpezPPl2hzmQ==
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
index 319bd0aed7d6..e98c32a96f8d 100644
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
@@ -6827,12 +6812,39 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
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

