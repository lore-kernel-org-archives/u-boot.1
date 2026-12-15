Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EF3606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E0UX0PFZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3Pcjl8s
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AAB540CEC;
	Tue, 15 Dec 2026 16:05:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jQW6hd5KfTYu; Tue, 15 Dec 2026 16:05:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 50FBF40B92
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350716;
	b=qmRHA+U2uUzAswym8j2qcLaLsr2t43d70jwOwwIUINbdP6QyjnMRs1IfX47Ev1onk+LW
	 KcwnxFFrtQ/bB1Zjsc07oOlRpMX/Ga9eykju/IOmawkrPj9Pel+USkFWDCDVwravdwKyj
	 Btvn5AFHcRmOST0I8NZRYHuEzdzffdUH9meL2x2UnKQtfbeC3D48irC1XhXO4cjXwKOd6
	 scloIFwTTL1brqlIuT8kaVRJfwzwXS5FKWiizaP183zkSPsjNOEWtJrLDSsO/4x12IM9b
	 k58PIDty2qWdh2FJ0vOkRZ1xUZId/MJgzeznv4E7hrC/3REIIju7DVM32DLuoFehL2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350716;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tAGTtiWy3rOkSO3HwHBPMJvD7jgEVibXuopxW2m2pcc=;
	b=pO3zon/+KQu5whjdckTzJheQKuaASGHrD3ijtOf4S6JK3KZnb1XF4uLxE5ayoH8u/eI/
	 EmgnTL195kdKX5bgz/aNDmWJsIoS72nc+QTyVaL8iwc/AXSXLJ026b3dBY9xGJ6IoOMMb
	 oopwrqyHCRmcgM/VhRlqgEv1ub6xAviwpM0AFsR1Kls7Eh2hweL2xLGY6NMuwHkEsnVaz
	 pAn1ANfMNVb0BX5GZGql3qrI0KKQoRYFRC6ttDpv7kVk84fqGtmVO75lPc1+j7BBZgHpq
	 d5Z+2w+T6X+sD7fU59Fnk/ahSQFJZLKTknOUyEbPmINZ8k3zke7WZ87EuS1IiT9TjGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797350716;
	bh=tAGTtiWy3rOkSO3HwHBPMJvD7jgEVibXuopxW2m2pcc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E0UX0PFZHVF5k9Kuf9eXxbT4bVfXdDNv6seJQA8C46R+AEMHIj55yvHfcgfiklDym
	 hdVQ2ENiMaoaKJZUGJRSMd8dZmixyrqqjPYoyAUHcW/Rslr14By0xcEkoowquGWuQS
	 njuVIspi0xEiVVwxeLc/+Oc5Inkr/m2KtaQFn4kIcezVRWJaB4V+87TfTr2J5BZ47x
	 8yORi7inPsMgcYVYH6T9SS9nvgfwQuv5fnWWo0UIECL+yqHgqFNxeETVo8xRxycw/K
	 JYL9qFfYr1qAluHHmk1Rf2G/DobeAvKigV2KgvWuLxxnQ8xHYFtunXlHwDwTBcTWT/
	 AlDhdVaPnYSIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 50FBF40B92;
	Tue, 15 Dec 2026 16:05:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F1CEC372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:05:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D7837810F5
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:05:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3VA_r2ZRhNtz for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:05:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 54623810A8
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Q3Pcjl8s
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 54623810A8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:05:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 40C41442C4;
 Tue, 15 Dec 2026 16:05:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A438A1F00936;
 Tue, 15 Dec 2026 16:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797350711;
 bh=tAGTtiWy3rOkSO3HwHBPMJvD7jgEVibXuopxW2m2pcc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=Q3Pcjl8sIuzsvylRiIHl0uKZQs8MHzR2HV2kTJYjfKmZO6yhTcKO43PgMjzfDAfxr
 sGNsU/EMKABzC/PRHYPANwgm+L65qeeJviIq6Omj6FI56ahl/hcgFHJ62vk0CPW7u2
 OFqJbD5qbZRNiuz2TjYQHcxxKFU/PtQVQTaVVfPXEgGLDObRR0lvhgaHFnJ09GCyq3
 qyWbl5OhZAjvTARYdkBvKYNv28WkZKNNeUyV7Ok18o9pblOJWkRlQAC6Xvpy5xdpax
 +eQQi14ooO3/f6yjuu315h7nrUDtzL7GuxdaQmDmD3bPopmc+uqVDxaLBfr64nrgZf
 cLZadxzAJfwmw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, Boerge
 Struempfel <bstruempfel@data-modul.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, Ye Li
 <ye.li@nxp.com>, Boerge Struempfel <boerge.struempfel@gmail.com>, Xu Yang
 <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
