Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684591;
	b=0a52e0j5NTAJN3UeyxQQbZ4sjDRzId76H+LBSWtj6VSJAoxzPsrkuVZ8lChY0QGtPjvF
	 eCnuVY70wS51/yTMXjmZIxiy2G1eIlhX/kZ+NTur165MOapYcUisg/ebjrWAEkplJUwMG
	 2qMfjjAbOFW0485N4LYo6xg++2QLooP+EwX63EvVGkjKyswcp1Odwo5H1yR50VVmQBzeY
	 r6ZCPCyrXva6HO49L9SR2IZPHTJgmi5yhw3wpixUyXccZ66KjTctro1pUraS6CPV6YXPX
	 XHOX//ipzJOM3CSW2jEOZ+vnJFVpLIAUfiSCHFJblPrWTTTYUkavSxlXcKP9sejaPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=h6f1ZNxnXZpnsZ25DxRm7hj+1FNbLPTHGe3/06pY7FI=;
	b=BXI+DVIwjzfqDjHDr6RBhF95C4qdWycyj35mGPDWYCKwuebiZ+Hq7/jDgiYMbkvJJuzL
	 i6i3Ab7TBDl4DK3jgEeBALmFIqqEUW2iGSqkBaTT6NZiNVa1FBrjnvUiFgWVGDEX+O4LI
	 Z1+plis4/Dudl2wcFPk/2uxjLErfUCxw72gbM/ChMUdgsNU2J4GoGpkXEgdC8ffes8EVg
	 ZBmkHL66Jk+gPj/JqsKveCI3+dQySyNBA/uSIUuniW8v9VZAKqnNHiWsldGzWumELG7Jh
	 n1FMLIkgdz0LCQ1j4zVPlOhJ6zxywZgVBdptHZjkxOwHAlVSeT0go1NiykUQQft14XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8RoUsXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C0A606A682;
	Mon,  7 Dec 2026 23:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8RoUsXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781731F00A15;
	Mon,  7 Dec 2026 23:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684591;
	bh=h6f1ZNxnXZpnsZ25DxRm7hj+1FNbLPTHGe3/06pY7FI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R8RoUsXmku4NzhxnV3oU9ZTJJolz5+jAWKN3BGN+LYX0kI7dzButRPQFShZIg6n4m
	 ThvLbLzurpaHcdBKAw78ZMyjxUrlL/eR3xnT6JD+VygMlkbABkZLywHk9hJbHO+/JJ
	 JaD9jjb67rRFK089jTXkJpneel6iAjHTM8r+exnrJpJYjMjkdfvaVMPkbK9fHvflut
	 Cy63xgAVSd8/4bOiUyG7zLIOtRuQVK+FhW52hbPVERy0OkjV+0vg7ZPIDe1+iIPfVn
	 upvBNnxob/UooTYZGQBOJzRgVullI8romku/89lrYqKMXF+tF+RtgrcCu999VgAeYY
	 v495DM7kZd8CQ==
Message-ID: <sashiko-outbox-255349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 09/21] selftests/exec: test exec with a shared
 signal table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-9-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-9-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:03:10 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/exec: missing linux/mman.h include for
  MADV_POPULATE_READ
- [Low] selftests/exec: unconditional 1 GiB mmap() assert fails on
  32-bit VA splits
- [Low] selftests/exec: shared-TLS concurrent libc calls in
  exec_unshares_sighand()
- [Low] selftests/exec: passing sched_getcpu() directly to CPU_SET()
  macro
--

commit 666740019012be852d02a6f0cd4fbe6938a98066
Author: Christian Brauner <brauner@kernel.org>

selftests/exec: test exec with a shared signal table

This commit adds the unshare-sighand selftest under
tools/testing/selftests/exec/ to verify that exec gives a task created
with CLONE_SIGHAND (and without CLONE_THREAD) a private signal handler
table before resetting dispositions or waking a vfork() parent.

> diff --git a/tools/testing/selftests/exec/unshare-sighand.c b/tools/testi=
ng/selftests/exec/unshare-sighand.c
> new file mode 100644
> index 0000000000000..425b46d4d5c9c
> --- /dev/null
> +++ b/tools/testing/selftests/exec/unshare-sighand.c
> @@ -0,0 +1,236 @@

