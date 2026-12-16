Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F2D606A338
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 10:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NZvL6OJv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmiFSNFg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BDAD40DF5;
	Wed, 16 Dec 2026 10:32:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cRpyq2s3ZR13; Wed, 16 Dec 2026 10:32:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AAC640DFA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797417146;
	b=fXclzJJJrd97Gl2IuufemvW+aObsNUb/iObkri+5Aeqrn1FqtBW7agqamDsy7WQ5NKeC
	 lXXjo3HWgwHoXNy5pduKxWGYlhA5lv1fwwR6+D6+htWAWnMa1y2T2nS7b33MoGqfaanIf
	 yun4kfu9teLuiNdWa5v936v7WG4PyVnd8Y+tNGknsN9YgmJ1RnKAtEaW2x5AJtG+jFDdg
	 cr+XBvzG3J9JPCyjvCWBlxsEjAQrIkuaqbhrph/t0u88p+V/0ajPJUxEPR8Vrc5ydxfHT
	 IoygOPB3KGgBGOyjAwdGmg+DW/wF6jRONZQUX+jdWYml4II8vxVp3iPF06DPoSy4bJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797417146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WvuSamWoIkT/ExoPEQqJ7+k8F3fWKZpE6IX3cFzIjPc=;
	b=KobNINI6MagNH3nrzgDis193xPzqUtdvei+3v7cp+6rd25M1sqKEDtj0DegU8gPN1CQ/
	 19LjakOezptNkg78ZzDctpDoz8Ecb0t4+yswljOAnubzFxdrA+Nlpu7H1rx9Zmxs64PYs
	 rQsUtPEMKPVcK0g6mvApA0D0hKjRAKffhKAGHdlYBQT3HjV4r+tKNM6+hzVOpxRJY483y
	 XsvzT3xt00ibmZghHNeQf/PfZ46/gsb17unOgcN00goAIn1f9zOpsZKvftaUvhuNxxF0N
	 ieK5olOyNTj0QB+hi2AiU1Roc+F5A14q/gRtzEpUSo3s7DH4RMIymt8sVUDgC5f9xAQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797417146;
	bh=WvuSamWoIkT/ExoPEQqJ7+k8F3fWKZpE6IX3cFzIjPc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NZvL6OJvTjl54aaaWu7Pk/2/dUdfGCZpKfRo2KfUVFKnE5TpmyYR4+IBrXAChQYGW
	 JUkG1d2pQnRdyrTMFqheGIy/a7ZImtCXeQlZpZnadWz5WPvIuGnRNcGTuvvM89ixqh
	 CEDlnKLeQqoPz+z1WNViQHfftyjBPUEVjws3LveQQQP2yElVYFcHlTlhy2bW94TmkL
	 vnEkumk+Nctq/jKhx8UvaLqrF9vzqNAC5Geqm2PCnjjNj8AsqcrTFPFF09GUZWeH/K
	 Tgj5ex/7GTcCIIVXaDrdpXYuAIXTRrQDk20IlckRlPkSiOaebLPtydnKLvD2GMGRuk
	 sSs4k3e5CTB+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5AAC640DFA;
	Wed, 16 Dec 2026 10:32:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D6CB7111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:32:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C8156400F1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:32:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n6Aq6U7MvePc for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:32:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B4A3E40103
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZmiFSNFg
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B4A3E40103
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:32:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8D17F41AA6;
 Wed, 16 Dec 2026 10:32:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFAA1F00936;
 Wed, 16 Dec 2026 10:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797417142;
 bh=WvuSamWoIkT/ExoPEQqJ7+k8F3fWKZpE6IX3cFzIjPc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=ZmiFSNFgLTpfEOAhsOZIFGTBwdMwu3V4Ph6qWEfWT0aA/23uXYLYm3k0lQLY1B/qW
 8ywwzmP9usyIZMgJJTwfon6aU7ncgoQAoks794ku4h4IwJ1pv+LMN9oYXEfNmkgpRD
 yij9JD0mHduAIpAtNp4GWk10O9dcSr+/gSx/KU+a61l6KuyAMwo6EU0xbW0BXhNA7C
 1apya08hkKkt5c+NdUkOvXl0PqQ1CCWivxuqi/3gYvDirV7xNWVD68umK7DLiFmzE7
 v0u2dL15TOhEuMwZ7uwXbAAqwrZNaCMcOT8pH6ENJcNBE0hmbgzyFL1legfuwY8Cit
 63UTYueD030Bg==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: =?utf-8?Q?B=C3=B6rge_Str=C3=BCmpfel?= <bstruempfel@data-modul.com>
Cc: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, Lukasz
 Majewski <lukma@nabladev.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>, Boerge Struempfel
 <boerge.struempfel@gmail.com>, Xu Yang <xu.yang_2@nxp.com>, Jason He
 <jason.he_1@nxp.com>, Jagan Teki <jagan@amarulasolutions.com>, Raffaele
 RECALCATI <raffaele.recalcati@bticino.it>, Simone CIANNI
 <simone.cianni@bticino.it>, Stefano Babic <sbabic@nabladev.com>, Fabio
 Estevam <festevam@gmail.com>, "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH v2 0/3] usb: ci_udc: fix a crash on a mass storage reset
In-Reply-To: <ayFwka4Vukm_kQcH@DATAMODULBOERGELINUX>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
 <179724239994.502074.1981533397872154223.b4-ty@b4>
 <xhkdb4iceoo90.fsf@mkorpers-koolstof.csb>
 <ayFwka4Vukm_kQcH@DATAMODULBOERGELINUX>
Date: Wed, 16 Dec 2026 11:32:20 +0100
Message-ID: <xhkdbpkv1ms7f.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 18:29, B=C3=B6rge Str=C3=BCmpfel <bstruempfel@data-=
modul.com> wrote:

