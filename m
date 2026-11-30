Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2725606A329
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WSB66oyG;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kX4TkOrI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 615D8406C0;
	Mon, 30 Nov 2026 16:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bV_hk-Q-Dfi0; Mon, 30 Nov 2026 16:04:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DB85B4067D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796054651;
	b=aMz77OXmwR3R27//SKQ9GwpB/nX2hq4f3ueNPbglW8nRGEoQDQ6u5ZOOgd+/sD5WLs9C
	 KzePMdqgE7BzqhcwkHwWpVRvM8TBbFYj/M/qJJoH1fJMEEk/9awV91Hbu3tcUZNrK+0xF
	 aTLxRoQoK8mjbMRKuBG3HT6qsCp7nHSTo4DjbJRLkXEXfWce8QwLKqu0KDW67k96a8tcx
	 CMsgP2MNKDs50uW/0j1zK0nBosmVd6fdJ67SrTupM14z0Die8gBqID5DYWFwkj9tXHIwG
	 xXdcDZVCjcfVgxsGqMpTWYL70k/Nf9RS0e5KKxq5FehVXTzKkuD78hYqvPng92RStqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796054651;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cX5w6ZN9AeYFCBKINSnohv8WD+w7XRdRkoIlYDQ8v8Q=;
	b=oKVyvjVFMCVdzq0FWg/YTSE9Vr1j7BCZvrSHOmuuk3eBes/9SseFeNZDGPc1giU2cyIv
	 Nw/QbN0gbOsRnRtS7hsYal/N5D9orMG/tSkjYDJvYgzesgn9HTRSctBQTe6oAl50sx1Wk
	 c3oolVUE04C2/ej8yKPIEiih7vEyIgk+PpOTwemErI4D/Wv9WsfA9UBDIlMZ+3nRr4Pfo
	 Ses+UgSDV+XmPKzd06auu6i0zjg2Hv0jiUph2RE7Gyw9YnmofCo4F8pCPmNcrjtZXUlFC
	 oAbXALk+alYr99hvTKDWqEvQbN8e7vNHS1XsljKAzs44jKOqoF/XDEUqujhiyx7hCGg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796054651;
	bh=cX5w6ZN9AeYFCBKINSnohv8WD+w7XRdRkoIlYDQ8v8Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WSB66oyGK8ieqf6NyDcdBIb7W/65Pci6qnvyN2xL12isJsDG3XCvvbcVgi63sOUPU
	 MZ6CpCVd+NfNEVjaRorcgTDOB7k813/hAV3OT1mpw6HLLp2R32UO1HP729nHSBkyfa
	 f305uZq/yvgKtUKsENHKGprziKG2aVRTCZLSjepmhJhdy5tz4LCoy26pi9NR96l71v
	 ASS82H/LKlsEe6v4F9DxDE1/ucO5ZkMUfxqIUA5DI0Nwd42HU2rZKvbmlfaGJ73Bow
	 0Ew742IZ/eUUPP//xg28FOEkC3dyOAPxCruvszpDHocEPuJTNCl01Ov4Xrq2Q9Qlbc
	 Bimq6f58nh8rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB85B4067D;
	Mon, 30 Nov 2026 16:04:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 27174712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:04:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 18C3660743
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RpEiCWc7tncZ for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A6AB60754
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b136; helo=mail-yx1-xb136.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=kX4TkOrI
Received: from mail-yx1-xb136.google.com (mail-yx1-xb136.google.com
 [IPv6:2607:f8b0:4864:20::b136])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7A6AB60754
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:04:07 +0000 (UTC)
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67db8985419so112848d50.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796054646; x=1796659446;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cX5w6ZN9AeYFCBKINSnohv8WD+w7XRdRkoIlYDQ8v8Q=;
 b=kX4TkOrIm/AbfQyQQKuB++ALe8kQyF9e98k5UX+jogmpaRva5cgpnN4V48uoeX3Gys
 owtbFeKsbb7MOobWbOgOX71oUqiklsaD2hsUCuoUJxk8Voj+rxiEgbNx5ks02UxVwgK/
 WHd7OSq/ysN9tCwlQhcdMuLWbljr8V8CZzY7O79fQYIToPzw4gyiQSTEzL8y1p/b9QZw
 DxteMXHfIK5oO5vD4T9PyoTh9Yx8pI/uIobDF6IK47zjhVZPDlkhujgFUGR916xUaeBb
 5lqIw/WYf/yx8InvN+QJk3HEpQWzE95f7ogxg+sCuWNH+OzZCXjcOZEUyJFElVahnXH8
 pP3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796054646; x=1796659446;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cX5w6ZN9AeYFCBKINSnohv8WD+w7XRdRkoIlYDQ8v8Q=;
 b=m1WCKUx5BSasN4bHBvy283vyOBDaivklDhzycdOt2BgXV9TvaxhSzaTl3a9SWTVAal
 vN7X7fnW6Skkzyp0qzuherd2AZbNSJI9UEbL6aCK2CjsmHPthlbczqdFQQJ9MjA9+ayr
 W6lmnav9+dSo4ifpBpmeFclFIQi2/yzxMCZIjixq0sG4WEJ7Bg2faR6B4/dSIZw3tk2B
 7bkdJ3BC8jnI/h9pkYNxpnLNNwMzy+WqIOuUjV37JZFAv4HuFXScpeSqY6b9BX+FuoNA
 I1zJ6aqTtt2smNzEGX1GXo7zywAlw3CUmu1Y3HbXISrt/vHFA/T7Zkqfh8yDP0baBrY0
 xrbw==
