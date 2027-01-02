Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800AF606A683
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 05:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=06u5VsQZ;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=rhagmrJa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39E47608BB;
	Sat,  2 Jan 2027 05:29:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6WhctSUI7ko9; Sat,  2 Jan 2027 05:29:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 56DD660621
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798867757;
	b=GOa/GaYvkTa3CfUBi+ZCMVSnHQ7+Vbrl0srSbhOs13lzC5+LdS2d8/1XXZvGFId9/3nt
	 nByaUkqKF+neoBZzCMQqHMaOF5NNk1IW7adLB8t1198SxByZ8YkXmC+gUI8d49obl8hph
	 +rsbr6om6rJsyug6KySAUYSWjeeprtI5nHlA7qrcc+5QgrNmrPQ4Kp62pODzxd/GYDerl
	 YiSOAFpsDtdGis98fPPJGiPN/dUr6/+5v3LuY99iVp+AoYuNQ4ZByQ6vVF+rlNzaIGeN4
	 ruIuqPsdBorJm9zbXzZcgwihKhycCdFCsN6c3rn+jAf/nr38wipyDisYhfndhMd4hVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798867757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W+TffxKPrskFDVjJWE3XWvxN3HsNCenbCwOgJX8KpiE=;
	b=dBIZlC7uYOPs+1uQ/1twLzWmDSZnFGCd9U8LZf9cTU0kGJnGkv/mOA02FM34H73//P1O
	 raiqXKnajzJeMwk4BTTqiljIixx6PrTo4PaNZc0BkMdhq5wdmz0ul/rgOaG0EiKOpqK+W
	 9r+TH1UWMQJ0uI2qACAGFq0NrRz5qG/2clUbozwdrrozkSutFxd59VEXkUraO3S8fvKLY
	 F85YMrQLY1R3A1P/lsTUy3yaAaOUcol63LqrS+cf1hl3OvsDcSJXwweZBLVAgSAbMINg3
	 rSY2o0FR+tQuG9mCb75iqv1kUqNzhDDvTmm1JVqjKMrdCRWFS8FNwJcVGpSd+X0pvRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798867757;
	bh=W+TffxKPrskFDVjJWE3XWvxN3HsNCenbCwOgJX8KpiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=06u5VsQZ4Ld4iOZ68AWSnq2eAYaM9H6lf0RkCQ1/hhrd6muI7y8KnhyjGOv/QPMGu
	 jTGBlbuG6XKMSYpK2Y3WxfJ4u4cnLHAvOy/qaZPiw1lavwQejp2jpomf0TEWc7QvbI
	 oI8O16DjA7BDS3tWiM2RzqMqkF8MJgHOGn891VQcUC4yAD2zC06aA9qRbmmr0Pqt2v
	 pWUzPNZoB/R1d/1yDc6NsQUHuGuQu/pNcQs6ega11pBs64iA7k6u4wvFAeNr3xwqi/
	 bSS/wpbhk8FmwkYU09S9Xc85/HjQ8LFffBrZ4cXzNn0R/Mj00LvRHYSjvfmXkS+iOJ
	 EB253QAFrOrsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 56DD660621;
	Sat,  2 Jan 2027 05:29:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BBF02DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 02:55:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3D38280BB8
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 02:55:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ODsVbWeVq8J for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 02:55:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AD0C780BB4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=rhagmrJa
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AD0C780BB4
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 02:55:12 +0000 (UTC)
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7FDBF3F129
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 02:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798858509;
 bh=W+TffxKPrskFDVjJWE3XWvxN3HsNCenbCwOgJX8KpiE=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=rhagmrJaTPuUA9Mc4+7/iE9ssohUGH+1SqmmZpNPflBaN0i3hxNc48GMlNlT87pdQ
 ODgQhuCP2Jg251wzYxLOLmAtc5Sj3sWvAbzYSGV40frdyBA8fCDyxDPADRuspTCCyH
 sVbxupxUYGk7bD9npENuREaUqFdBXJYYquYnCqt0t8gEDnNmIWF9OIg5sxANBHg7ht
 v3/AWhYX/64LTduUXUEzuST0nYNipSLMUrgqLuxYWknIH1xxy0OJyxVeoivpOzx/2O
 JN5P2M8OyCGwugvbsD2HJfGXqFX80y1Ajz9JhQp4WdNA0UPuSI781w6ofsFBYK9xer
 y/5PxAnnN0gxKTfp6oqrE4l0vAun5YtYpU46CEm6H+Lu1O14nep8VjhN2gZnZb8l+A
 l0iyVMb+i8Ac/X4U60s9ZShRw7vH0qREVUnwPXYCQkBHFedxN+eTdWafmU+9+SrywQ
 cW68pwGx+5PUEnapLA3N3BeSUaU8jNE5rOXMTd0FdFMCZxeDGKsW5ryG7Y9trgB34F
 b4NGRgqZompMEXWDIWOiDjR5EGjPOAZvweJhDgSNlgM4XBRq/bJW5xLEhd03/2tUmA
 R/j5DwQIj4w1w6FR/1lP+Afqtm1oxzh5tOYhsqkonrroTY3rqU5kZqg5BRSFg0SE6v
 dohiI26gi2cpfKU5KVtqQEw4=
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f82255c3ecso54082395ad.3
 for <u-boot@lists.u-boot-project.org>; Fri, 01 Jan 2027 18:55:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798858507; x=1799463307;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W+TffxKPrskFDVjJWE3XWvxN3HsNCenbCwOgJX8KpiE=;
 b=ob4J1ZHrab1VIGxgJ7o8SBtOGdIgFve1cClGzFNkTy0KpZr9Cob1G7tHk2g2gHMjkv
 Cm6QHJKFDG7y0UOI5c1Gc5rE8ZpzeopRc2KdCp53RGDYTomJwmskkHPJW34R8biyBrZA
 jKYbr6wZJ4YOPd4XLYupvxqcxz1oibrC+vhdMMJeOe+YrDwMQC0KNTZcjl9dHd2hhEqT
 imG90Q+C2X1pfMJ1aBgWNUHO3u5saDAhz0Vrh3wUqruo1fCLE5ulcLcCxyq3CxZ4qGsf
 tGIM1WKZ+9K1YLBxovYgG50ZCcKNXd1Vp82C3HWqdmfvSLh8SsJWz7IAlBJNn/WOcJah
 iHGA==
