Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645512;
	b=ApauBfOz4nK6bjLk7U/UhKep8LPUwpX8FX6X77upZ8jKUA67TF0AUzqdKvWra2xQyg7y
	 lqEwYX30MVlCJngij4E9b5kvLXZR0f1QL31pKHepLcfrD29wHUxoX/rru6KfD1Oz8lvrv
	 u1IpvbhpUnAkCT+3N/GTSgYLMw3PSindMxNRsEby+P6/VSnU6gYgWTxRHJD03C0kToEMa
	 /OUYa1SVpj6fmsGuUVVBFmQ0rB1Scs3po0spoIuLr/bxq5cZ5+NCwaH4mOeb6lH3TmtqN
	 /DnU+TLyYCEnzyByFxwHn5slYiE9MOn16i+Tf65cRcqeFChViTUjnaqExEMN0KhPH8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Subject:
	 User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pPwVfA+BumtDodzupRf1upAA9fOUkcTLd9pNtNE/gq0=;
	b=JYgXelkwmcIQkDwazMBhNnF5iQMeAjgNsft9gXi0C7UhS4+Lp86URRNclH8f38qfDGcy
	 gMbERLrkc7lmPUQ03iw9dmPDEDyJLJ6nMV3kQLZP2D9KOnt+8Yi74kO/bbUa4nfneUP+y
	 AOXbDFVPUPk0Q8mUJHTucGJUHJcvoI9t13bzXwgQb9crjLpYEWeZA+kdv6h6lZS0qO1U1
	 zTmYMo7zfJ0vAxB6fAUpkn7p0YvVdFujIzFY390VLXlY4xF8UMFqtAqWHmOvN1o9gqpt3
	 w3bYo6sf8wEfqyFWA79fZz3oMd0/9PFsYrrslQBdazmVDTyYBZJUxMiAlqvWQrKe0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmoAaChl;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A2D606A32D
	for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 01:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmoAaChl
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92110499585so22567816d6.0
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797645511; x=1798250311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pPwVfA+BumtDodzupRf1upAA9fOUkcTLd9pNtNE/gq0=;
        b=NmoAaChlocRDklj+npLmbOppCLMVXCg+eJi3OQPMBa95qUM4dk30/Kivjbic3weAuv
         9GcDozMKB+9J+OirvGoHcXwPzK+oLMjCiDxUHQr3JGuX5p8uhY/z8jgxKSaYd3sJ+Hqc
         K/7DLwwEWdmYQU8MkVv4DfLm7G2T3MNLEXQu3WrWY8TQV2BistkUyjq3j9DZfQcL1C0k
         P8xyzAzu4C598EoOx7wD4REQlg2E3jnXEBL7DiviBmseQlW9aH23NZ4JuFk+3m7iuJdZ
         TSJr2O8LYCGNi6BFDGhT3QzFAhQOvoo3zj0244VOaMke9n60EaTrglYEwb/W3iNmwuAl
         dY6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645511; x=1798250311;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pPwVfA+BumtDodzupRf1upAA9fOUkcTLd9pNtNE/gq0=;
        b=yVAbCX7YX5yFz4iJVy2o6NmgseDKxyLzEA4EhwzK0uqkPQ6SgY05SD52jk8R3XbtFz
         vt0nOpQQdCT3pY5HCrkQZXc1iGSvuYxgunv4UZOSQxCKzGgPd01XpxH93E7AkSLgZqP4
         Qy5BB4hBnt4RP8e81B/zaIMVhGxLrKqjywOOOxSQLhx3EiBD1J2rCW56PbVeJPBViDlC
         wGn7Geh2GuxIFFFvLy4I0MUU4VrevEDEjqRcBrPpcM+nk/cSUQXx/r8cLIUJiuKsZiaG
         miqNfwIfFQ/tekVrmqIsU0Z3nX5FsoHitiSgC8mn1G6YuLT8AA7aSLx8amxZthLoVbBl
         cDDA==
X-Gm-Message-State: AB4q+uHO6YtUzoZg3mdKZDRN5hxAg91s/HtHtwaTqzGuTyvTNaD1GWyA
	ykmMXetM74j9Mi6Wbt68tRTQayJa0b4Ygl8MZtEJu42hZmVQdOfsdhewb1iZUQ==
