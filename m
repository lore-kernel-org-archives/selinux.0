Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042285;
	b=X4jXkqrmMPwAt5K51We24JsD+cXL1a804uAicfsUlLruQNF9CBmqvkCniaqracwq9emm
	 Uoi2JXQB7wrU2Pvi1y869zXA1OkDDQ9YLOicC1eDy2VbhP6smvwY+PNU9wYVLSCLx5Qbn
	 HuxK7TipfpG4TvslIZWwpaURIGAfIMNaDlGtfn890YtWkGWKfLFspMDqduej5oJ8CMVyp
	 LV9VyPEGi4IegMJwQuzSPHwG8tPLAr0b4VWbgjAIXWL8y8E9TRiltlELf+SFOT7wVHy4A
	 GXejXhFQFENVAcZ28nENYeGX0gOpV7nGzBB4VOo2xcwc/XL0oFBLaDeWHdL+zZVAQ7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BTUOCDlDaN+EgwxNYVS//ZGnjLMhcBrepEIMPO5QPHU=;
	b=zAei6C/IFn+wiEa01SrLrYfOoKqawXiJDHE3TjgABAhCFGmwRBFx3vEM1CnNc8a6Hq4V
	 PbcI/Um27xyWtcMUn3getgoYJ0CFujD3ToEiEyTZ6Iyd6NNlhB/PTV99w8YrHXmK0Xlsz
	 ur7Yz1CHblUjRGOfXcCS9mmZV29R4Dx0bD7uzGXl+A/d9tx38Q+l9F6ACUmvOzjtugGhf
	 YFrDHsTl75XmQTU/CQkfQ3RzD+kt08AZaiajP6UqU1nm1MM3vRTYYHFBQhIoMcpt3iunq
	 nukwYC2AvQX09c5icZMTaCWxmzuFUiVQSp9iSlkGmDyHX12nneHeNmr2FVC3L4x39Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txmNQ9Rt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F44D606A31F
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 16:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F44D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txmNQ9Rt
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso20842037b3.3
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 08:11:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798042283; cv=none;
        d=google.com; s=arc-20260327;
        b=cTqVJXpqybHC71RldU7E7780EKJaIhQsGx5CTNmKByI+FZ2k/zvKL4DD49PFrJ7aeo
         aJxIWcYDS3ifEYsV+yd8QwE6X7VBD3Lp6icfZVaEPNgOLzQWt3j780OC7nt8RoB1hO5Z
         YUjghKBCs/vnzRGQrkfx9O/kFqchivbtHUHRNii+m2dv7BpGKMhSXKMsu5VCfGwekQ1i
         vBMXbvrxWqRY55w3Sr3wPZuQRg4lseF+sOuwxz5WNel24+736wuivxOXDxIv9j/ka6w+
         dd5ceq7veeKnqMdM74h0UhrcYsf/Dkfn1mpPpXPHiErDWNOJfAdo0s2LeMGs6xiowckd
         JAIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BTUOCDlDaN+EgwxNYVS//ZGnjLMhcBrepEIMPO5QPHU=;
        fh=y56n1FKGsPTj1mLwiux8/jxuAeOQkutEZZUb79puFns=;
        b=fbXzFMCZktD63vO6xHB0OVtp+doRy05zhWQB7c9xThgzKcRgRWefCacNZnNNEAJV7r
         aKL/20A2SB65P91J5UkulpMXMBctf/GIQic4BnvDztIWCLMGKfBB8hMfk6uQ1lZgpHQZ
         h7Xkz6QzB87Ezjw2gNUJSRE/QYw9v0sAJsZe+AufTCcRDNv1G8t5j9HPEqNb4vTELQGi
         Br+BdZOPWXVn6ncZREmDACgyrYJmky/ZfuPi9efY0zADxvNz0OZg3PAWHKICdTzXGhlK
         e4jEuh2Hy0Aza0lEtPZCMQhITr9NNfE6mbZAREJ8QAvR34JXWrjgu5wArLo0hTbpdiuR
         eP8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042283; x=1798647083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BTUOCDlDaN+EgwxNYVS//ZGnjLMhcBrepEIMPO5QPHU=;
        b=txmNQ9RtzNvPm/cdnxMKIWnl9cuYxxpOS0tB57i3/+6xr0x/n3oS99XN/AwaUSzYkN
         tT4invzctiaso664a7JxAjWgKQW+o/Z2DLWV4rP09plNLAzo0BkbmWZ78XcjyTDTOHor
         fPUDXBexNaiI26/79P1+WJMal0vCmVZ9iVa6sbyIwb0gtOvV+HzwDZzRFaxXNn1GPH4j
         YFEQg1tqFrBd+C5Ao7yRUHUKmRLRx4+cGvIg+7mnapO8kqle1C1TWTzDHrwm/afWmNam
         VR6K7JrnCi3M2OE5JxMBQ8MXVq+M5PU/hmW2auknvH1MjMETAqYFNeQR756IOIYrnfBW
         NUsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042283; x=1798647083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BTUOCDlDaN+EgwxNYVS//ZGnjLMhcBrepEIMPO5QPHU=;
        b=my205KrSSC3WerYA23Ak3FbLDNVqGEfPwIKgHTHFBb7M5sAON3bUPWQ2o7ceqn/gWF
         x4v9YL6G0EjcpFdi1+QvDWfY4evYy3SrO6Vi7yeEBltpfw5e27rE9FzwqZaEgLwZYgMH
         1eysO/whCMduTDtm/92PFmPKE4HBQq+3x2UMQ++KsIe6qvCWiRmxaKEKMgvu1e4vfm+t
         MyJ8xh3C6rxz8HhHNvo2ruD+O/HdzqtbV6vS9R1V3iZ0KhHi+X8njROey7AZ63TWwiCx
         /AEy36RdTqVWqQLvhheYQYEAFq31iYACxGAw4d2s1XVxdwPxB69+S67IIt4XutR0rlsb
         S1eQ==
