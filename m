Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CCB606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K2scRABB;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=npWZu9gE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5190360658;
	Mon, 30 Nov 2026 07:17:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wdmIIekMKyWE; Mon, 30 Nov 2026 07:17:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3FBA260600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023056;
	b=RY2JRrrMAp/5lzb0ncIi7GPOnzxjSVLrRQ83x4gqeabBqqb+Mw2CoR+GAwuAiQux/XEr
	 2LgkMRx5WdQZWu30b79eEseR1OS/PMib43lsgJtlEiOhb+v6W7lvGLixBASLY33O49taY
	 d8gT7sa3jQ64TCdjK5/h/rvQUzSjgnnUJQeKoYAVpukIG51Jc9hopmUFazf5MtxUHpMAh
	 cBRUMUf8jtAxUoz0TKM51uIOzwSuOyRCY84XwOr0Uc00LmLp0RbaCr/y39Fq/ADJ7yWCE
	 l2YzsZVc763qik0FGCyqk43gJ8YmM2Cd2yGMmNod4LVdETTEOxFhAT0nIE97djoKTcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:Cc:Subject:User-Agent:References:In-Reply-To:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/mJzo9M3E+HaksMLnwCR/bxUnlw/1H8Cc5fhDXy6gEs=;
	b=V2e2Vn6LjmFFmkN78u3beAZNiR69pMF1TBymzeFGpc/US0nNSLEIyFuhYZDJQ8z7g7cT
	 7tdJjJ6AmFQkz/UHEWC3PIl3QdDAliZO6lV+xIEEoCwYtVLAqGkAYNBfknSi3kVe6h3bH
	 ZQo/zTr/oUwu2pgKRFX+n6FV382ZVY2cTT2u3KbNPBICiuogDroJldcZea1vWNnzs2FfU
	 176eVL+UsalOtaBHSQRmlCy+jN5xGhprVkMRsBO0KJtye9jxNoUE9ecWkE5jKKEqQlHQn
	 VrwsmKFuG8QpWNU+PKP7bkSJDoyvVdIIF1ocJtuGjda7SmYjNLM2kc535CN1yrr3C2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023056;
	bh=/mJzo9M3E+HaksMLnwCR/bxUnlw/1H8Cc5fhDXy6gEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K2scRABB2mJjtXC5tTs31EG+wd/8kKEZp9VKJdcF8pDmtwD93XDi8KFJPmVeLFiOr
	 mf2aCJXfOG2DSkIJtD19hw4cu7epc6V9IJYd6Xd4QKyrvPr03E1iXv1hFYz74mIsoj
	 uGUvOwkZ6MrwCeOuq7V6SlHdSNOJYbVraRzCG/cSGWM0CPhkmLcgCBxsA25T0GxMkF
	 13iPbVfkR9Od96jmezvLi4z3vd68IlkDqC18Ee/hPj1Bv2iv60lpKoXMIdYmZTftCe
	 PuyCAEWPoc357dL03v+G3FZCBet4eOGv/ZTOtbPMJWFygcejwfthMry6HJeTtQJHUm
	 qKhgYNVP8MxNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FBA260600;
	Mon, 30 Nov 2026 07:17:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C67E49D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:56:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F24C740063
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:56:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E0kQjbnvBYG6 for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 20:56:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3DBBC4005D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::ee"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::ee; helo=mta0.migadu.com;
 envelope-from=funderscore@postmarketos.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=postmarketos.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=postmarketos.org header.i=@postmarketos.org
 header.a=rsa-sha256 header.s=key1 header.b=npWZu9gE
