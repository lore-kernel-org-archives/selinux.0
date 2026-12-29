Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542895;
	b=SpxfpZYkN5CzaiUR2RlMFj1ZZORR0IvnEC5PlZtdarTK75Sh7oh2+e9rTO08daRCZ2dU
	 9no6kqac767QkhWAgDHeRCeE4MFtqs+GShyGxifxmcszcl4lqO25vRAtYbu05gofglAFZ
	 iHkbxVycVFFu7z6GEkHKQarTaDguPZMOR1HrB5Y3Gqt8hw0/VTtrHtiYQ3nBoSF7+6lef
	 Wrhx0oGnHUow3OvR0MYqkEZAtrP6EHKXeDApN5PN7jkG8SCHzrOawyoiHTMo18acx3DZ5
	 YK13tExOngLuQMKOVcx11rgfaT3fqPBfkKSK77ekMkYgb84Z4AQNHkcKXMxIsk15NpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542895;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:X-Scanned-By;
	bh=bxB+1hzqDT0G/fzkIJ6M9vllbZbptNWyIUJp9UD++ZE=;
	b=Yqf8tT8YCWxir6Zjs3F+zJgQd+OuDH0xd6O76P+tjUfFocZVlI6WOIdYHWrPWYPmKWyq
	 4fst2rvU6lYddyhk68BKRgk53hyjbynY1iAA5+bkJFv3tZYEE7zq/xmhXbB/SD9SbGhWW
	 X3U9fFoMKfvZ0WmCaxyPSid5xlmmgY++ob006KO3Bxzz3Ue639FFz7eHIbfXDD8J4cx8O
	 Y7dWHkSK3kHoxJLkmkhEA1jRFAsGQx3fSyUQA56WNuNYw/OZT78yUGPJCZLiPb65QeqCu
	 KWocD50sVQU1ENhm7T8vW3u9iaLKExCT7QdGv+tMeQUS/GNprbBbRYIc+bNOKb6EUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hNSf6y3s;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A449606A31F
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 11:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A449606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hNSf6y3s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798542892;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bxB+1hzqDT0G/fzkIJ6M9vllbZbptNWyIUJp9UD++ZE=;
	b=hNSf6y3s/nv795Z0vvLNcgdtvPcUJ71Nc2gcyNp2FPkSuielGkZsey10MjaYdTCglbbcZt
	qz8NV+p49y+G+T9odOXC1CpQDQU8sIh2GE16HujWDog8xwSGAsubpa5Hrsk8Z0WiHJPihN
	zvuFjexttytUI3pllCxhvkhd1WNvf6A=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-183-tkqcb59vN8GkVdZuzuwkTw-1; Tue,
 29 Dec 2026 11:14:50 +0000
X-MC-Unique: tkqcb59vN8GkVdZuzuwkTw-1
X-Mimecast-MFC-AGG-ID: tkqcb59vN8GkVdZuzuwkTw_1798542889
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 37D611956096
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 11:14:49 +0000 (UTC)
Received: from plautrba-thinkpadp16vgen1.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 59BF11956087
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 11:14:48 +0000 (UTC)
From: Petr Lautrbach <lautrbach@redhat.com>
To: selinux@vger.kernel.org
Subject: ANN: SELinux userspace 3.12.2
In-Reply-To: <pjdld58gz13.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
References: <pjdld58gz13.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
Date: Tue, 29 Dec 2026 12:14:45 +0100
Message-ID: <pjdecb0gwyi.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17


corrected subject

Petr Lautrbach <lautrbach@redhat.com> writes:

