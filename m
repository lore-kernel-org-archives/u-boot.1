Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2E4606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y0ICIOBR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EirGqcz2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7E7580DAC;
	Tue, 15 Dec 2026 10:02:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TZBxg6ql_aFs; Tue, 15 Dec 2026 10:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0629180C45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328962;
	b=nv53gcc15BIby1dQwaopOJ758InGmnv6bWMoHE4m6sz8Q0nljhC8hjmkD6d1RR8lg6Bn
	 xOFSCQtfNpF94hMUrdd2s4CW+meLBdUeO+R5PgLvHBtQ7ixNYd4IXmPQXg/LUftlxvM3Q
	 UwjgtF8+efw8Nqusn6tnW2ys8NyYsk5VlzwOq69wE3n1dwIwWPVoJbThWp8pcM6mpJdpJ
	 zBv1gb2k3zwC2nzjfOq/ZPapisVHfq5oKkWfTCAFnrQPMvhTMDclaNh1LF9tc5HUoft7g
	 KwD6rV13w7j3e5UAoPcVcCbAaY+TFDeZ6xhggxrmXue99MnWlgyQc8ml0cr6L9P8DxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Rxm2wsDPivEG15wjQWNACEEAuiPRVy4QOxoXrgMVoL4=;
	b=oW3Br/o6bjmzvelJ/WVCU0GENss1pJO/7Mw2quARNCvUrl+kc9avmFbTtJYDcoO1ap7k
	 yzDQcO6jzFv65I9HdUOeaIpYD3CNr8aLdVGaMfWjvManPiu3676e5zTiMRJPFbm+84KKC
	 jAnEkEJ26HXwAkVJDHzAfAG4YxReVmgTjZFp/V4OcJ3YckqYYh45TducEsv6MBbLOldqz
	 hVDfKRxwgSoud13VN6UHJRcpFNYh4zBzNP9x78SNcUDreDjBt3San8bh4tIk9NhguXQbN
	 PyA/XbOHCHOOmUD8ipkBQnSZiKfLFAvvi3ZypF5UkhqHjowA5Mo01TmCYehVOQN3LnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328962;
	bh=Rxm2wsDPivEG15wjQWNACEEAuiPRVy4QOxoXrgMVoL4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y0ICIOBR1zm8jJEew9TFlOXjulmat3YQyJQjZ/c/GgCYlGTk5zddgQrLGwNyJ/iyR
	 sqLocsieLUg/tZdrhIASimT8qD50l/wJhpSEJCZYuy9EQVJA0H9a19No6xURuIL9+D
	 8Q7c9/tjEKBn9YeBgVcDhB3TMBM9WmY52F4Rrk4UOk6LFuEWpu38jrsxFCXAkNPhGN
	 qcAFxJb1hkENhhj9HBX1pukNPoYMX4OrSEJPgsEeDP2hIyLk16ZanaMIgmN+Gw8Xhx
	 dcJhqPssweazES8VCkrFwguuiVm7fuJLoIAf3V/cexDmCF+3DPkf9hV6ReP780oEih
	 kLz3EQYEuSZBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0629180C45;
	Tue, 15 Dec 2026 10:02:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 36DA325C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:02:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 28D4E607FE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WtzRA_-OcAbM for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 36436607F2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EirGqcz2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 36436607F2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:02:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D51A45012;
 Tue, 15 Dec 2026 10:02:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6EA1F00936;
 Tue, 15 Dec 2026 10:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797328958;
 bh=Rxm2wsDPivEG15wjQWNACEEAuiPRVy4QOxoXrgMVoL4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=EirGqcz2RKpJyc4oy73hyK9I91w7XfSiPr0cVFohpLtBCabp4ThTDm/4BrGMCnKcM
 2CNOxi0lfhBUia/ystnV5u9XQTdeERCv0Jz/GsP1SDA4XXJjNC7mQg/K1XLlO/D844
 9DgTmseHcQUmslVK1ojOj7S83veqcLmoH6y7pS7crJzo/baTPSw7T/QCq1Ekx3Qlwa
 ovZu5YTDSvM7Hq2uUW93iC0J9QcKKMwhWgcxgtbl3vGsBhl3chSi3D2HL05Ji+xJNF
 HYqCS5pjVNi/drOQjqDYr7h9h26hLV4BbR97vxuV/GoDJkBW83M38Is2IkfVBT78aE
 Iib+L4UIXr3Fw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, Boerge
 Struempfel <bstruempfel@data-modul.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, Ye Li
 <ye.li@nxp.com>, Boerge Struempfel <boerge.struempfel@gmail.com>, Xu Yang
 <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