X-Gm-Message-State: APuU4Z9zFMOV3spVOMw4sut83I0xM4fXNUPN/ygsiHf1AdK/NJ/Osajf
 u040xybU3C2rwiG8EClpfulE47dONChdNA5LGykfiPYXjoNxcWuagzhe4S9ZKbnZpZIHYWa3CzS
 YGfA7X3JurYrn0uoixjuwMWJNpimvHEwCuaOGIkRFPg==
X-Gm-Gg: AZFdTZchGFF3JYker2sEmWvmX2wTtdjihdjjOca2XrATT4vCloJ1CKW73ONCnSsRb8J
 +ZFD65VmxrFxj8n2J7QdG80RQBF5MIPa8egwWCQQSTN9LBUF/9s8ez9z7eDw1+3oHrvjWbE5RUy
 X7nSjJRNW3j0dxWpCOzDlrLMsChzyewUoXUu2ed2oKCaKqdWp027ePq2KdbUS4udkuBk0AQz125
 V6aZnRfYk6RiCvhDn+lGko64D4xzySp6hpIJ7PN8tKI16Nw108farX4/559fJMz+L1Gemdj3r1x
 QIN6JITrS/KGpJ61OVTELsZ0gMXcMbPnQdl4vNjWN2F81C7U/21J4tvolet391+GVVkW5aKJh8r
 1ymXrXdqQDCIGHladIRk99mLZgpzmnO5wpWadHEPqpThXmpY+zfSfzQvSxdCF7H4cQkLQMgc6Ps
 KYm+duASkE0TdNyGA/efV9JzOk938H8kRvjuUkHhcWtd2zQYb98Cf0qAISZNrBqSS+yvhjI/HH9
 VemR5DdpDOOjbwHV2kSRzkK0Ap4Ybyjqe/lpVeFiBThyFG1MkE+zgPqcUquf9zrMUs7S8sx6hdJ
 Nm6+1ge2GW6mgJAvhtVcoTLgi35pK1Ub82vLnyBVUhIp9Hzf+IT+iZlSkoM1+SWMJJ6VtEmhaDc
 Y3vYHY5BDbDzfHQngjh2PuaobMZQ+LK/qbGjrqPcc8qLREbTAFh6L9WqEQF+djylLAuM9/1q5M6
 kmybBA6uPW7+IzNhBUREhqVHarYgS6/thtZhEhVJ1CSlGDe43Fwk+8r4/K0IiwxzVMk5c0Uw==