X-Gm-Message-State: AB4q+uF06qHT8LgbqgcRuLG+ROAwwPPIWtCaEKt5yNON3pFsLkvcb90o
 UmtQ5Nel8FkMdwAA4yEbwxbG+e2bIXQzQehSZMiUbAP2EsXxSATKat/hQ4U3mydW//t0f+qTd10
 XyHcjSEKodpM82gsUl1jLN5PQ0xPOry35ea28WokwbvPwOfD70rMMzH8HKEwD1S6V0VEAC+kA8C
 2c9nAfYsIbJGAobYMvvw==
X-Gm-Gg: AZFdTZdI6zHeZIlLOg9aSAZQjshdBrBYjI8GuHQ08cckrKOve2yONarnuYYwL/YE0gr
 /dUO8QykzDC7J5nmU5tnqtnGXu/VpiSADWoydeccegjy0VzBzTysnCj5ZCCgd01UqKDSEZCan2w
 159qSqUhkWkEqWwLZejl4DZ6FygtFoN5N+CQ78Qt1S6mLT3k74t2w2oviZkKGpbdKRvGsGAfk5z
 LSHVQxK/uD9Uxz7JTEJERsw3oVsNblLNrfhIxnuz1hi5jHfIB0cWhOsy8pIhOTN9DvXARCvQarG
 tM+aUkVvKdJwJ4IfOwTTOtU1I83kfffcP66dwWhmpWffaJr9i0hWdNlR+5cFtKfqaQdGXv5OHfU
 45bw4fTrmXHrFatYnycRU+cSXLyReL9a2NGPkUbkv9v0huZq75x+EdW6qI2TdeXIOOqc90UDere
 dhUzz0CSQkuumXUHOGmILDamGEAMS2KA7LPfm/xIMe3D+SbZkaikJk++GFdHQL0Cf09giqYM4n2
 93HK8WGvrF2SQxJQjk=
X-Received: by 2002:a17:902:d585:b0:2f7:6c31:278a with SMTP id
 d9443c01a7336-2f77233b2e2mr263415265ad.28.1798858507624; 
 Fri, 01 Jan 2027 18:55:07 -0800 (PST)
X-Received: by 2002:a17:902:d585:b0:2f7:6c31:278a with SMTP id
 d9443c01a7336-2f77233b2e2mr263415125ad.28.1798858507236; 
 Fri, 01 Jan 2027 18:55:07 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-fda4-47c6-e2c9-a993-efee.dynamic-ip6.hinet.net.
 [2001:b011:3808:fda4:47c6:e2c9:a993:efee])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f59ff74681sm261403935ad.50.2027.01.01.18.55.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 18:55:05 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org,
	Marek Vasut <marek.vasut@mailbox.org>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Subject: Re: [PATCH v1 1/2] arm: bootm: fix BOOTM_OPTEE build without
 ARMV7_NONSEC