Subject: Re: [PATCH v2 0/3] usb: ci_udc: fix a crash on a mass storage reset
In-Reply-To: <xhkdb4iceoo90.fsf@mkorpers-koolstof.csb>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
 <179724239994.502074.1981533397872154223.b4-ty@b4>
 <xhkdb4iceoo90.fsf@mkorpers-koolstof.csb>
Date: Tue, 15 Dec 2026 17:05:08 +0100
Message-ID: <xhkdb1p7io7gr.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:02, Mattijs Korpershoek <mkorpershoek@kernel.org> wrote:

> Hi Boerge,
>
> On Mon, Dec 14, 2026 at 10:59, Mattijs Korpershoek <mkorpershoek@kernel.org> wrote:
>
>> Hi,
>>
>> On Fri, 11 Dec 2026 23:45:48 +0100, Boerge Struempfel wrote:
>>> usb: ci_udc: fix a crash on a mass storage reset
>>>
>>> A Bulk-Only Mass Storage Reset during a ums transfer crashes U-Boot on
>>> ChipIdea controllers: f_mass_storage dequeues a request the controller
>>> still works on, and its late completion hits an empty queue. Patch 1
>>> stops the crash, patches 2 and 3 take a dequeued request away from the
>>> controller.
>>>
>>> [...]
>>
>> Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu (u-boot-dfu)
>>
>> [1/3] usb: ci_udc: ignore a completion on an empty queue
>>       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/b4527dd41bc45d3dbe76995a9cd07d9bb03316ce
>> [2/3] usb: ci_udc: factor the endpoint flush out of ep_disable()
>>       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/f71c034050fa935804e65dd5d38d4c569459b214
>> [3/3] usb: ci_udc: take a dequeued request away from the controller
>>       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/79163c61d095f087301577c48ac7d25c608db3db
>
> This series seems to cause issues when building SPL for imx6dl_mamoj:
>
> 2026-12-14T12:51:34Z  arm:  +   imx6dl_mamoj
>      spl/u-boot-spl.bin exceeds file size limit:
>        limit:  0xefa0 bytes
>        actual: 0xf011 bytes
>        excess: 0x71 bytes
>      make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
>      make[1]: *** Deleting file 'spl/u-boot-spl.bin'
>      make: *** [Makefile:179: __sub-make] Error 2
>
> Full CI logs:
> https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/jobs/175455
>
> To reproduce locally, you can use buildman:
>
> $ podman run --privileged -it -v "$PWD":/src -w /src docker.io/trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026 bash
> uboot@0e9e5f4a1594:/src$ ./tools/buildman/buildman -o /tmp -eWk imx6dl_mamoj
> Building current source for 1 boards (1 thread, 14 jobs per thread)
>        arm:  +   imx6dl_mamoj
> +spl/u-boot-spl.bin exceeds file size limit:
> +  limit:  0xefa0 bytes
> +  actual: 0xf001 bytes
> +  excess: 0x61 bytes
> +make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
> +make[1]: *** Deleting file 'spl/u-boot-spl.bin'
> +make: *** [Makefile:179: __sub-make] Error 2
>     0    0    1 /1              imx6dl_mamoj
> Completed: 1 total built, 1 newly), duration 0:00:28, rate 0.04
>
> Could you have a look at this please? Maybe the printf()'s I recommended
> do increase the code size too much?
>
> In that case, can you respin converting the driver to log_*() if that
> fixes the issue?

Hmm Boerge seems to be out of office (I got an automated reply from
him), if I don't hear back tomorrow I'll have to drop the patches to
unblock the build. Sorry

>
> Thanks
> Mattijs