X-Gm-Message-State: AB4q+uEnhaPIF3xFQUT/GXdRIgeKgJHI9jPvHtOF2nn+MugOyFRP1SLK
	MI/ff6kN0tursWyoVP9bN7VQrHVzLV413hmAPC3nRultt2u1UITzf97TtfdezXwGaWbB55mwJxP
	NFu939CYlDvPuOiBYhXLF2b9vlhPP5c8=
X-Gm-Gg: AZFdTZeeNdo2evHuPgdbBe3CUu6CS+2u8+ifMlM60mXIpfzcqBpVNrsX2XBcHwfZjaG
	otTG1Qz7feVFvH/GNsg8opJR6lOD3r3K+nRVYVot39tu4tBn7XYDGgCrlwyxuvmzQVYkOoY+ITC
	kX25jGve0rowQhFNsWEtYvhGytsVJfobfGT078tS8DGbqwSN6Z0lB1ILbGTpFwSqHBH6DaSBDvS
	OM9ywnkaoZzvD2ILXNeuUSONlb+gmd3j+2ia89gw2b08HKRefPjOB2fNBh52e1N5Eqhq+PYQLrP
	4LutQIQqQzxSqvDsuI3SpZl1/6UaQ0+Wpitr/LeMfxFiVyVcr1qKGh6nhXS9pPlvwmAH+zpPKUt
	8gDqUT4xuFyYQ/3eoS3x1tBqNc8X1aW515OEkfaeqVj6HRT+HhNEpPGKX0cLxtFxzmYA1wrmcqb
	xl2fHPuo+32TY/5AWffj8lotHiRJMgb953G4IOnaSUozaZ1coSVRKDrycxjip/quF+wrgZThlxC
	ss1Kdqj
X-Received: by 2002:a05:690c:a855:20b0:8b9:26b5:f68b with SMTP id
 00721157ae682-8b926b61697mr8063177b3.52.1798042282975; Wed, 23 Dec 2026
 08:11:22 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
 <010101a2a363ec6d-462fc9a2-e47a-4f00-9818-29dd291863b0-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a2a363ec6d-462fc9a2-e47a-4f00-9818-29dd291863b0-000000@us-west-2.amazonses.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 11:11:12 -0500
X-Gm-Features: Aa3M54oNeqmMQEk9t9uT2Jomd7DRfr2NRLjN_znj4SQWjygtimbgZvgTyrJM81U
Message-ID: <CAEjxPJ70v_qoPEL194MdMbmSR6LY24X_fxCMxmt1itKmABkshw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v2 2/2] libsemanage: restore final policy
 files when installation fails