Subject: Re: [PATCH v2 0/3] usb: ci_udc: fix a crash on a mass storage reset
In-Reply-To: <179724239994.502074.1981533397872154223.b4-ty@b4>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
 <179724239994.502074.1981533397872154223.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:02:35 +0100
Message-ID: <xhkdb4iceoo90.fsf@mkorpers-koolstof.csb>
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

Hi Boerge,

On Mon, Dec 14, 2026 at 10:59, Mattijs Korpershoek <mkorpershoek@kernel.org> wrote:

> Hi,
>
> On Fri, 11 Dec 2026 23:45:48 +0100, Boerge Struempfel wrote:
>> usb: ci_udc: fix a crash on a mass storage reset
>>
>> A Bulk-Only Mass Storage Reset during a ums transfer crashes U-Boot on
>> ChipIdea controllers: f_mass_storage dequeues a request the controller
>> still works on, and its late completion hits an empty queue. Patch 1
>> stops the crash, patches 2 and 3 take a dequeued request away from the
>> controller.
>>
>> [...]
>
> Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu (u-boot-dfu)
>
> [1/3] usb: ci_udc: ignore a completion on an empty queue
>       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/b4527dd41bc45d3dbe76995a9cd07d9bb03316ce
> [2/3] usb: ci_udc: factor the endpoint flush out of ep_disable()
>       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/f71c034050fa935804e65dd5d38d4c569459b214
> [3/3] usb: ci_udc: take a dequeued request away from the controller
>       https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/79163c61d095f087301577c48ac7d25c608db3db

This series seems to cause issues when building SPL for imx6dl_mamoj:

2026-12-14T12:51:34Z  arm:  +   imx6dl_mamoj
     spl/u-boot-spl.bin exceeds file size limit:
       limit:  0xefa0 bytes
       actual: 0xf011 bytes
       excess: 0x71 bytes
     make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
     make[1]: *** Deleting file 'spl/u-boot-spl.bin'
     make: *** [Makefile:179: __sub-make] Error 2

Full CI logs:
https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/jobs/175455

To reproduce locally, you can use buildman:

$ podman run --privileged -it -v "$PWD":/src -w /src docker.io/trini/u-boot-gitlab-ci-runner:noble-20251013-23Jan2026 bash
uboot@0e9e5f4a1594:/src$ ./tools/buildman/buildman -o /tmp -eWk imx6dl_mamoj
Building current source for 1 boards (1 thread, 14 jobs per thread)
       arm:  +   imx6dl_mamoj
+spl/u-boot-spl.bin exceeds file size limit:
+  limit:  0xefa0 bytes
+  actual: 0xf001 bytes
+  excess: 0x61 bytes
+make[1]: *** [Makefile:2439: spl/u-boot-spl.bin] Error 1
+make[1]: *** Deleting file 'spl/u-boot-spl.bin'
+make: *** [Makefile:179: __sub-make] Error 2
    0    0    1 /1              imx6dl_mamoj
Completed: 1 total built, 1 newly), duration 0:00:28, rate 0.04

Could you have a look at this please? Maybe the printf()'s I recommended
do increase the code size too much?

In that case, can you respin converting the driver to log_*() if that
fixes the issue?

Thanks
Mattijs


