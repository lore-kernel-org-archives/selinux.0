Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492192;
	b=oQoC3GyMNElPCQoa25aNzJUsFpgLuXQamIWpzHiVYcuSobKtY3HL1pbsuPmJHIed/qjS
	 rl01ApsiRfLpr7FQShTAu6ldKMmeigZRCs1qzL/MLtGtXQ/4670zwrDpYz0LRQUoXdslJ
	 CGT48TduPpMpYL2MRbeDlgih6qFcfgvKbjZfz91j4vbhKwjBRLdZXEuCCBJXDlx0UIkHT
	 F3hxHO4ASAg5jb2DaX1bvoIFspVfSYpjwyJlwxQyq0P4v+FsZUslvVMEwTT9mKvxqe95v
	 FxsTg9YsfBdddvOaLN864pWjbRWaF6b4QwKhEiyfV4kY4Mv781YroRJz3225mtr4I8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9nxPNOPDIN3NNV4JGls66ZlolV5xc191fq/qlS1SYAo=;
	b=a5rXO50hiGkW/AVwtytAHli0Z73kZF3IZ/b7R2nY8JMIL9+j+z9rPMp5Oc9Or/IvcF6O
	 U/SAzGBRvU0uQtaCB2vIoI19A4ZQ5isCp413/oVYu5owcO/WiUMbLZD0FNt7+HQQF8wB8
	 ddpXG0MptCMzJ3+uEF8dJRmf/CkAonrIVWdwsOFN0tqmOwvR/7QKf05x0Nb7f6QtqtCK/
	 ssArYux3J7FnDG3PjRK5J4N9HlrkfolskuEf9aDSqx7dcIBYpd43NkN1KvcQwoJxlykXR
	 cmSr/whdV5GimTpokCzkUQppybUYBx7hfM57curuoaPUR9C2p4v8/hc2BmfU8gj/8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c8/Fe+qe";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA82606A699
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA82606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8/Fe+qe
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952e66f8555so694999185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492191; x=1799096991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nxPNOPDIN3NNV4JGls66ZlolV5xc191fq/qlS1SYAo=;
        b=c8/Fe+qemlCVrIhweK1s53vG9EvDja4GQ07PJcATP8QXprMvGqVYYKfKIPlMWGlTdC
         kY2+FPsAyKQIDW2VM72ldhFkv95QqboNY59lVocczHqUUfMhvM3AOGxddW6MnRhIhqhw
         tOqIqjzkVz3MiZrufbRv0DxzpeyPoJW+xNfxJXWL1KAAD9+jf3hmdWq7VIOmWErKlR+k
         udl0mf8MEzPcAznCxTisqBDTUXFqgfLp8p4NzNszD/2Sro9PwcqILmL10G0+JCN8iqyK
         2LRPct2uggDwSQAYXm4eN6mEhhxAzrMWQHU0xgDAgQ4+ofRwfZf0jUt27JqZ4uNpMMkU
         U2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492191; x=1799096991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nxPNOPDIN3NNV4JGls66ZlolV5xc191fq/qlS1SYAo=;
        b=VCcUEW3b3f4Uh+0h4x02v9HsJTkR+M8N5J1d4h5SAeMxUDNkCVXeHvYBVqoQ/pcuRp
         h5JdAuTOJ426/1UvZTDiQQbuPV0EMmFbJR5+2EUKsweUoLZk0Y9DhKPp1CF2/oRs7D98
         qN37sJaV7MkuHp6/6Y4ZD4sCXsJRaU4lIe4Q7M3yNZD3gS9auMnRbhSF73DlfcNKNFAP
         3ddoO6vWdQXY+8rl5LinqrBXFVcnb7hW1skeAT+CslMnueA5jkoD3iLhhr9TY4rEhxm/
         iE+grv1vXxqMwFdPITufzmWC0eRRPfeVkHpldFFZ65bQHIgD22/Flwc78fQnYLQSviuA
         ir3g==
X-Gm-Message-State: AB4q+uEo2h9o94JxAyV5Kv9q67ailtmCbh/CFxD7bYZrgJqY1kDHm4GL
	nbeH/A8W83NGn8DY1JihpJz8xlksQosHHvqyF4g2XGC1RWkxfYYaxfUnNija//6U
X-Gm-Gg: AZFdTZep+AkZVd56A5/8C8AWWrofBpL8f6cRh76B+9xxe1uwKxEwbf96+OuLjGXrnez
	u3719i7UpOlqhG9TCv+hQI5VGJxw9+4gMCKJUchvlCSlJfhroI7j5VqRms+wk/mNCidw6A/9fLC
	kLizDp40hzSBmVv8My/It22Xi3LvRGPZ857TmjkxORr47rez5KjtfWBatSlqWOqjF/YWaBdY8rk
	/MCbwGsUb24ZPiTDmZFS/lsbYt4qzMXwG8jlkSqf5fafGFfWC8TySle922FdEKQG0CAVfPV26MX
	rbXtSL/Xt/AMEvlVhws6q/HPsPPGmVoqP9GYW5Rhcc/Q/mIUqdzJYiGvAd6wViCKRMQ0yPngGOb
	kHzuODSNPrhy/PsEMpT3BubQ2dgsx8qbavRbpNuaa5lm2wACVXrc/rGX8yo8KyPVgKYpjtFOWbK
	qSzP22kR/fi0drZH92o+/9k6Z0FHkGQx+rHXJxD8AOVhZWAuTgT6L6laT7nDfgo8Hems8Izf2zl
	NUUcIY/z6uxUzbjvFkoskEJrd8Ad851U7azf+YoI74SplazwuQhSYb4YQkEudAN4BEEWLdbmaLM
	2Yb/ZnNdXs5eXk5TPeoBmdKrTZ7vay8BCcKHth6dVwSMzCsy0VnPwlHrWN40jguu4levGjlkfVY
	MTXI4mtUnKEYoxl4c+6+tv2bxWccB1Q3O/rJToPuzYvNhZXIfZ9E6HABjgSe2a4ojauImsewzMP
	nhh0DmijnSXxbvJ+AUmdo+ARkrjQURuxTOSrbTv+yieI8ZFCi+RGGoF6zMUztn/ysIu2EC