[ ... ]

> +static int sharer(void *arg)
> +{
> +	/* The parent only gets to see this if the table really is shared. */
> +	if (!set_disposition(SHARER_SIGNAL, handler))
> +		execl("/proc/self/exe", "unshare-sighand", EXECED_ARG,
> +		      (char *)NULL);
> +	_exit(EXIT_NO_EXEC);
> +}
> +
> +TEST(exec_unshares_sighand)
> +{
> +	char *stack;
> +	int status;
> +	pid_t pid;
> +
> +	ASSERT_EQ(setup_dispositions(), 0);
> +
> +	stack =3D mmap(NULL, STACK_SIZE, PROT_READ | PROT_WRITE,
> +		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_STACK, -1, 0);
> +	ASSERT_NE(stack, MAP_FAILED);
> +
> +	pid =3D clone(sharer, stack + STACK_SIZE,
> +		    CLONE_VM | CLONE_SIGHAND | SIGCHLD, NULL);
> +	ASSERT_GT(pid, 0);
> +	ASSERT_EQ(waitpid(pid, &status, 0), pid);

[Severity: Low]
Can parent and child race on shared TLS here when making concurrent libc
calls?

clone() passes CLONE_VM without CLONE_VFORK or CLONE_SETTLS, so both
tasks run concurrently with the same TLS pointer (THREAD_SELF and errno).
Because this is the first test in the forked harness process, neither
waitpid() nor execl() has been resolved yet, and the Makefile links
dynamically with -lpthread without -Wl,-z,now.  Under lazy PLT binding,
both tasks can enter the dynamic linker at the same time with the same
THREAD_SELF, defeating recursive mutex checks (such as dl_load_lock on
older glibc) and crashing or hanging the test.

Using raw syscalls in sharer() would avoid concurrent libc calls over
shared TLS.

[ ... ]

> +	/* One page table entry per page, all of them the zero page. */
> +	writer.map =3D mmap(NULL, WRITER_SIZE, PROT_READ,
> +			  MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
> +	ASSERT_NE(writer.map, MAP_FAILED);

[Severity: Low]
Will this unconditional 1 GiB mmap() assert fail on 32-bit kernels with
CONFIG_VMSPLIT_1G?

WRITER_SIZE is hardcoded to 1UL << 30, which cannot fit in a 1 GiB user
virtual address space alongside the binary, libraries, and stack.  Since
the mmap_writer thread is only a best-effort helper to widen the race
window, falling back to a smaller mapping or skipping the writer thread
on MAP_FAILED would avoid spurious test failures.

> +	madvise(writer.map, WRITER_SIZE, MADV_NOHUGEPAGE);
> +	madvise(writer.map, WRITER_SIZE, MADV_POPULATE_READ);

[Severity: Medium]
Will this fail to compile on older C libraries without linux/mman.h?

This file only includes sys/mman.h, which does not define
MADV_POPULATE_READ on glibc < 2.35 or musl < 1.2.3.  The exec selftest
Makefile already passes $(KHDR_INCLUDES) in CFLAGS, so including
linux/mman.h makes the UAPI definition available.

[ ... ]

> +	CPU_ZERO(&cpu);
> +	CPU_SET(sched_getcpu(), &cpu);
> +	if (!sched_setaffinity(0, sizeof(cpu), &cpu))
> +		sched_setscheduler(0, SCHED_FIFO | SCHED_RESET_ON_FORK, &param);

[Severity: Low]
Can passing sched_getcpu() directly into CPU_SET() misbehave when the
macro evaluates its argument more than once?

Per CPU_SET(3), CPU_SET() may evaluate its cpu argument multiple times;
musl libc evaluates it three times (for the bounds check, word index,
and bit shift).  Because the thread is not yet pinned here, migrating
between evaluations can set the wrong CPU bit or, on systems with more
than 1024 CPUs, write past cpu on the stack.

Storing the result of sched_getcpu() in a local variable and checking
that it is in [0, CPU_SETSIZE) before calling CPU_SET() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D9
