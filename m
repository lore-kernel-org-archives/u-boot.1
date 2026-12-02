Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00563606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pmjNq/K4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWrPL1mH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA52C80E1F;
	Wed,  2 Dec 2026 15:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ivC606tmlGuv; Wed,  2 Dec 2026 15:10:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B4B1B80E16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796224240;
	b=Q8SGFysYrHdHYVM2JZW52Fe41Flywiq3S5Q6MhXF4r2uUT9Ny8WisjJ+AJvcztThFIkb
	 V5EHI9Nt/Tr5/URe05nayr80KeEGc9GaL0EkGaVk1VvFpjjO5LlcIHwGlcbOcunJEEunt
	 v0pVlNOyDmRpQdAG27lT6DAG8Odt9o3FbatKrEh5TdnTJ+uiPfNlHbOekERcj4R4qsj8w
	 zhqyxY0IQ8kZCMl472eQuhAIoycjGuztwYSgR0lsOOHKkQGiMjXrSEMfNlcDjRT6Iiuuj
	 0hf3K3Xcr7J/f2Of08Ps0qT+fF4EfjBbj+x/COppTxJrgGDuqhEcDFP/oaIGgT50xDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224240;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UsPhiPbirBXsQU2VZXZs6eKJnR0/4a6T50TKhDBoaGY=;
	b=Brs6P4gNqzIGjv8joOT5+tmLMfZc6suOzGaTMHRdMC5aDlfuqAIAECNJrI04sxGH6INt
	 kGCI39GFM2swJdxFOmxG04LQTBYqIrE1mc5ibwWzkkHDXA9GjJIGQdl3+du8iHZNzfmZ2
	 rvwc42lGkFBIMXJKHownPpYPCw6GUgrMboUxS5nll8FCWXQ2oH7Cturihtfb+v5zhsoOw
	 d44sAV9wnKTbaL+dsOkvM4MiL0MSjeUTsyj7lUEJEaDUd8Ou8oudG2l2kzLDUfuiM9pm/
	 d7NPHfrQ4wYuyhEXem20nPZxsg+h6ObL9yu0Ce/MvaWbV54CL5g1BCZoYJ69vH3qlQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796224240;
	bh=UsPhiPbirBXsQU2VZXZs6eKJnR0/4a6T50TKhDBoaGY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pmjNq/K4UEfTD1CGQpVUyiSBdU+Vwu7011XqFbXLbu/jJ2ae+3HtY0o+HSthMLgyA
	 kI7i1wKQSJouqkwTJ05233jt/n5Bl7pTv1hbSWBgKKVBW3MVFpvVPlpWnICzMdw2x2
	 wIYaUtAq8momIkDaXCqNdJzapY0Ng+Uj+I3dJa5NxiOES5veHESdvqEpTEElRJC7za
	 igIn2q/tuOsGQejs/bGOGmoqoRggkMm6EQXyUErdtS4ThZeOkG0M3E9CP+pJvhlMbn
	 yDxIl9XvCM7nRcif27YYXmsQoeFA1OS9FLo1HM6iC1l+fgg9/Pi0lOTFOifYNOTtAr
	 9mUZ2rXaUWQ+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4B1B80E16;
	Wed,  2 Dec 2026 15:10:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C497F4C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:47:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B6BE2401D2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:47:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nlqj48fe5CQU for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 14:47:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 782A6401CD
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=linmag7@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=EWrPL1mH
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 782A6401CD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:47:01 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c4cac7a7d3cso1979056466b.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 06:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796222819; x=1796827619;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UsPhiPbirBXsQU2VZXZs6eKJnR0/4a6T50TKhDBoaGY=;
 b=EWrPL1mHJW3p2RF4pAqjvB8GAuDHlEKoj7fp0R+Nn+73SW3gOOyq78BBZ98otjY6nr
 R8yDZOeytaxpe0Gd723sL6A1RXXd/ZuMFfJWa5/pM+qn/B06fQukqSRruXGCClnNwkQ7
 aWN78IvECz1hYtxDUJV4eBmUFktB5qshVduV56s2sjqD25kA1QeDxwYsuKqGcKTPBOa6
 M+TwCIXCEv7jJ3mhsW7jevqlIXUMrB0NgCJH8D7gdjkV/u0Ur2wva07wqt15D7iaeLSX
 C/Ll0JmvbE8Mi2Jn5/srRxnFPkZ9+O2jwtiKXTXpYPBPm63+TwRbN9+kI9bKd9AWJa8n
 SrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796222819; x=1796827619;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UsPhiPbirBXsQU2VZXZs6eKJnR0/4a6T50TKhDBoaGY=;
 b=wym9lbpxV+Y3o2cWyQgla0JfoAO/RP78zFpibnR2hetjSYxGmsbJ1/qfWqHNQnUS5j
 ZcSMYISESSswdqCNh4vYxfg36JWoXSV+yqfvhH5+nkIafv0xoHmqtI3zEfba7hzoWk10
 y+OB3VKRoFBgpTpxc+sDXS1jQDvalQ4i3WM/cbEMnVfOcIL2AJI5kpopZLerYgrDRibF
 EFaDCR8cLndkIN0bQ4hlltIluWImNYl2LE0kGcv3y7h5eTDzVCz+SvHdQ/fIudNZ0DSU
 vwq/zJ5nSPVrbmIg1C09e+ZaTt7EdWq2Fn/wkAstn2iqS6TvgudMsBe6jIJncjm2GD6u
 17FQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFkpI0zYm98M3tMYcPPPyPO0P+mca7y8bTgPY3qCUk8+py0fexL3TGUSxFiQLOOMHm9V1dCXKU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/jLu3iLMxVGEpgWe5j+2NLGbVRSseFCxpe9A/4f6TqiuVOzNY0
 l6hIxA0FJABYg5V0RqygZofJ9kbfdhE1TXGYgEMkUqTAMTVtkbmxGhlR+UTDPgJ0AGrbEX7j7Tf
 F3SfXNhvMUiGiKpPBSByMNHq+xUqPMNI=