Date: Sat,  2 Jan 2027 02:49:09 +0000
Message-ID: <20270102024909.3443122-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <60e965c2-45d5-45ad-a55d-671f45c143d7@mailbox.org>
References: <20261230022621.1522832-1-aristo.chen@canonical.com>
 <20261230022621.1522832-2-aristo.chen@canonical.com>
 <60e965c2-45d5-45ad-a55d-671f45c143d7@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 05:29:15 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Wed, Dec 30, 2026 at 12:25:41PM +0100, Marek Vasut wrote:
> On 12/30/26 3:25 AM, Aristo Chen wrote:

[...]

> > In an SPL with CONFIG_SPL_OS_BOOT, the call in arch/arm/lib/spl.c fails
> > in the same way. CONFIG_ARMV7_NONSEC depends on
> > CONFIG_CPU_V7_HAS_NONSEC, so a 32-bit ARM platform that does not select
> > that symbol, for example i.MX6, cannot build with CONFIG_BOOTM_OPTEE at
> > all.
> Is there any in-tree MX6 port that is affected by this, or is that some 
> new/out-of-tree MX6 port that is affected ? Does the port select 
> CONFIG_ARMV7_NONSEC ? If not, should it ?

No defconfig in the tree is affected: only warp7 and stm32mp13_dhcor
enable CONFIG_BOOTM_OPTEE, and both have CONFIG_ARMV7_NONSEC=y.

I hit it when building for the i.MX6 SabreSD and the i.MX6ULL EVK with
CONFIG_BOOTM_OPTEE added to the configuration, to start Linux through
OP-TEE from a FIT with a "tee" loadable (the path that 20861863eb30
added). The boards are in the tree: with mx6sabresd_defconfig or
mx6ull_14x14_evk_defconfig plus CONFIG_BOOTM_OPTEE, the build stops at
the implicit declaration, and with this series it passes.

They do not select CONFIG_ARMV7_NONSEC and cannot: it depends on
CONFIG_CPU_V7_HAS_NONSEC, which nothing selects for i.MX6 (i.MX7 and
i.MX7ULP have it).

I do not think they should, at least not for this:

- This boot flow does not need CONFIG_ARMV7_NONSEC: it only works in
  the secure boot mode. In the default non-secure boot mode of the
  option, boot_jump_linux() stops with "Cannot start OPTEE-OS from
  NS", and warp7 and stm32mp13_dhcor both set
  CONFIG_ARMV7_BOOT_SEC_DEFAULT=y.

- The failure does not depend on the platform. With
  CONFIG_ARMV7_NONSEC switched off, stm32mp13_dhcor and warp7 stop at
  the same implicit declaration on main, and build with this series.

- Making it available on i.MX6 has side effects. With "select
  CPU_V7_HAS_NONSEC" in ARCH_MX6, CONFIG_ARMV7_NONSEC becomes y in all
  102 i.MX6 defconfigs, and the three that I built (mx6qsabrelite,
  mx6sabresd and mx6ull_14x14_evk) fail at the link: smp_waitloop and
  smp_set_core_boot_addr are undefined. With ARCH_SUPPORT_PSCI
  selected as well they link, but then Linux is started in the
  non-secure state by default, with a PSCI that implements nothing:
  in QEMU, mx6qsabrelite comes up with one of four CPUs. So
  CONFIG_ARMV7_BOOT_SEC_DEFAULT would have to become the default for
  i.MX6 as well, and u-boot.bin of these three boards grows by about
  15 KiB, with code for the non-secure switch and PSCI that this boot
  flow does not use.

I also ran an i.MX6 build under QEMU: mx6qsabrelite with the series,
CONFIG_BOOTM_OPTEE and CONFIG_FIT, on the sabrelite machine, with a
stub in place of OP-TEE that prints how it was entered and jumps to lr
without leaving the secure state. It is entered in the secure state
(SVC mode, SCR.NS = 0) with r0 and r3 at 0, r2 at the device tree and
lr at the kernel, and Linux then boots to userspace. As the cover
letter says, I have not run this on hardware.

If you prefer, I can say in the commit message that no defconfig in
the tree is affected.

Thanks,
Aristo