Received: from mta0.migadu.com (out-238.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::ee])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3DBBC4005D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 20:56:20 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=th7Io4iyHdp//wOvY/ljbI5GwElfx3hppVjUSInK2To=; 
 c=simple/simple; d=postmarketos.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795899378; v=1; x=1796504178;
 b=npWZu9gEip62hO9Qauuopl6y93fQ0Y0ySvpsxXvnXRVhifz4ZSEFfAssPQSz5aSJv1bNy04X
 Czv5yLrab2+91o6e83+TDeOjc9ooEmep32GlI/3LUgcYEjR+c6/eXtTlpyefTWa1NaXaG90VpCm
 WGJ2Vk/nIufBrqyBJu1QAM/MFbWLhkN9UoLslKLyrrg3V6+XKQzSt78A2kWJbzL8/TJrtW3rJ31
 I7Qo2Wrt8n+6fbWfRKt+GSTqY2wB6RzeTAfNG29tyrvOuYAPQuIYGrQizkDba+v9Qkt5AYkL44c
 QEeGLxptldSs214FVIdGxSCc16UQyMvOM4js4W7m5wPVw==
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 238554cc429328bf;
 Sat, 28 Nov 2026 20:56:18 +0000
X-Mizu-Trace-ID: 238554cc429328bf
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 20:55:14 +0000
From: Ferass El Hafidi <funderscore@postmarketos.org>
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexey Charkov <alchark@flipper.net>,
 Casey Connolly <casey.connolly@linaro.org>,
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 J=?UTF-8?B?w7Y=?=rg Sommer <joerg@jo-so.de>, Johan Jonker <jbx6244@gmail.com>,
 Denis Mukhin <dmukhin@ford.com>
Subject: Re: [PATCH] block: add legacy block support for TPL
User-Agent: meli/0.8.13
References: <20261109-legacy-block-tpl-v1-1-aeee138e9288@postmarketos.org>
 <CAC928HZLjxgkuoyMaZa8jFimiVPTGX+hkuN6dppCJeFja9axYA@mail.gmail.com>
 <tp61ew.2jah7hm6wep6j@postmarketos.org>
 <tp63eh.1vrvzthhsnbk9@postmarketos.org>
 <CAC928HbjpZvm+ytSDg_GwWBbo4u10C4OGckOtg==5tP8ohLFCA@mail.gmail.com>
In-Reply-To: <CAC928HbjpZvm+ytSDg_GwWBbo4u10C4OGckOtg==5tP8ohLFCA@mail.gmail.com>
Message-ID: <tp8ctp.xhm7hemp35sv@postmarketos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset=utf-8; format=flowed
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