X-Received: by 2002:a05:620a:46a1:b0:94a:93b8:2951 with SMTP id af79cd13be357-955a292438emr3905921285a.31.1798492191202;
        Mon, 28 Dec 2026 13:09:51 -0800 (PST)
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
Subject: [PATCH 273/423] libselinux: document the netlink fallback of the status page and fork
Date: Mon, 28 Dec 2026 16:03:44 -0500
Message-ID: <20261228210648.3758819-273-stephen.smalley.work@gmail.com>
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

selinux_status_open.3 describes the netlink fallback as something for
kernels without the status page. It is also used when the page cannot
be opened or mapped: a policy that does not allow that, or a failure of
open() or mmap() for want of a descriptor or of memory, is enough.

A process then has a netlink socket that its children share after
fork(). Each event goes to one of them, and the others miss a policy
load or a change of the mode. Say so, and what a child has to do: open
the interface again and check that this worked, which subscribes it to
the events that follow and to nothing else. The events that another
process has received or that came in between are not recovered, and the
decisions, the mode and the classes that the child has inherited are
not brought up to date.

avc_reset() and selinux_flush_class_cache() do not do that either: they
leave the enforcing mode of the AVC as it was, so that a child which
has missed a change to enforcing still allows what the policy denies.
Give the order that works for a child with a single thread in an
application without a mapping: avc_destroy(), which closes the status
and invalidates the SIDs and the callbacks; selinux_status_open() with
the fallback, as avc_open() opens the status without it;
selinux_flush_class_cache() for the classes that were looked up by
name; then avc_open(), which reads the mode. Say that the application
has to get its SIDs and add its callbacks again itself, as avc_open()
does neither.

Say as well what this is not: advice for the child of a process with
several threads before execve(), which should not set the library up
again, and a way to refresh a mapping, which selinux_set_mapping(3)
says to set once at startup and to refresh by a restart.

Reference: ANT-2026-POTQQK1I
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/selinux_status_open.3 | 65 +++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/libselinux/man/man3/selinux_status_open.3 b/libselinux/man/man3/selinux_status_open.3
index fdc8766fd229..facf5fea1a37 100644
--- a/libselinux/man/man3/selinux_status_open.3
+++ b/libselinux/man/man3/selinux_status_open.3
@@ -51,6 +51,69 @@ In this case, this function tries to open a netlink socket using
 and overwrite corresponding callbacks (setenforce and policyload).
 Thus, we need to pay attention to the interaction with these interfaces,
 when fallback mode is enabled.
+The fallback is also used when the kernel status page exists but cannot be
+opened or mapped, for example because the policy does not allow it.
+A process created by
+.BR fork (2)
+shares the netlink socket, and each event is received by only one of the
+processes that read from it: a child that goes on using these interfaces
+should call
+.BR selinux_status_close ()
+and
+.BR selinux_status_open ()
+again, and check the result: if that fails, it is told of no event at all.
+.sp
+Opening again only subscribes the child to the events that follow. It does
+not recover an event that another process has received, or one that came
+before the new socket was open, and it brings nothing up to date that the
+child has inherited: the access decisions and the enforcing mode held by the
+userspace AVC, and the classes and permissions that have been looked up.
+Flushing with
+.BR avc_reset (3)
+and
+.BR selinux_flush_class_cache (3)
+is not enough, as neither reads the enforcing mode again.
+.sp
+A child with a single thread that goes on using the userspace AVC, in an
+application that has set no mapping with
+.BR selinux_set_mapping (3),
+can set the AVC up again, in this order:
+.RS
+.IP \(bu 2
+.BR avc_destroy (3),
+which also closes the status. It invalidates the SIDs that the child holds
+and removes the callbacks that were added with
+.BR avc_add_callback (3).
+.IP \(bu 2
+.BR selinux_status_open ()
+with
+.I fallback
+set:
+.BR avc_open (3)
+opens the status without the fallback, and fails where the page is still
+not available.
+.IP \(bu 2
+.BR selinux_flush_class_cache (3),
+for the classes and permissions that libselinux has looked up by name.
+.IP \(bu 2
+.BR avc_open (3),
+which reads the enforcing mode. It restores neither the SIDs nor the
+callbacks: the application has to get every SID that it uses again, e.g.
+with
+.BR avc_context_to_sid (3),
+and to add its callbacks again with
+.BR avc_add_callback (3).
+.RE
+.sp
+This is not a general recipe. The child of a process with several threads
+may only call async-signal-safe functions until it calls
+.BR execve (2),
+which those of libselinux are not: it should not set libselinux up again,
+nor rely on what it has inherited, and the program that it executes starts
+anew. A mapping is meant to be set once, at startup, and is brought up to
+date by restarting the application, see
+.BR selinux_set_mapping (3):
+the steps above do not refresh it.
 .sp
 .BR selinux_status_close ()
 unmap the kernel status page and close its file descriptor, or close the
@@ -130,5 +193,7 @@ are not serialized against concurrent callers of the other functions.
 .nh
 .BR mmap (2),
 .BR avc_netlink_open (3),
+.BR avc_open (3),
+.BR selinux_flush_class_cache (3),
 .BR security_getenforce (3),
 .BR security_deny_unknown (3)
-- 
2.56.1