> Hello!
>
> The 3.12.2 release for the SELinux userspace is now available at:
>
> https://github.com/SELinuxProject/selinux/wiki/Releases
>
> https://github.com/SELinuxProject/selinux/releases/tag/v3.12.2
>
> I signed all tarballs using my gpg key, see .asc files.
> You can download the public key from
> https://github.com/bachradsusi.gpg
>
> This is a bug fix and hardening release. It has one new library function and
> a few small additions to existing commands, but many tools and compilers are
> stricter than before. Please read the first section before upgrading.
>
> Changes that may need action
> ----------------------------
>
> Policy that is now refused:
>
> - checkpolicy, checkmodule: an optional block in the else branch of another
>   optional block is refused. Its rules took effect whether or not that else
>   branch applied. Rewrite such policy, and recompile, repackage and reinstall
>   modules that were built from it: existing binary modules keep these rules.
>
> - checkpolicy, checkmodule, secilc: an allowxperm/allowx rule whose set of
>   extended permissions is empty is refused. The rule used to be dropped, which
>   allowed every ioctl or netlink message instead of none.
>
> - checkpolicy, checkmodule, libsepol: type bounds that form a loop or have
>   more than three types above a type, the limit of the kernel, are refused,
>   also when a binary policy or module is read.
>
> - checkpolicy, checkmodule, libsepol: neverallow rules are checked more
>   completely, so violations that were accepted are now reported: for a type
>   that is written after -self in a target set, as in { lib_t -self key_t },
>   and for the other targets of a rule whose target set has self.
>
> - checkpolicy, checkmodule, libsepol: conflicting type transitions are found
>   in any order of the rules and in either branch of a conditional. A type
>   that is allowed more under a boolean than the type that bounds it is refused
>   also if the parent has a dontaudit or other rule for that access there.
>
> - checkpolicy, checkmodule, libsepol: a permissive or neveraudit statement in
>   an optional block has no effect if the block is disabled, and an optional
>   block that requires a role or a user is disabled if no enabled block
>   declares it. Types that were permissive, and rules that were in the policy,
>   only because of this are no longer.
>
> - semodule_link, libsepol: a role attribute that two modules declare is
>   refused, as a type attribute already is. Declare it in one module and
>   require it in the other.
>
> - secilc, semodule: CIL policy with any of the following is refused. Most of
>   it was compiled without a message, into a policy that could not be loaded or
>   that differed from the source:
>   - conflicting userlevel or userrange statements for a user, or a default
>     level outside of the range of the user
>   - a context with categories outside of the range of its user, unless its
>     role is object_r
>   - the same type rule under two different booleanif conditions
>   - fsuse rules with different behaviors for one filesystem
>   - a filecon for any file type beside one for a single file type and the same
>     path, also if their contexts are the same
>   - constraints that compare levels in a policy without MLS, that have l1 on
>     the right side, or that use dom, domby or incomp against a name
>   - a permissionx range with its ends swapped, an empty string where a name is
>     needed, or a netifcon for "*" or "?" alone
>   - a macro or block that "in after" adds to a macro, a tunable after a nested
>     tunableif, or a declaration in an optional block of a macro that has the
>     name of a parameter of the macro
>   - more than 65535 types and attributes
>
> - checkpolicy, checkmodule: added a warning for type sets that only exclude
>   types, such as { -foo }, which are empty and do not mean ~foo. With -E it is
>   an error.
>
> Labeling and home directories:
>
> - genhomedircon no longer takes these directories for home directories or for
>   parents of home directories, and prints a warning for most of them:
>   - a parent directory inside of a tree that the policy labels, e.g.
>     /var/www/html
>   - the home directory of a user, because the home directory of another
>     account is inside of it
>   - the home of a login that is itself a parent of home directories, such as
>     /home
>   - the home of a member of a mapped group, if the policy has a file context
>     for it, as for service accounts
>   If a site relies on such a parent directory, name it with HOME= in
>   /etc/default/useradd or make it equivalent to /home with
>   "semanage fcontext -a -e /home DIR".
>
> - The digests that restorecon -D and setfiles -D store now depend on the order
>   of the file context entries and on <<none>> entries. Most of the stored
>   digests no longer match, so the first run with -D after the upgrade checks
>   all files again.
>
> - Regenerate file_contexts.bin files with sefcontext_compile, or rebuild the
>   policy with "semodule -B". Files compiled by earlier releases can still be
>   read, but may miss a match for some expressions, and files compiled by
>   libselinux 3.8 to 3.11 lose the speed of precompiled expressions.
>
> - setfiles -r: a root directory that cannot be resolved is now a fatal error.
>
> - setfiles, restorecon, fixfiles: a directory excluded with -e or in
>   fixfiles_exclude_dirs is now also excluded if its name leads through
>   symbolic links, contains "//" or, in fixfiles_exclude_dirs, contains blanks
>   or globbing characters. Only links of root or of the caller that no other
>   user can replace are followed; a warning is printed for others.
>
> Logins and roles:
>
> - getseuserbyname(3), getseuser(3): fail instead of using the default mapping
>   if seusers, the group database or the logins directory cannot be read. A
>   user who has no entry of their own can then be unable to log in, e.g. while
>   a network service that provides groups is unavailable. Login programs need
>   permission to search the logins directory.
>
> - newrole: if standard input is not a terminal, the command is started without
>   a controlling terminal, so that /dev/tty is not available to it. newrole now
>   refuses a terminal that is not open for both reading and writing, or whose
>   name is not a plain path in /dev.
>
> Exit statuses and output that scripts may depend on:
>
> - fixfiles: exits with the status of setfiles or restorecon in all modes. It
>   exited with 0 after a failure in most of them.
> - getdefaultcon: exits with 0 on success and 4 on failure. It was the other
>   way round for a failed lookup.
> - restorecon -c: counts the files of all pathnames, not only of the last one.
> - sandbox: exits with 128 plus the signal number if a signal ended the
>   command.
> - secil2conf, secil2tree: exit with an error if an input file cannot be read.
> - mcstransd: exits with an error status when it fails.
> - semodule_package: fails if an input file is a pipe with data. It was taken
>   for an empty file and left out of the package.
> - semodule: refuses a priority (-X) that is not a number from 1 to 999. Values
>   such as 65636 or 4O0 were taken for another priority.
> - semodule, semanage: removing or disabling the last enabled module is now an
>   error. It was ignored and reported as success.
> - setfiles, restorecon: control characters in file names are printed as a
>   backslash and three octal digits, also in the system log.
> - sestatus: prints "unknown" values on the standard output again.
> - audit2allow -d: only reads audit records from the kernel log, and no longer
>   lines with "avc:" that programs have written there themselves.
>
> Configuration that takes effect again:
>
> - semanage.conf: the programs of [verify linked] sections are run again when
>   the policy is linked, and the commit fails if one of them fails.
> - semanage.conf: when policy-version is lowered, the installed policies of
>   higher versions are removed, as one of them would have been loaded instead
>   of the new policy. The commit is refused if there is one in
>   /usr/lib/selinux.
> - /etc/selinux/config: SELINUX= is accepted with blanks before it and in lower
>   case, as SELINUXTYPE= is. Such a line was ignored and the system came up in
>   permissive mode; it now comes up in the mode that the line names.
>
> Packaging:
>
> - libsemanage: links with libpcre2-8, which is a new build dependency.
> - libsemanage: added the function semanage_fcontext_set_subs() with the symbol
>   version LIBSEMANAGE_3.12.2. The semanage command and the seobject Python
>   module of this release need it, so update them together with libsemanage and
>   its Python bindings.
> - newrole, run_init, load_policy: DESTDIR is no longer compiled into the
>   directory of the message catalogs.
>
> Other user-visible changes
> --------------------------
>
> - semanage boolean: added -d/--delete again, to remove the local customization
>   of one boolean.
>
> - semanage import: all lines are parsed before anything is changed, and if the
>   import fails later, the customizations that it has deleted are put back.
>
> - semanage import: login mappings can name SELinux users that are added by the
>   same import, "boolean -D" resets the active values, and the changes are
>   written to the audit log.
>
> - semanage export: also writes <<none>> file contexts and the SELinux user of
>   a file context, quotes login names with blanks, and writes the stored value
>   of a boolean and not one that was only set for the time being.
>
> - semanage user -m: keeps the level and the prefix if they are not given. They
>   were set to s0 and "user".
>
> - semanage: -m changes the local record if there is one, so that what was
>   customized before is kept.
>
> - semanage fcontext: -d deletes the record that the options name if a path has
>   both a file context and an equivalence. File contexts for a path that has an
>   equivalence, and equivalences with white space or with a "*" that is not a
>   whole path component, are refused, as they had no effect or broke later
>   commands.
>
> - semanage boolean -S: no longer changes the booleans of the running policy
>   when another store is given.
>
> - semanage, libsemanage: a change of a file context equivalence is part of the
>   transaction. It is no longer applied if the commit fails, and no longer lost
>   if two commands run at the same time.
>
> - libsemanage: if a commit fails, the installed policy, file contexts and
>   seusers files are put back, and not only the module store.
>
> - libsemanage: a change of an SELinux user is refused if it leaves a login
>   mapping with a range that the user does not have. It was accepted, and the
>   next rebuild of the policy failed.
>
> - libsemanage: login mapping audit records are sent when the change is
>   committed, with its result, and not when it is requested.
>
> - libsemanage: setsebool -P and semanage boolean no longer reset other
>   booleans that were changed while they ran.
>
> - semodule --refresh: notices changes of handle-unknown, expand-check,
>   multiple-decls and optimize-policy in semanage.conf. The first --refresh
>   with the new library links the policy once more.
>
> - semodule: can be interrupted while it waits for the lock of the policy store
>   (regression in 3.12).
>
> - fixfiles: -N and -B, and the bind mounts of -M, honor fixfiles_exclude_dirs.
>
> - fixfiles: a full relabel uses the file contexts of both /etc/selinux and
>   /usr/lib/selinux, as restorecon does.
>
> - fixfiles -M: shows which file system is being relabeled. The progress is
>   shown as a percentage for each file system, as it is by setfiles and
>   "restorecon -x" for the root of a mount.
>
> - setfiles: an empty string as the spec_file stands for the default file
>   contexts, as restorecon uses them.
>
> - setfiles, restorecon -x: label all files of an overlayfs mount, not only the
>   directories, if its layers are on different file systems.
>
> - setfiles, restorecon: "*" and ".*" no longer match "." and "..", which
>   relabeled the parent directory.
>
> - libselinux: file context lookups that differ from those of 3.7 and earlier
>   are corrected: the last of several entries for a literal path is used, a
>   later entry overrides a matching <<none>> entry, and expressions with an
>   optional separator or an alternation at the start are always found.
>
> - restorecond: uses new file contexts after they have changed, and notices
>   when restorecond.conf is replaced by a rename.
>
> - sandbox: -Y implies -X. "sandbox -Y" alone used the wrong type and exited at
>   once with the policy of some distributions.
>
> - sandbox -X: in a Wayland session, programs are directed to the X server of
>   the sandbox (regression in 3.12).
>
> - sandbox, seunshare: the sandbox has a /proc of its own PID namespace, where
>   the policy allows to mount it. Ctrl-C ends the sandbox again, and SIGTERM,
>   SIGQUIT and SIGHUP end it with all its processes.
>
> - newrole: restores the label of the terminal when a signal ends it.
>
> - open_init_pty: passes the end of its input on to the program, restores the
>   terminal when a signal ends the program, and can be run with its output
>   redirected.
>
> - chcat: names that stand for several categories, users and files with more
>   than 25 categories and files above s0 are handled.
>
> - mcstransd: starts if an Include line matches no file, and handles base
>   classifications, modifiers, white space and several domains of setrans.conf
>   as documented.
>
> - audit2allow, sepolgen: know the newer file permissions and the messages of
>   newer kernels, see rules in conditional blocks and access that interfaces
>   grant through attributes, and only suggest an interface that adds write
>   access to a denied read if no other one matches.
>
> - sepolicy generate: a single port above 1023 that has no type gets a type of
>   its own, as a lower one does, instead of access to all unreserved ports.
>
> - sepolicy gui, system-config-selinux: ask before SELinux is disabled,
>   schedule a relabel when it is enabled, do not change the policy type without
>   a relabel, revert only the selected boolean, and show errors that were
>   hidden.
>
> - dbus, system-config-selinux: work if the configuration file is only in
>   /usr/lib/selinux.
>
> - secilc, secilcheck: read CIL from a pipe, which was taken for an empty file.
>
> - secilcheck: warns of a neverallow rule on an attribute without types.
>
> - checkpolicy, checkmodule: -U is applied to a binary policy or module, whose
>   value is otherwise kept.
>
> - libsepol: neverallowxperm rules are no longer reported as violated if an
>   allowxperm rule outside of the conditional already limits the access.
>
> - libsepol: added a warning for a type that is allowed extended permissions
>   that the type that bounds it is not.
>
> - Extended many manual pages, among them restorecon(8) and setfiles(8) on
>   digests, newrole(1) and securetty_types(5) on terminals, sandbox(8),
>   seunshare(8), semanage-import(8) and selinux_status_open(3).
>
> Changes for applications that use libselinux
> --------------------------------------------
>
> - selinux_set_mapping(3): the documentation no longer advises to call the
>   function again from a policy load callback. It is not thread-safe and should
>   be called once, during startup.
>
> - selinux_check_access(3), selinux_check_passwd_access(3): allow unknown
>   classes and permissions in permissive mode, also if the policy has
>   deny_unknown set, as the kernel does.
>
> - string_to_security_class(3): sets errno to EINVAL only if the policy does
>   not define the class, and otherwise to the error of the lookup.
>
> - selinux_raw_context_to_color(3): fails with ENOENT if mcstransd is not
>   running, as documented. It returned the context as the color.
>
> - context_new(3): refuses a context that ends after its role.
>
> - matchpathcon(3): fails for a path that may exist but cannot be resolved.
>
> - selinux_restorecon_xattr(3): does not follow symbolic links. Call
>   realpath(3) first if they should be resolved.
>
> - selinux_status_updated(3): repeats callbacks that have failed, and reports
>   each change of the enforcing mode, whatever the mode of the AVC is.
>
> - Translations of mcstransd are kept for at most a second, so that
>   long-running programs notice a change.
>
> - get_ordered_context_list(3), get_default_context(3) and related functions:
>   fail if a context cannot be checked for another reason than the context,
>   instead of leaving it out or returning the failsafe context.
>
> - The Python function selinux.install() only relabels what it has moved, not
>   the whole destination directory.
>
> Other fixes for regressions in 3.12
> -----------------------------------
>
> - setfiles -r: accepts a root directory that is a relative path or contains a
>   symbolic link, "//" or "/./".
> - setfiles, restorecon, restorecond: work under a seccomp filter that refuses
>   openat2(2), as in some containers.
> - libsemanage, semanage: work with a store that has a local record for port 0,
>   and can delete it.
> - libsepol/cil: compile policies of more than about 524,000 statements.
> - libsemanage: do not use the parent of the target of an equivalence for a
>   single home directory as a parent of home directories.
> - libsemanage: do not hang if a module compiler writes its output while it
>   reads its input.
> - libsemanage: several fixes for ro-store-root.
> - libselinux: fix a crash at the exit of programs with several threads.
> - semanage: refuse equivalences with "*" that libselinux does not accept
>   (bsc#1297098).
> - libsemanage: fix the build with musl.
>
> Other bug fixes
> ---------------
>
> - checkpolicy, checkmodule, libsepol: permissive and neveraudit statements,
>   ranges of users, and required roles and users honor disabled optional
>   blocks.
>
> - checkpolicy, checkmodule: bounds of a type that is named by an alias,
>   defaults of booleans that are declared after a require statement, nlmsg
>   ranges and named type transitions for self are compiled as written.
>
> - libsepol: many fixes for the conversion of modules to CIL (semodule -i of
>   .pp files, checkpolicy -C, checkmodule -C). Among others, the types of a
>   role that excludes a type were lost, the wrong branch of a disabled optional
>   block was written, and similar module names could give conflicting names in
>   CIL.
>
> - libsepol, libsepol/cil: many fixes for policy.conf output (checkpolicy -F,
>   secil2conf) and for the CIL trees that secil2tree writes.
>
> - libsepol/cil: context rules that differ only in their categories, and
>   genfscon rules that differ only in the file type, are no longer taken for
>   duplicates.
>
> - libsepol/cil: genfscon and netifcon patterns are ordered so that the most
>   specific one is used.
>
> - libsepol/cil: fixes for templates in inherited blocks, in-statements for
>   disabled optionals, macro arguments, copied classes, deny rules and
>   tunables.
>
> - libsemanage: genhomedircon reads /etc/login.defs, /etc/default/useradd and
>   /etc/shells as other programs do, uses all members of a mapped group,
>   matches file contexts as libselinux does, and does not fail if a name
>   service is unavailable.
>
> - avcstat: reads the statistics of all CPUs.
>
> - matchpathcon -V -f: verifies against the given file.
>
> - semodule_unpackage: creates or empties the file for the file contexts if
>   the package has none.
>
> - libsemanage: records and numbers that could not be read back, or that were
>   silently cut off, are refused.
>
> - Added a large number of regression tests. "make test" now also covers dbus,
>   gui, mcstrans, policycoreutils and restorecond.
>
> Security/hardening changes
> --------------------------
>
> - sandbox, seunshare: hardened against programs in the sandbox. A program can
>   no longer answer the question whether to save a file, have files copied into
>   a later sandbox through a symbolic link that it left in a -H, -T or -R
>   directory, open the temporary directories to other users, or change the
>   permissions of a file that is saved. With
>   -M, -X or -Y, its processes end with the sandbox. -W and -P only mount
>   sockets.
>
> - newrole: the name of the terminal and the contexts in audit records cannot
>   be used to forge fields, and a command run by "newrole -l" cannot use a
>   terminal that was neither checked nor relabeled.
>
> - unsetfiles -r, restorecon_xattr, selinux.chcon() in the Python bindings: a
>   user who can change a tree that is being processed can no longer redirect
>   them to files outside of it with a symbolic link.
>
> - restorecond: refuses paths with "." or ".." components, so that a home
>   directory from a directory service cannot have other files relabeled.
>
> - restorecon: customizable types are honored if the process runs low on file
>   descriptors, and an interrupted run does not leave a digest that hides files
>   which still have to be relabeled.
>
> - audit2allow -R -M, sepolicy interface -c: build in a private directory, so
>   that files that others have placed in the current directory are not used.
>
> - audit2allow, sepolgen: names taken from audit messages cannot turn off
>   comments in the generated policy.
>
> - genhomedircon: an account from a directory service with a home directory
>   such as /home, or below a directory that the policy labels as a tree, no
>   longer changes the labels of the files of others there.
>
> - libselinux: user names that look like a group entry ("%name") or like
>   __default__ do not match these entries of seusers.
>
> - libselinux: errors in class lookups and at program start are not taken for
>   an unknown class or for a system without SELinux.
>
> - mcstransd: clients that do not read their responses or stay connected can no
>   longer block others.
>
> - libsepol: refuse type bounds that loop when a policy is read, which
>   exhausted the stack, and fix several memory errors after failed allocations.