X-Gm-Gg: AZFdTZcaM5tpn3zkY2AloVqXiIruvf51+RrMry5VZ6vrICqsLPjI2WzRfYtoarnU348
	6VfZS20rhvVJgnCR1O/aomYP/nzNNMHzYoXUeW+aOaLflgcmsnUc9V/95IeVnANRIt19K9G8v8m
	J8P7DO8GE8z7mjp58ckQbEJU4mlEwN21hcfDrznBlYlFY7YIpbJNXDrl6foZfJzMkskDXZOS9Cy
	RyrPmnrF5kyYDWW/5/tEsDSzFOJFfskCgWrScZXv2MBDFQB4wPM0KJsOiFlLsb3w9i6hXfxk4JF
	KjKOJbDS3aIvcJRFxLJwI4xug+2NaZ2MY75KEice374rzo9n6YGEX83r9l28aA1ua0pYCtVye/+
	ghkJv/D4/N7As2T64MpR4xV4S3vfYkSeBitWhuPMUPCSiyTYAhXV/BBsfkTuqM1CwxlQakxEyg5
	ww9DzdWyHtEkuZW2GyoGL84Sg3fqMcr8dW/pvJSCqyLW4KRX7/hE3wZ18iGSA4PdHXbXcJxNZhW
	sgt9bTq25ZwtumDbf6F2A1v3j2bcFO+Ds356hW7js0RROZqqCrcYPyjlu7DJSLMBYuK6K3bE5Ig
	BA0sc9wktjB+JrTEayCMHObS8FXgOzCrmMD3CKvr1zXY9JfIniCZ/zpyQYvHtD1D+Lie7p2N1fG
	R/kIyvYo1f6mfHYf23MGZpsk5qphYW9zUXRYgue9GOoFDjTxAw94FcPyWmAXmPY2z+Wbzl4HrSa
	7ZVkIDgZ9+OjWok0RBuHpJH82Vptk/lzy32RjpkmsNfi/8XlAHsu+ScpyynaDWoVYjacj5ow==
X-Received: by 2002:a05:6214:5b0d:b0:921:317c:89b5 with SMTP id 6a1803df08f44-9246ee15946mr7122776d6.44.1797645510906;
        Fri, 18 Dec 2026 17:58:30 -0800 (PST)
Received: from ehlo.thunderbird.net (pool-96-244-147-163.bltmmd.fios.verizon.net. [96.244.147.163])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15fadsm2390286d6.12.2026.12.18.17.58.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 17:58:30 -0800 (PST)
Date: Fri, 18 Dec 2026 20:58:29 -0500
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org,
 =?ISO-8859-1?Q?David_H=E4rdeman?= <david@hardeman.nu>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/2=5D_libselinux=3A_show_progres?=
 =?US-ASCII?Q?s_percentage_when_relabeling_a_mount_root?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261218180213.37061-2-david@hardeman.nu>
References: <20261218180213.37061-1-david@hardeman.nu> <20261218180213.37061-2-david@hardeman.nu>
Message-ID: <0161DBEC-F1AD-435F-9A26-812776C5E9B0@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:02 PM David H=C3=A4rdeman <david@hardeman=2Enu> w=
rote:
>
> selinux_restorecon() only shows a percentage with
> SELINUX_RESTORECON_PROGRESS for a mass relabel of "/"; otherwise it
> prints the number of files processed=2E fixfiles -M relabels each file
> system through a bind mount, so it never gets a percentage=2E
>
> When the walk starts at the root of a mounted file system, estimate the
> total from that file system's inode count, as file_system_count()
> already does for the mass relabel=2E Mass relabel handling, including th=
e
> audit event, is unchanged=2E

This changes the -p output of every recursive setfiles/restorecon run
that starts at a mount point, not only fixfiles -M, and in some of those
the percentage is misleading where the count was not=2E Details below=2E I
tried this with setfiles -n -p and with a small program calling
selinux_restorecon() directly, on tmpfs and bind mounts in a user
namespace=2E

