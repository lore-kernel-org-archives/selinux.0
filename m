Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683362;
	b=rWyV8LkRSMrcuFoRKlt16e607kqoDtJ8zEtN+MZS4hdcVXaS/yF4KgSYd/lUzKlajBrH
	 Cy9tSCLW62mWI/jS+i+Dwd7YyTLNS/eXzG7tkDluYc1X5nOaBgU8r3CRbvV4qwzbhgn9q
	 vlFEuvqRQ/c3K3GukqP1iFoEBTAPSHpl0Ke+8XCy3lK+K3s+kZUo1sLH0e1zdUceQzaNn
	 8B+lscSfjJ//2kSo6VfbyL/tpomb45S0M6MVBFnccbiEvpLI3pb2/V93zIuamL8y5+bAc
	 h+Twdoe9qWZm/il3b9peTEKpOEjrf4379ohTqhWkSdHuGcvGyX1vksiGuaVAl4o4UNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eU2WqKgeY7q16tPPpu08mehYHTesb9iuCk6Yb6zyFx4=;
	b=WCg0I2oqk2mNt+QiFdyHcU1WCLU6WzLOkofOzubjX2t9RU3ad4MxpOZDdDJNckeawzeg
	 Vvm+LHUJx4BFiWNiJWgUW12wMl8GxBiXBT/JCtkv3nYgPM/E36Ocd6m0MiAufGGhwI0cj
	 llTv+Zl4tTGMDzNIBb0a7kQaJLiwaLEdw8+GrYlWMPHorTttVQ8dLLGZ/H4x4g43ykhLt
	 cj6kHpcx32vVmTI+MvAkKhcbTMH7mqhNvGFZlDYvgpdsHZt73tgDA9jeXOJ1Qy2a33MkQ
	 yKgYPtpnGaKKSHB5s/f9cJZNOoxEcdQs6hx/+Hkdr/WMhoesjyqYU11Ru6Cv5uyYyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKQ5iQRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3022606A31D;
	Mon,  7 Dec 2026 22:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKQ5iQRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD3C1F00936;
	Mon,  7 Dec 2026 22:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683362;
	bh=eU2WqKgeY7q16tPPpu08mehYHTesb9iuCk6Yb6zyFx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKQ5iQRovwzedkzSEvf+44H8ULfl52X9hLejopd8QXxcF0Y1lOvflj2EUkMKePBhm
	 bd5iptP4EaQkRueBiPgFko3qMzRRivP78Gn8JAaUPSD4Cbg14KRKlyTyfqgbLDa/xb
	 Ipv0Om7aY6803zGXw1moFbz1eHXT+ceGkc8UQaqx6IzAlzdzfvrh5C0+XP8Y8sO+5d
	 PAq/YAOm5WKLbhK+XnivZq6DfFvFb1WB1gILQFXBibSZ0OUatEF88bpk8YzmTJDHgj
	 hPMQfmAdwIIMZJuMWY4wpLzaMDQ8GbSp4SAX6ilEULdhb/qxMNMtY/ft6dgKTMkCZi
	 TSvj3sr8QwiZw==
Message-ID: <sashiko-outbox-255322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 08/21] selftests/exec: test exec with a task
 sleeping in a page fault
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-8-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-8-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:42:41 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/exec: TOCTOU race in caller_wait_sleeping() turns
  kcmp() errors into SKIP
--

commit bed72ad4bb2d27408fa680ad1d0bf456cb8ce0cb
Author: Christian Brauner <brauner@kernel.org>

selftests/exec: test exec with a task sleeping in a page fault

This commit adds the update-lock-fault selftest to verify that a task
sleeping in a userfaultfd page fault during /proc/<pid>/ns/mnt readlink(),
kcmp(KCMP_EPOLL_TFD), or perf event read()/ioctl() does not block an
exec() of the target task.

> diff --git a/tools/testing/selftests/exec/update-lock-fault.c b/tools/tes=
ting/selftests/exec/update-lock-fault.c
> new file mode 100644
> index 0000000000000..d57a6703f56c5
> --- /dev/null
> +++ b/tools/testing/selftests/exec/update-lock-fault.c
> @@ -0,0 +1,547 @@

[ ... ]

> +static int caller_wait_sleeping(struct __test_metadata *_metadata,
> +				struct caller *caller, long nr)
> +{
> +	struct pollfd pfd =3D { .fd =3D caller->pipe[0], .events =3D POLLIN };
> +	int ret;
> +
> +	for (;;) {
> +		ret =3D poll(&pfd, 1, 0);
> +		ASSERT_GE(ret, 0);
> +		if (ret > 0)
> +			return 0;
> +		ret =3D thread_sleeps_in(caller->tid, nr);
> +		if (ret)
> +			return ret;
> +		sched_yield();
> +	}
> +}

[Severity: Medium]
Can caller_wait_sleeping() return -1 instead of 0 if the worker thread
finishes and exits between poll() and thread_sleeps_in()?

main thread                        comparer thread
caller_wait_sleeping()
  poll(&pfd, 1, 0) -> 0
                                   caller_thread()
                                     do_kcmp_epoll_mutex() -> error
                                     write(pipe[1], ...)
                                     exit and auto-reap
  thread_sleeps_in() -> -1  <-- ENOENT or -ESRCH on exited tid
  return -1

When a non-leader thread exits, it is auto-reaped without waiting for
pthread_join(), so /proc/self/task/<tid>/syscall disappears (ENOENT) or
returns -ESRCH on an already-open fd.  Because thread_sleeps_in() maps
both to -1, caller_wait_sleeping() returns -1 instead of 0.

In TEST(kcmp_epoll_mutex), the sleeping < 0 branch runs before
not_supported(&comparer) and ASSERT_EQ(comparer.err, 0), so a real kcmp()
failure can be silently turned into a SKIP() claiming /proc/<pid>/syscall
cannot be read.

Re-polling pfd when thread_sleeps_in() returns -1 and returning 0 if the
pipe is now readable would separate an exited worker from an unreadable
/proc file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D8