X-Gm-Gg: AZFdTZeyYcBFHajoRd0yvboUEpaIaD2rgLH8BGOW0h299eqmFaboaEHZSOwVuV0ZXKN
 PjjQMJM24IL4Kx3wjpdGT21z+nqioBtneZe4oJ43H3sH3odeN6UMo3bONDXfOf2tucKjSE31aty
 JmUd5wbP2pTGA8ibe9BS2mgB8X3gKWO7xIU8MHFaeTdlsOTUQHXXxhNV53YJ0m6NsEKbO/OWP8R
 AQyRM5qoeOb15WfHdM7qkhe+nUFHGxUAkH6IXnGetJZBRY3r/71wqu6NhhQ/i3lwX2qSrvtob4o
 c/BkJ/LqEXcALKFocDG2IMfnIb34Dhsa6B4HmG0iwQJd1yewJym/m7vvVsmSDe4LLI6p42iN9Sm
 Q8A4Ik2IiyPeMiowPzC71AuKhxv2ZsVmPY8iFJRZXkJibwmvNP+UzmqbacGM0WLXcg9k+eJg=
X-Received: by 2002:a17:906:38c4:b0:c49:a571:c4f9 with SMTP id
 a640c23a62f3a-c513a88af1fmr2345052366b.13.1796222819006; Wed, 02 Dec 2026
 06:46:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CA+=Fv5SOATeqdsfPoOSYBKByRNMoNFbTURSsMaKUTv_tHRhvbg@mail.gmail.com>
 <CALeDE9M_C=DqXOmQ92XY6HTxNP3bfEENgBUPu5f3G6uL7BBX5Q@mail.gmail.com>
In-Reply-To: <CALeDE9M_C=DqXOmQ92XY6HTxNP3bfEENgBUPu5f3G6uL7BBX5Q@mail.gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Wed, 2 Dec 2026 15:46:48 +0100
X-Gm-Features: Aa3M54oksFqOlkYKKjsGh6GV-JIR48LFha8SWgyRoIGLPmEjKAIQSGr9WpFfsO8
Message-ID: <CA+=Fv5R+CLEhK__MPHGVM=TEMTZJu06Kx6Apx_a0SpkuFPAsPA@mail.gmail.com>
Subject: Re: Restoring SPARC32 support in U-Boot
To: Peter Robinson <pbrobinson@gmail.com>
Cc: trini@konsulko.com, u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 02 Dec 2026 15:10:39 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter

On Wed, Dec 2, 2026 at 3:11=E2=80=AFPM Peter Robinson <pbrobinson@gmail.com=
> wrote:
>
> Hi Magnus.
>
>> I came across your 2017 patch removing SPARC support after the port lost
>> its maintainer. I've been working on SPARC32 Linux and have a
>> GR-LEON4-ITX here for testing. Would you be open to bringing SPARC32
>> back to U-Boot, starting with LEON? I'd be happy to help maintain the
>> port and test changes on the board.
>
>
> If there's a person that's prepared to be an active maintainer. The one c=
oncern I would have is around upstream Linux support, what is the state in =
Linux, is there plans to remove sparc32 [1] at all?
>

I'm prepared to take an active role as a maintainer. A while back
there were some discussions
on removing legacy sun sparc32 from the kernel (not LEON). Sun4m/d
support remains and in
fact there are patches in Andreas Larsson for-next branch that fixes
several sparc32 related
issues and even lets legacy sun boxes run modern kernels again.

https://git.kernel.org/pub/scm/linux/kernel/git/alarsson/linux-sparc.git/lo=
g/?h=3Dfor-next

>>
>> I've put together a four-patch RFC against v2026.10. It gets a serial
>> prompt in RAM with a polled GRLIB UART and timer. I've tested it in QEMU
>> on leon3_generic so reviewers can try it without the hardware.
>
>
> You would want to be testing against either the main/HEAD (2027.01-rcX) o=
r the next branch for a new architecture, at this point the earliest we cou=
ld expect it to land would be for the 2027.04 release.
>

Thanks, rebase the patch series on the u-boot's next branch. There is no
hurry so 2027.04 works fine for me.

>>
>> I also have a later prototype running on the ITX board. The factory
>> U-Boot loads it into RAM, then the new U-Boot reads a Linux kernel from
>> ext4 on a PCI SCSI disk. Gentoo reached userspace on that disk with both
>> CPUs online. The Linux handoff still uses the factory PROM services.
>>
>> Would a RAM target that reaches a serial prompt on LEON, with a QEMU
>> test that anyone can run, be a useful starting point for upstream?
>
>
> IMO it would be the minimum starting point, but a good start.
>
> Peter
>
> [1] https://lwn.net/Articles/1035727/