> @@ -767,10 +768,10 @@ static int restorecon_sb(int fd, const char *pathn=
ame, const struct stat *sb,
>
>                 if (fc_count_local % STAR_COUNT =3D=3D 0) {
>                         __pthread_mutex_lock(&progress_mutex);
> -                       if (flags->mass_relabel && efile_count > 0) {
> -                               float pc =3D (fc_count_local < efile_cou=
nt) ?
> +                       if (progress_total > 0) {
> +                               float pc =3D (fc_count_local < progress_=
total) ?
>                                                    (100=2E0 * fc_count_l=
ocal /
> -                                                   efile_count) :
> +                                                   progress_total) :
>                                                    100;
>                                 fprintf(stdout, "\r%-=2E1f%%", (double)p=
c);

The line that completes this output is still only printed for a mass
relabel, at the end of selinux_restorecon_common():

        if (state=2Eflags=2Eprogress && state=2Eflags=2Emass_relabel)
                fprintf(stdout, "\r%s 100=2E0%%\n", pathname);

so in the new case the last thing shown is whatever the final 1024-file
update happened to be=2E A tmpfs with 20001 inodes ends at "97=2E3%"=2E Wi=
th
more than one pathname it also leaves stale characters behind when a
percentage is followed by a count: for "setfiles -p file_contexts A B"
with A a mount root and B not, the output is "97=2E3%\r1k\r2k", which a
terminal displays as "1k=2E3%", "2k=2E3%"=2E Please print the final line
whenever a percentage was shown=2E

> +       /*
> +        * Show a percentage for a mass relabel, and also when the walk =
starts
> +        * at the root of a mounted file system (e=2Eg=2E fixfiles -M, w=
hich
> +        * relabels each file system through a bind mount), estimated fr=
om
> +        * that file system's inode count=2E
> +        */
> +       progress_total =3D 0;
> +       if (state=2Eflags=2Eprogress) {
> +               struct stat parent_sb;
> +
> +               if (state=2Eflags=2Emass_relabel)
> +                       progress_total =3D efile_count;
> +               else if (fstatat(top_fd, "=2E=2E", &parent_sb, 0) =3D=3D=
 0 &&
> +                        (parent_sb=2Est_dev !=3D sb=2Est_dev ||
> +                         parent_sb=2Est_ino =3D=3D sb=2Est_ino))
> +                       progress_total =3D file_system_count(pathname);
> +       }

Two cases where the walk and the estimate do not cover the same files:

1=2E Without SELINUX_RESTORECON_XDEV the walk descends into file systems
mounted below pathname, but the total only counts the top one=2E With a
submount holding twice as many files as its parent, 39 of 58 updates
read "100=2E0%"=2E That is "restorecon -R -p /home" without -x and somethi=
ng
mounted underneath; today it shows a count that keeps moving=2E setfiles
always sets XDEV, so fixfiles -M is not affected=2E I think the estimate
should only be used when state=2Eflags=2Eset_xdev is set=2E

2=2E The root of a mount is not necessarily the root of the file system=2E
For a bind mount of a subdirectory, the total is still the inode count
of the entire file system: a bind mount of a directory with ~55k entries
from an ext4 with ~215k used inodes finished at "25=2E3%"=2E I have not
tried it, but I would expect the same from fixfiles -M on systems where
several mount points are subtrees of one file system (e=2Eg=2E ostree-base=
d
ones)=2E I don't have a cheap test to suggest for this; mountinfo has the
root of each mount, but that is a lot of machinery for a progress
indicator=2E At a minimum the limitation should be stated in the commit
message and the man pages=2E

Smaller points on the same hunk:

- file_system_count(pathname) resolves the path a second time=2E The
fstatfs(top_fd, &state=2Esfsb) immediately below already has f_files and
f_ffree for the directory that was opened; if you move this block after
it you can use those and drop the extra statvfs()=2E

- The "=2E=2E" comparison does not see a bind mount onto the same file
system, so fixfiles -M still shows a count for /run itself (bound under
/run/fixfiles=2EXXXXXXXXXX)=2E statx() with STATX_ATTR_MOUNT_ROOT would
answer the question directly, if you think that case matters=2E

- It might be worth saying in the commit message that file systems
reporting no inode counts keep the count output=2E That includes btrfs,
so this does nothing for a default Fedora install=2E

Finally, the documentation needs to follow the code=2E All of these say
that a percentage is only shown when relabeling the entire OS:

- libselinux/man/man3/selinux_restorecon=2E3, under
  SELINUX_RESTORECON_PROGRESS and SELINUX_RESTORECON_MASS_RELABEL
- policycoreutils/setfiles/setfiles=2E8 and restorecon=2E8, under -p
- the comment describing file_system_count() in selinux_restorecon=2Ec
  ("The count is only used if SELINUX_RESTORECON_PROGRESS is set and a
  mass relabel is requested=2E")

2/2 looks fine to me and does not depend on this patch=2E