X-Received: by 2002:a53:b4cf:0:b0:67d:adb1:f165 with SMTP id
 956f58d0204a3-67df4456419mr11998626d50.47.1796054645529; Mon, 30 Nov 2026
 08:04:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CALK-3m+C2d93zkDZmv6cMKKRmtusmFv5rS_E4x-=RJB1u7XrXg@mail.gmail.com>
In-Reply-To: <CALK-3m+C2d93zkDZmv6cMKKRmtusmFv5rS_E4x-=RJB1u7XrXg@mail.gmail.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Mon, 30 Nov 2026 18:03:28 +0200
X-Gm-Features: Aa3M54oriNTFSMR8dhX84V1PMEXJFFWxD3W8MkMWm7javxsxZepAF3nrpTbgouA
Message-ID: <CAC_iWjJov1Xtntiazygt6OcQ3nnzamDgMpKG4b70=7UmKKZgWQ@mail.gmail.com>
Subject: Re: EFI runtime services fail in Qualcomm SM6125 SoC
To: Biswapriyo Nath <nathbappai@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 sumit.garg@kernel.org, xypron.glpk@gmx.de, trini@konsulko.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Biswapriyo,

Can you include the output of the kernel boot with efi=debug as well?
It will print a map of the services that ended up on the kernel.

Thanks
/Ilias