To: Simon Fairweather <simon@lime-technology.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:52=E2=80=AFAM Simon Fairweather
<simon@lime-technology.com> wrote:
>
> The active store can roll back while the final policy files retain
> the failed transaction. Link the existing files before replacing them
> and restore each replaced path when final installation or reload fails.
> Reload the restored policy if the previous load was attempted and the
> active store and final files were both restored.
>
> Once the next commit has the active lock, remove stale backup links
> and warn. The commit installs the final files from the store again.
> This lets later commits proceed after an interruption without copying
> policy payloads to a separate backup store.
>
> Cover a loader error, restoration of an absent path, a failure after
> file_contexts was replaced, and a retry with leftover backup links.
>
> Signed-off-by: Simon Fairweather <simon@lime-technology.com>
> ---

> diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_=
store.c
> index ee018e506..e518342a1 100644
> --- a/libsemanage/src/semanage_store.c
> +++ b/libsemanage/src/semanage_store.c
> @@ -1979,10 +1980,87 @@ cleanup:
>         return status;
>  }
>
> +struct semanage_final_backup {
> +       char *path;
> +       bool has_original;
> +       bool installed;
> +       bool preserve_backup;
> +};
> +
> +/* The active lock is held and this commit will install new final files.
> + * Discard backups from an interrupted commit or a failed rollback. */
> +static int semanage_prepare_final_backups(semanage_handle_t *sh,
> +                                         struct semanage_final_backup *b=
ackups)
> +{
> +       for (int i =3D 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
> +               const char *dst =3D
> +                       semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
> +               const char *basename =3D strrchr(dst, '/');
> +               char *path;
> +
> +               assert(basename);
> +               if (asprintf(&path, "%.*s/.semanage-rollback-%s",
> +                            (int)(basename - dst), dst, basename + 1) < =
0) {
> +                       ERR(sh, "Could not allocate backup path for %s.",=
 dst);
> +                       return -1;
> +               }
> +               backups[i].path =3D path;
> +               if (unlink(path) =3D=3D 0) {
> +                       WARN(sh, "Removed stale final policy backup %s.",=
 path);
> +               } else if (errno !=3D ENOENT) {
> +                       ERR(sh, "Could not remove stale final policy back=
up %s: %m.",
> +                           path);

When rename back to policy.35 failed, the backup was the last name for
the original final inode. The next commit unlinked it and backed up
the rejected policy instead. I failed that commit's first load; its
recovery load saw the first rejected policy while active contained the
original policy. No kernel policy was loaded.

Please distinguish a redundant link from a needed recovery copy. Don't
discard the latter or use the failed install as the baseline for the
next rollback.

The default message handler automatically adds the text for non-zero
errno to every ERR() message, so with %m it is printed twice. The same
goes for the other ERR() calls (but not WARN() calls) with %m.

make check-format fails on the ERR() line above and on one line of the
test; make format prior to a final git commit --amend -a should fix it
up for you. If not, we can do it when we merge.

> +static int semanage_restore_final(semanage_handle_t *sh,
> +                                 struct semanage_final_backup *backups)
> +{
> +       int status =3D 0;
> +
> +       for (int i =3D 1; i < SEMANAGE_FINAL_PATH_NUM; i++) {
> +               struct semanage_final_backup *backup =3D &backups[i];
> +               const char *dst =3D
> +                       semanage_final_path(SEMANAGE_FINAL_SELINUX, i);
> +               int ret;
> +
> +               if (!backup->installed)
> +                       continue;
> +
> +               if (backup->has_original)
> +                       ret =3D rename(backup->path, dst);
> +               else {
> +                       ret =3D unlink(dst);
> +                       if (ret < 0 && errno =3D=3D ENOENT)
> +                               ret =3D 0;
> +               }

Even a successful retry need not reinstall every file. I added the
first local fcontext rule and prevented rollback from removing
file_contexts.local. The unrelated commit succeeded, but it had no
stage .local to install (see the stat/continue at line 2081). A fresh
selabel_lookup_raw() still returned the rejected mapping.
Injecting EACCES on just that unlink gave the same result.
Please record prior absence as well as existing files for recovery.

> +
> +               if (ret < 0) {
> +                       if (backup->has_original) {
> +                               ERR(sh, "Could not restore %s from %s: %m=
.",
> +                                   dst, backup->path);

Unnecessary %m here.

> +                               /* Keep the original inode available for =
recovery. */
> +                               backup->preserve_backup =3D true;
> +                       } else {
> +                               ERR(sh,
> +                                   "Could not remove new final policy fi=
le %s: %m.",
> +                                   dst);

And here.

> @@ -2019,12 +2097,24 @@ static int semanage_install_final_tmp(semanage_ha=
ndle_t *sh)
>                         goto cleanup;
>                 }
>
> +               /* Keep the original inode, including a symlink itself. T=
he new
> +                * file replaces dst by rename, so no policy payload is c=
opied
> +                * to make the backup. */
> +               if (linkat(AT_FDCWD, dst, AT_FDCWD, backups[i].path, 0) =
=3D=3D 0) {
> +                       backups[i].has_original =3D true;
> +               } else if (errno !=3D ENOENT) {
> +                       ERR(sh, "Could not back up final policy file %s: =
%m.",
> +                           dst);

And here.

> @@ -2164,11 +2262,10 @@ static int semanage_commit_sandbox(semanage_handl=
e_t *sh)
>                 retval =3D -1;
>                 goto cleanup;
>         }
> -       if (semanage_install_final_tmp(sh) !=3D 0) {
> -               /* note that if an error occurs during the next three
> -                * function then the store will be left in an
> -                * inconsistent state */
> +       if (semanage_install_final_tmp(sh, backups, &reload_attempted) !=
=3D 0) {
>                 int errsv =3D errno;
> +               bool active_restored =3D false;
> +
>                 if (semanage_rename(sh, active, sandbox) < 0)
>                         ERR(sh, "Error while renaming %s back to %s.", ac=
tive,
>                             sandbox);
> @@ -2176,7 +2273,12 @@ static int semanage_commit_sandbox(semanage_handle=
_t *sh)
>                         ERR(sh, "Error while renaming %s back to %s.", ba=
ckup,
>                             active);
>                 else
> -                       semanage_install_final_tmp(sh);
> +                       active_restored =3D true;
> +
> +               if (semanage_restore_final(sh, backups) =3D=3D 0 &&
> +                   active_restored && reload_attempted &&
> +                   semanage_reload_policy(sh) !=3D 0)
> +                       ERR(sh, "Could not reload the restored final poli=
cy.");

If renaming active back to the sandbox fails, the final files can all
be restored, leaving no backup links.
I still saw the unrelated commit discard the good previous store and
publish a binary containing both rollback_test_t and the unrelated
type.

Please persist the incomplete transaction state independently of the
links, and recover or refuse a new transaction before it copies active
or deletes previous. Please describe how an admin can recover in the
error message.

> diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
> index 5c2d2e67f..dd8315410 100644
> --- a/libsemanage/tests/Makefile
> +++ b/libsemanage/tests/Makefile
> @@ -30,9 +30,9 @@ clean distclean:
>         rm -f test-stale-linked
>         rm -f test-genhomedircon-user-home
>         rm -f test-genhomedircon-default-root
> -       rm -f test-pending-user
> +       rm -f test-pending-user test-final-rollback
>
> -test: all test-genhomedircon-parent test-ro-store-policydb test-read-loc=
k-release test-install-stale-disabled test-ro-store-clear test-genhomedirco=
n-user-home test-genhomedircon-default-root test-pending-user
> +test: all test-genhomedircon-parent test-ro-store-policydb test-read-loc=
k-release test-install-stale-disabled test-ro-store-clear test-genhomedirco=
n-user-home test-genhomedircon-default-root test-pending-user test-final-ro=
llback
>         ./$(EXECUTABLE)
>         ./test-config-empty
>         ./test-genhomedircon-parent
> @@ -42,6 +42,7 @@ test: all test-genhomedircon-parent test-ro-store-polic=
ydb test-read-lock-releas
>         ./test-install-stale-disabled
>         ./test-ro-store-clear
>         ./test-stale-linked
> +       ./test-final-rollback
>         ./test-genhomedircon-user-home
>         ./test-genhomedircon-default-root
>         ./test-pending-user
> @@ -72,7 +73,7 @@ test-install-stale-disabled: regression/test_install_st=
ale_disabled.c ../src/lib
>  test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage=
.a
>         $(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
>
> -test: test-stale-linked
> +test: test-stale-linked test-final-rollback

We don't need to add it to both places, either will do.

> diff --git a/libsemanage/tests/regression/test_final_rollback.c b/libsema=
nage/tests/regression/test_final_rollback.c
> new file mode 100644
> index 000000000..40ef48d71
> --- /dev/null
> +++ b/libsemanage/tests/regression/test_final_rollback.c
> @@ -0,0 +1,283 @@
> +static void check_partial_install(void *data, semanage_handle_t *sh,
> +                                 const char *fmt, ...)
> +{
> +       struct partial_install *result =3D data;
> +
> +       if (semanage_msg_get_level(sh) =3D=3D SEMANAGE_MSG_ERR &&
> +           strcmp(semanage_msg_get_fname(sh), "semanage_install_final_tm=
p") =3D=3D 0 &&

This is the second line that make check-format rejects.

> +int main(void)
> +{
> +       semanage_handle_t *sh;
> +       struct contents old_policy, old_contexts, old_active, calls;
> +       char *policy, *contexts, *active, *blocked_tmp;
> +       const char *final_files[3];
> +       char *stale[3];
> +       size_t stale_warnings =3D 0;
> +       char path[PATH_MAX];
> +
> +       setup();
> +       sh =3D begin(0);
> +       assert(semanage_module_install_file(sh, "test_handle.cil") >=3D 0=
);
> +       assert(semanage_commit(sh) >=3D 0);
> +       policy =3D strdup(
> +               semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_KERN=
EL));
> +       contexts =3D strdup(
> +               semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_FC))=
;
> +       active =3D strdup(semanage_path(SEMANAGE_ACTIVE, SEMANAGE_STORE_K=
ERNEL));
> +       assert(policy && contexts && active);
> +       disconnect(sh);
> +       old_policy =3D read_file(policy);
> +       old_contexts =3D read_file(contexts);
> +       old_active =3D read_file(active);
> +
> +       sh =3D begin(1);
> +       assert(semanage_module_install(sh, extra_policy, strlen(extra_pol=
icy),
> +                                      "extra", "cil") >=3D 0);
> +       assert(semanage_commit(sh) < 0);
> +       disconnect(sh);
> +       make_path("/calls", path);
> +       calls =3D read_file(path);
> +       assert(calls.length =3D=3D strlen("load\nload\n"));
> +       free(calls.bytes);
> +       assert(matches_file(active, &old_active));
> +       assert(matches_file(policy, &old_policy));
> +       assert(matches_file(contexts, &old_contexts));
> +
> +       /* file_contexts is installed before policy. Block only the latte=
r. */
> +       assert(asprintf(&blocked_tmp, "%s.tmp", policy) >=3D 0);
> +       assert(mkdir(blocked_tmp, 0700) =3D=3D 0);
> +       struct partial_install partial =3D { contexts, &old_contexts, fal=
se };
> +       sh =3D begin(1);
> +       semanage_msg_set_callback(sh, check_partial_install, &partial);
> +       assert(semanage_module_install(sh, extra_policy, strlen(extra_pol=
icy),
> +                                      "extra", "cil") >=3D 0);
> +       assert(semanage_commit(sh) < 0);
> +       assert(partial.copy_failed);
> +       disconnect(sh);
> +       assert(rmdir(blocked_tmp) =3D=3D 0);
> +       free(blocked_tmp);
> +       calls =3D read_file(path);
> +       assert(calls.length =3D=3D strlen("load\nload\n"));
> +       free(calls.bytes);
> +       assert(matches_file(active, &old_active));
> +       assert(matches_file(policy, &old_policy));
> +       assert(matches_file(contexts, &old_contexts));
> +
> +       /* A failed transaction must also restore the absence of a file. =
*/
> +       make_path("/original-contexts", path);
> +       assert(rename(contexts, path) =3D=3D 0);
> +       sh =3D begin(1);
> +       assert(semanage_module_install(sh, extra_policy, strlen(extra_pol=
icy),
> +                                      "extra", "cil") >=3D 0);
> +       assert(semanage_commit(sh) < 0);
> +       disconnect(sh);
> +       assert(access(contexts, F_OK) < 0 && errno =3D=3D ENOENT);
> +       assert(matches_file(policy, &old_policy));
> +
> +       /* Leave the hard links an interrupted commit would leave behind.=
 */
> +       final_files[0] =3D policy;
> +       final_files[1] =3D contexts;
> +       final_files[2] =3D
> +               semanage_final_path(SEMANAGE_FINAL_SELINUX, SEMANAGE_SEUS=
ERS);
> +       assert(rename(path, contexts) =3D=3D 0);
> +       for (size_t i =3D 0; i < sizeof(stale) / sizeof(stale[0]); i++) {
> +               stale[i] =3D final_backup_path(final_files[i]);
> +               assert(link(final_files[i], stale[i]) =3D=3D 0);
> +       }
> +       make_path("/allow", path);

Here each link still names the installed inode. Please also test
failure to restore an existing file, a previously absent optional file
and the active directory, then retry from a fresh handle and check
what reaches the loader and label lookups.