> Hello Mattijs,
>
> On Tue, Dec 15, 2026 at 11:02:35AM +0100, Mattijs Korpershoek wrote:
>> Hi Boerge,
>>=20
>> On Mon, Dec 14, 2026 at 10:59, Mattijs Korpershoek <mkorpershoek@kernel.=
org> wrote:
>>=20
>> > Hi,
>> >
>> > On Fri, 11 Dec 2026 23:45:48 +0100, Boerge Struempfel wrote:
>> >> usb: ci_udc: fix a crash on a mass storage reset
>> >>
>> >> A Bulk-Only Mass Storage Reset during a ums transfer crashes U-Boot on
>> >> ChipIdea controllers: f_mass_storage dequeues a request the controller
>> >> still works on, and its late completion hits an empty queue. Patch 1
>> >> stops the crash, patches 2 and 3 take a dequeued request away from the
>> >> controller.
>> >>
>> >> [...]
>> >
>> > Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-=
boot-dfu (u-boot-dfu)
>> >
>> > [1/3] usb: ci_udc: ignore a completion on an empty queue
>> >       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/co=
mmit/b4527dd41bc45d3dbe76995a9cd07d9bb03316ce
>> > [2/3] usb: ci_udc: factor the endpoint flush out of ep_disable()
>> >       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/co=
mmit/f71c034050fa935804e65dd5d38d4c569459b214
>> > [3/3] usb: ci_udc: take a dequeued request away from the controller
>> >       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/co=
mmit/79163c61d095f087301577c48ac7d25c608db3db
>>=20
>> This series seems to cause issues when building SPL for imx6dl_mamoj:
>
> That is unfortunate...

I agree :(

>
>>=20
>> 2026-12-14T12:51:34Z  arm:  +   imx6dl_mamoj
>>      spl/u-boot-spl.bin exceeds file size limit:
>>        limit:  0xefa0 bytes
>>        actual: 0xf011 bytes
>>        excess: 0x71 bytes
>>      make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
>>      make[1]: *** Deleting file 'spl/u-boot-spl.bin'
>>      make: *** [Makefile:179: __sub-make] Error 2
>>=20
>> Full CI logs:
>> https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/jobs/175455
>>=20
>> To reproduce locally, you can use buildman:
>
> Thanks, I was able to reproduce the error locally.

Thank you for investigating so quickly. I appreciate your responsiveness
to handle this build error.

>
>>=20
>> $ podman run --privileged -it -v "$PWD":/src -w /src docker.io/trini/u-b=
oot-gitlab-ci-runner:noble-20251013-23Jan2026 bash
>> uboot@0e9e5f4a1594:/src$ ./tools/buildman/buildman -o /tmp -eWk imx6dl_m=
amoj
>> Building current source for 1 boards (1 thread, 14 jobs per thread)
>>        arm:  +   imx6dl_mamoj
>> +spl/u-boot-spl.bin exceeds file size limit:
>> +  limit:  0xefa0 bytes
>> +  actual: 0xf001 bytes
>> +  excess: 0x61 bytes
>> +make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
>> +make[1]: *** Deleting file 'spl/u-boot-spl.bin'
>> +make: *** [Makefile:179: __sub-make] Error 2
>>     0    0    1 /1              imx6dl_mamoj
>> Completed: 1 total built, 1 newly), duration 0:00:28, rate 0.04
>>=20
>> Could you have a look at this please? Maybe the printf()'s I recommended
>> do increase the code size too much?
>>> Could you have a look at this please? Maybe the printf()'s I recommended
>> do increase the code size too much?
>
> Sadly it's not the printf() that increases the size this much. Before
> this series, the imx6dl_mamoj SPL had only 167 bytes left in CI. The
> series adds about 280 bytes, nearly all of it in patch 3; the printf()
> accounts for only 56 of those.
>
> Maybe we can disable CONFIG_SPL_CRYPTO for imx6dl_mamoj? It is only
> implied by FSL_CAAM, but it adds 4992 bytes to the SPL. As far as I can
> see, nothing in this board's SPL uses it: the CAAM job ring is only
> probed from arch_misc_init(), which runs in U-Boot proper, and the CAAM
> node is not marked bootph-pre-ram. With it disabled, the SPL builds and
> links without any CAAM code. I can't test it on hardware though, as I
> don't have this board.

I think that makes sense, but I'm not super familiar with imx6dl_mamoj.

>
> If that is acceptable, I can send an according defconfig patch -- either
> in a separate patch or as part of this series.

If it's possible for you, I'd like you to submit a separate patch on
configs/imx6dl_mamoj_defconfig to disable CONFIG_SPL_CRYPTO. This does
needs to get reviewed and approved by the MX6DL_MAMOJ BOARD/ARM
FREESCALE IMX maintainers though. Please add me in cc so that I can
monitor the progresss on that patch.

I've added them in cc to this thread for awareness as well.

In the mean-time, I need to drop this series since I can't send PRs to
Tom with stuff that breaks the build.
I'm sorry about that.

I'll monitor the imx6dl_mamoj patch and re-apply your work as soon as it's =
possible. That might be
after the holidays (I'll be away from keyboard starting 18/12/2026-02/01/20=
27)

>
>> In that case, can you respin converting the driver to log_*() if that
>> fixes the issue?
>
> Converting to log_*() gives exactly the same size here: without
> CONFIG_SPL_LOG, log_err() ends up as the same printf(). And as the
> numbers above show, it would not be enough anyway.=20

Ah, I see, thank you for looking into it.

Thanks,
Mattijs

>
> --=20
> Best regards,
> B=C3=B6rge Str=C3=BCmpfel
>
> DATA MODUL AG
> Landsberger Str. 322
> 80687 M=C3=BCnchen