On Mon, 30 Nov 2026 at 17:19, Biswapriyo Nath <nathbappai@gmail.com> wrote:
>
> Hi, I am trying to boot Linux kernel using u-boot in my Xiaomi Redmi
> Note 8 phone (SM6125). u-boot can boot Linux with extlinux but it
> shows error with EFI. Some patches[1] are applied on top of latest
> u-boot main branch to enable regulators for micro SD card. The boot
> and root partitions are in the micro SD card. u-boot was built with
> the following commands.
>
> make CROSS_COMPILE=aarch64-linux-gnu- O=ginkgo qcom_defconfig qcom-phone.config
> make CROSS_COMPILE=aarch64-linux-gnu- O=ginkgo
> DEVICE_TREE=qcom/sm6125-xiaomi-ginkgo
>
> [1]: https://lore.kernel.org/u-boot/20261127-qcom-rpm-regulator-v1-0-c150ea719275@gmail.com/T/#t
>
> Here are some output from u-boot serial console.
>
> => bdinfo
>
> boot_params = 0x0000000000000000
> DRAM bank   = 0x0000000000000000
> -> start    = 0x0000000040000000
> -> size     = 0x000000003dd00000
> DRAM bank   = 0x0000000000000001
> -> start    = 0x0000000080000000
> -> size     = 0x0000000040000000
> DRAM bank   = 0x0000000000000002
> -> start    = 0x00000000c0000000
> -> size     = 0x0000000080000000
> flashstart  = 0x0000000000000000
> flashsize   = 0x0000000000000000
> flashoffset = 0x0000000000000000
> baudrate    = 115200 bps
> relocaddr   = 0x000000013fda4000
> reloc off   = 0x000000013fda4000
> Build       = 64-bit
> current eth = unknown
> eth-1addr   = (not set)
> IP addr     = <NULL>
> fdt_blob    = 0x000000013f57be20
> Video       = framebuffer active
> FB base     = 0x000000005c000000
> FB size     = 1080x2340x32
> lmb_dump_all:
>  memory.count = 0x2
>  memory[0]      [0x40000000-0x7dcfffff], 0x3dd00000 bytes, flags: none
>  memory[1]      [0x80000000-0x13fffffff], 0xc0000000 bytes, flags: none
>  reserved.count = 0xb
>  reserved[0]    [0x45700000-0x45cfffff], 0x600000 bytes, flags: no-map
>  reserved[1]    [0x45e00000-0x45f3ffff], 0x140000 bytes, flags: no-map
>  reserved[2]    [0x45fff000-0x57516fff], 0x11518000 bytes, flags: no-map
>  reserved[3]    [0x5c000000-0x5c9a3f7f], 0x9a3f80 bytes, flags: no-map
>  reserved[4]    [0x5cf00000-0x5cffffff], 0x100000 bytes, flags: no-map
>  reserved[5]    [0x5e400000-0x615fffff], 0x3200000 bytes, flags: no-map
>  reserved[6]    [0x61600000-0x619fffff], 0x400000 bytes, flags: no-overwrite
>  reserved[7]    [0xf3000000-0xf3bfffff], 0xc00000 bytes, flags: no-map
>  reserved[8]    [0x122a00000-0x13e3fffff], 0x1ba00000 bytes, flags: none
>  reserved[9]    [0x13e4c8000-0x13e57afff], 0xb3000 bytes, flags:
> no-notify, no-overwrite
>  reserved[10]   [0x13e57be10-0x13fffffff], 0x1a841f0 bytes, flags: no-overwrite
> devicetree  = board
> arch_number = 0x0000000000000000
> TLB addr    = 0x000000013ff00000
> irq_sp      = 0x000000013f57be10
> sp start    = 0x000000013f57be10
> Early malloc usage: f00 / 2000
>
> => meminfo
>
> DRAM:  4 GiB
> Walking pagetable at 000000013ff00000, va_bits: 36. Using 3 levels
> [0x0000013ff01000]                        |  Table |            |
>          |
>   [0x0000013ff02000]                      |  Table |            |
>          |
>     [0x00000000001000 - 0x00000000200000] |  Pages | PXN UXN    |
> Device-nGnRnE | Non-shareable
>   [0x00000000200000 - 0x00000040000000]   |  Block | PXN UXN    |
> Device-nGnRnE | Non-shareable
> [0x0000013ff03000]                        |  Table |            |
>          |
>   [0x00000040000000 - 0x0000005c800000]   |  Block | RWX        |
> Normal        | Inner-shareable
>   [0x0000013ff0d000]                      |  Table |            |
>          |
>     [0x0000005c800000 - 0x0000005ca00000] |  Pages | RWX        |
> Normal        | Inner-shareable
>   [0x0000005ca00000 - 0x0000007dc00000]   |  Block | RWX        |
> Normal        | Inner-shareable
>   [0x0000013ff04000]                      |  Table |            |
>          |
>     [0x0000007dc00000 - 0x0000007dd00000] |  Pages | RWX        |
> Normal        | Inner-shareable
> [0x00000080000000 - 0x00000100000000]     |  Block | RWX        |
> Normal        | Inner-shareable
> [0x0000013ff0a000]                        |  Table |            |
>          |
>   [0x00000100000000 - 0x0000013fc00000]   |  Block | RWX        |
> Normal        | Inner-shareable
>   [0x0000013ff0c000]                      |  Table |            |
>          |
>     [0x0000013fc00000 - 0x0000013fda6000] |  Pages | RWX        |
> Normal        | Inner-shareable
>     [0x0000013fda6000 - 0x0000013fe00000] |  Pages | RO         |
> Normal        | Inner-shareable
>   [0x0000013ff0b000]                      |  Table |            |
>          |
>     [0x0000013fe00000 - 0x0000013fe62000] |  Pages | RO         |
> Normal        | Inner-shareable
>     [0x0000013fe62000 - 0x0000013fe63000] |  Pages | RWX        |
> Normal        | Inner-shareable
>     [0x0000013fe63000 - 0x0000013fed2000] |  Pages | PXN UXN RO |
> Normal        | Inner-shareable
>     [0x0000013fed2000 - 0x0000013ff00000] |  Pages | PXN UXN    |
> Normal        | Inner-shareable
>     [0x0000013ff00000 - 0x00000140000000] |  Pages | RWX        |
> Normal        | Inner-shareable
>
> Region                Base          Size           End           Gap
> --------------------------------------------------------------------
> video            13ff00000             0     13ff00000
> code             13fda4000        15bd20     13feffd20           2e0
> malloc           13f585000        81f000     13fda4000             0
> board_info       13f584f90            68     13f584ff8             8
> global_data      13f584c20           368     13f584f88             8
> devicetree       13f57be20          8df0     13f584c10            10
> stack            13e57be10       1000000     13f57be10            10
> lmb              13e57be10             0     13e57be10             0
> lmb              13e4c8000         b3e10     13e57be10             0
> lmb              122a00000      1bac8000     13e4c8000             0
> lmb               f3000000      2fa00000     122a00000             0
> lmb               61600000      91a00000      f3000000             0
> lmb               5e400000       3200000      61600000             0
> lmb               5cf00000       1500000      5e400000             0
> lmb               5c000000        f00000      5cf00000             0
> lmb               45fff000      16001000      5c000000             0
> lmb               45e00000        1ff000      45fff000             0
> lmb               45700000        700000      45e00000             0
> free              40000000       5700000      45700000             0
>
> => efidebug memmap
>
> Type                    Start            End              Attributes
> ======================= ================ ================ ==========
> ConventionalMemory      0000000040000000-0000000045700000 WB
> BootServicesData        0000000045700000-0000000045d00000 WB
> ConventionalMemory      0000000045d00000-0000000045e00000 WB
> BootServicesData        0000000045e00000-0000000045f40000 WB
> ConventionalMemory      0000000045f40000-0000000045fff000 WB
> BootServicesData        0000000045fff000-0000000057517000 WB
> ConventionalMemory      0000000057517000-000000005c000000 WB
> BootServicesData        000000005c000000-000000005c9a4000 WB
> ConventionalMemory      000000005c9a4000-000000005cf00000 WB
> BootServicesData        000000005cf00000-000000005d000000 WB
> ConventionalMemory      000000005d000000-000000005e400000 WB
> BootServicesData        000000005e400000-0000000061a00000 WB
> ConventionalMemory      0000000061a00000-000000007dd00000 WB
> ConventionalMemory      0000000080000000-00000000f3000000 WB
> BootServicesData        00000000f3000000-00000000f3c00000 WB
> ConventionalMemory      00000000f3c00000-0000000122800000 WB
> RuntimeServicesData     0000000122800000-0000000122801000 WB|RT
> ConventionalMemory      0000000122801000-0000000122a00000 WB
> BootServicesData        0000000122a00000-000000013e400000 WB
> ConventionalMemory      000000013e400000-000000013e49a000 WB
> BootServicesData        000000013e49a000-000000013e49c000 WB
> RuntimeServicesData     000000013e49c000-000000013e49d000 WB|RT
> BootServicesData        000000013e49d000-000000013e4a0000 WB
> RuntimeServicesData     000000013e4a0000-000000013e4c2000 WB|RT
> BootServicesData        000000013e4c2000-000000013e57b000 WB
> BootServicesCode        000000013e57b000-000000013f5cf000 WB
> RuntimeServicesData     000000013f5cf000-000000013f5d0000 WB|RT
> BootServicesCode        000000013f5d0000-000000013fda0000 WB
> RuntimeServicesCode     000000013fda0000-000000013fdb0000 WB|RT
> BootServicesCode        000000013fdb0000-0000000140000000 WB
>
> * Error in Linux kernel log
>
> <1>[    0.229001] Unable to handle kernel paging request at virtual
> address 000000013fda50f0
> <1>[    0.229054] Mem abort info:
> <1>[    0.229066]   ESR = 0x0000000096000006
> <1>[    0.229080]   EC = 0x25: DABT (current EL), IL = 32 bits
> <1>[    0.229096]   SET = 0, FnV = 0
> <1>[    0.229109]   EA = 0, S1PTW = 0
> <1>[    0.229123]   FSC = 0x06: level 2 translation fault
> <1>[    0.229139] Data abort info:
> <1>[    0.229151]   ISV = 0, ISS = 0x00000006, ISS2 = 0x00000000
> <1>[    0.229167]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
> <1>[    0.229183]   GCS = 0, Overlay = 0, DirtyBit = 0
> <1>[    0.229199] user pgtable: 4k pages, 48-bit VAs, pgdp=0000000100212000
> <1>[    0.229217] [000000013fda50f0] pgd=1000000100213403,
> p4d=1000000100213403, pud=1000000100214403, pmd=0000000000000000
> <0>[    0.229258] Internal error: Oops: 0000000096000006 [#1]  SMP
> <4>[    0.229277] Modules linked in:
> <4>[    0.229298] CPU: 1 UID: 0 PID: 12 Comm: kworker/u32:0 Not
> tainted 7.3.0-sm61x5 #1 PREEMPT
> <4>[    0.229322] Hardware name: xiaomi Xiaomi Redmi Note 8/Xiaomi
> Redmi Note 8, BIOS 2027.01-rc3-00017-ga05bd7b70447-dirty 01/01/2027
> <4>[    0.229346] Workqueue: efi_runtime efi_call_rts
> <4>[    0.229377] pstate: 80000005 (Nzcv daif -PAN -UAO -TCO -DIT
> -SSBS BTYPE=--)
> <4>[    0.229397] pc : efi_call_rts+0x1b4/0x2d4
> <4>[    0.229418] lr : efi_call_rts+0x50/0x2d4
> <4>[    0.229438] sp : ffff8000800c3d30
> <4>[    0.229451] x29: ffff8000800c3d30 x28: ffffc48350c06000 x27:
> 000000007fffffff
> <4>[    0.229480] x26: ffff0000c0141dc8 x25: ffffc48350c0c000 x24:
> ffffc48350e8a000
> <4>[    0.229508] x23: ffff0000c0cb6605 x22: ffff0000c0052400 x21:
> ffff80008006b9d0
> <4>[    0.229537] x20: ffffc4834f216968 x19: 0000000000000000 x18:
> ffff8000800ad020
> <4>[    0.229565] x17: 00000000a607748c x16: 00000000a607748c x15:
> 00000000c0212000
> <4>[    0.229593] x14: ffffc4823d800000 x13: 0000000100212000 x12:
> ffffc48350a66000
> <4>[    0.229621] x11: 000000000000012c x10: ffffc4834fcf3f38 x9 :
> ffffc48350126db8
> <4>[    0.229649] x8 : 000000013fda50a0 x7 : 000000011f0ec698 x6 :
> 000000011f0ec698
> <4>[    0.229677] x5 : 0000000000000001 x4 : ffff80008006ba48 x3 :
> ffff80008006ba3c
> <4>[    0.229704] x2 : ffff80008006ba40 x1 : ffffc483504deb1d x0 :
> ffffc4834f1af99c
> <4>[    0.229734] Call trace:
> <4>[    0.229747]  efi_call_rts+0x1b4/0x2d4 (P)
> <4>[    0.229770]  process_scheduled_works+0x204/0x4f4
> <4>[    0.229792]  worker_thread+0x27c/0x3f8
> <4>[    0.229812]  kthread+0x128/0x158
> <4>[    0.229830]  ret_from_fork+0x10/0x20
> <0>[    0.229857] Code: f9474508 f9400aa4 f0003f41 912c7421 (f9402900)
> <4>[    0.229878] ---[ end trace 0000000000000000 ]---
> <3>[  122.011007] efi: EFI runtime service 6 wedged in firmware;
> disabling EFI runtime services
> <6>[  122.011084] efivars: Registered efivars operations
>
> The same u-boot source works with QCM2290 and MSM8937 SoCs. Please
> let me know if I need to provide more information.
>
> Thank you <3