On Sat, 28 Nov 2026 09:54, Massimo Pegorer <massimo.pegorer+oss@gmail.com> wrote:
>Hi Ferass,
>
>Il giorno ven 27 nov 2026 alle ore 16:37 Ferass El Hafidi
><funderscore@postmarketos.org> ha scritto:
>> On Fri, 27 Nov 2026 14:51, Ferass El Hafidi <funderscore@postmarketos.org> wrote:
>> >Hi Massimo, sorry for the delay ^^
>> >
>> >On Mon, 09 Nov 2026 19:51, Massimo Pegorer <massimo.pegorer+oss@gmail.com> wrote:
>> >>Hi,
>> >>
>> >>Il giorno lun 9 nov 2026 alle ore 09:01 Ferass El Hafidi ha scritto:
>> >>>
>> >>> Legacy block support is only selectable for SPL. However it is
>> >>> useful in TPL too, where the full block driver (with DM and whatnot)
>> >>> will not fit.
>> >>> Add a TPL_LEGACY_BLOCK kconfig option to enable legacy block support in
>> >>> TPL. Note that it is hidden in menuconfig (just like the SPL variant).
>> >>>
>> >>> Signed-off-by: Ferass El Hafidi <funderscore@postmarketos.org>
>> >>> ---
>> >>> As I've been working on some TPL support for Amlogic I noticed that I
>> >>> could not choose the legacy block driver (while I could choose it for SPL).
>> >>> Given we only have 44K available, DM is a tight fit there so I'd rather not
>> >>> enable it where possible to save space.
>> >>>
>> >>> Adding the ability to select the legacy block driver in TPL seemed like
>> >>> a good option for the same reasons it is already available for SPL
>> >>> builds. And indeed it works just fine there too.
>> >>> ---
>> >>>  disk/Makefile          |  4 ++--
>> >>>  drivers/Makefile       |  7 ++++++-
>> >>>  drivers/block/Kconfig  | 12 +++++++++++-
>> >>>  drivers/block/Makefile |  2 +-
>> >>>  4 files changed, 20 insertions(+), 5 deletions(-)
>> >>>
>> >>> diff --git a/disk/Makefile b/disk/Makefile
>> >>> index c16876e2073..18b839f6ecd 100644
>> >>> --- a/disk/Makefile
>> >>> +++ b/disk/Makefile
>> >>> @@ -10,8 +10,8 @@ ifdef CONFIG_$(PHASE_)BLK
>> >>>  obj-$(CONFIG_$(PHASE_)PARTITIONS)  += disk-uclass.o
>> >>>  endif
>> >>>
>> >>> -# Must have BLK or SPL_LEGACY_BLOCK to support partitions
>> >>> -ifneq ($(CONFIG_$(PHASE_)BLK),$(CONFIG_SPL_LEGACY_BLOCK),)
>> >>> +# Must have BLK or LEGACY_BLOCK to support partitions
>> >>> +ifneq ($(CONFIG_$(PHASE_)BLK),$(CONFIG_$(PHASE_)LEGACY_BLOCK),)
>> >>>  obj-$(CONFIG_$(PHASE_)DOS_PARTITION)   += part_dos.o
>> >>>  obj-$(CONFIG_$(PHASE_)ISO_PARTITION)   += part_iso.o
>> >>>  obj-$(CONFIG_$(PHASE_)EFI_PARTITION)   += part_efi.o
>> >>> diff --git a/drivers/Makefile b/drivers/Makefile
>> >>> index 5403206159c..989be07cd02 100644
>> >>> --- a/drivers/Makefile
>> >>> +++ b/drivers/Makefile
>> >>> @@ -74,7 +74,6 @@ obj-$(CONFIG_SPL_USB_GADGET) += usb/gadget/udc/
>> >>>  obj-$(CONFIG_SPL_WATCHDOG) += watchdog/
>> >>>  obj-$(CONFIG_SPL_USB_HOST) += usb/host/
>> >>>  obj-$(CONFIG_SPL_SATA) += ata/ scsi/
>> >>> -obj-$(CONFIG_SPL_LEGACY_BLOCK) += block/
>> >>>  obj-$(CONFIG_SPL_THERMAL) += thermal/
>> >>>  obj-$(CONFIG_SPL_UFS_SUPPORT) += scsi/ ufs/
>> >>>
>> >>> @@ -82,6 +81,12 @@ endif
>> >>>  endif
>> >>>  endif
>> >>>
>> >>> +ifdef CONFIG_XPL_BUILD
>> >>> +
>> >>> +obj-$(CONFIG_$(PHASE_)LEGACY_BLOCK) += block/
>> >>> +
>> >>> +endif
>> >>
>> >>What's the purpose of the ifdeffery? I would expect it to work with or without
>> >>ifdeffery exactly in the same way. If CONFIG_XPL_BUILD is not defined,
>> >>CONFIG_$(PHASE_)LEGACY_BLOCK becomes CONFIG_LEGACY_BLOCK which does not exists.
>> >>
>> >
>> >Yes, CONFIG_LEGACY_BLOCK does not exist. I believe there was a reason as
>> >to why the legacy block driver could not be chosen for U-Boot proper so
>> >I didn't question it. That's why there's this `ifdef`.
>> >
>> >Is it something you'd like me to change in the next revision?
>> >
>>
>> I got pointed out offlist (on IRC, thanks!) that your point might've
>> been that the ifdef is unnecessary and can be removed for the same effect. And
>> indeed your feedback makes a lot more sense that way. Sorry for the
>> misunderstanding, I'll fix that in v2.
>
>I should have been more straightforward and thus clear.
>But I had doubts that I was missing something.

No worries, I appreciate your feedback. I sent a v2 just now, let me
know of anything else.

Thanks!

Best regards,
Ferass

>
>Regards,
>Massimo
>
>>
>> Thanks a lot!
>>
>> Best regards,
>> Ferass
