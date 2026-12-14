Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E66606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KduuoSFL;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jJISPZ2I
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C09E606DB;
	Mon, 14 Dec 2026 12:02:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DI_fFZhnUUC5; Mon, 14 Dec 2026 12:02:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82B7A606DE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797249746;
	b=iEEAHXZWGsJy1+rgKuIe0IMG51X+UNHLGZ8nnVdSiGMT3Q4lWwSt8KlOKefCogafu/eM
	 7RioWCGI/fWHyNpuJzHScYmEi79Omemrn2SJC4j85yZxU7JQQYQQ0a3WYLba7yKAEY6QW
	 7ktAVT3DE19ViI0NLnNFRm/QI288L4onxCMF69wr3gh/7OgcHfNF+CCyh7BxngC0ISgCo
	 I4OZVh62Mc2jwcDowdHg+dfPdbzt58tZ/ZcwtdR5kp3gbq+0UXwfFeZDZVXfcC2XV4+qs
	 0ulArI63oixZDbUHGXt2DQxryUUacLiaD18LkkDAzItLyqT6PzYqsPm+iDLGl5sk1dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797249746;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=luq+y5mlYPegjR/b2QoQt9Oz75pGMN2hvAyH5+wLI2w=;
	b=Pe5Csxq6v7nLQDxsaeya3MA1io/GjGkDElGRtABdlhm1WyGDN7VS1NpH/TJMbF6aUDjx
	 OvZBrpGmNhxldzO83zo5uY6gd2Ka8Z8O+kjDSToW92/yKQHI43M2z7T5FMsTOlKbbYbB3
	 YAigzvvzD26j+hvVpW2foJUovUZqZEGt+wYFundKyRGCAg90SARc5b1s5PM6ApM5Nae3U
	 DDqRsLEYWl33H0Pfn0hYpd8TqSHwYo83L9P/oyrNvHsrYpmhvnAKcB6SHt4okXDrF9Xqf
	 42bxbc1JmiTSCMZT1eXJkUGINlkCOs6Rv5r68rqRHUpDxi6nWNGaGZWk7iAgm3LmRmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797249746;
	bh=luq+y5mlYPegjR/b2QoQt9Oz75pGMN2hvAyH5+wLI2w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KduuoSFLxgZ/726XAQPZ/1umzieIx2ZrB/Y6lR8JaXKy2X0B7kuEkwYC8aA0F0op2
	 vwdPJLEs+uShCSrO0x9gBYzPJFjJOhdSxgWnb4lQpg1eX6/Z+1x+oYydJPRAqA+BcQ
	 54ZfdM1vTN0u4Naeh8zMZ41uiT28A6Ml4rAveVBKAQL09W4UiAo5QKi5QFiyd6rZrT
	 wu4Jy+hupkAscy0aPSmJ3fvIuyLP16OF37plMpiy3vkropHEK9zFNjWOATa17Il5HE
	 Yk7KLmzXFSG0GIwnp7ND+HYVedou8n93IGJV0ao566/ay4vbJcS5Z0ft6xKX2CqVf3
	 MNz2IK3HdD4Rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 82B7A606DE;
	Mon, 14 Dec 2026 12:02:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 20D992DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:02:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0618640130
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:02:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sG_0-Wq3zZSw for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:02:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AB05B400E2
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1134; helo=mail-yw1-x1134.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=jJISPZ2I
Received: from mail-yw1-x1134.google.com (mail-yw1-x1134.google.com
 [IPv6:2607:f8b0:4864:20::1134])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB05B400E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:02:23 +0000 (UTC)
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b5c0d8a835so26085417b3.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797249742; x=1797854542;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=luq+y5mlYPegjR/b2QoQt9Oz75pGMN2hvAyH5+wLI2w=;
 b=jJISPZ2Iz9cGV8Uk5ltLDU2kc0xHJMU76NP73GlDRpV34jj2ysbg4zH2MCzP9+30yU
 29L8PdxmO/b3r90W2WBqK0i8YtIZUXX78cyQRbAL6SjE+ATcIFJeKhvkoNkEJQp/4hRu
 X9FOhiiAtQJ6e1QOERWigJ4GLig7o33cXoTCbuR3gvHzYpqKpIEvFn1VpTw0VGywDaik
 Zh0uNmcrYSNyR0bPPMxm090qlSWllHuSo+u98patYiOczKV503OtDjbI2Pbv6q19BTxW
 WRyWxa8MIIaoFkqCbpz6D9m77frujolC39O2xCy+2bFcPiMAiiNqUe0DNolX1Kc4TqN3
 +9WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797249742; x=1797854542;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=luq+y5mlYPegjR/b2QoQt9Oz75pGMN2hvAyH5+wLI2w=;
 b=GJmkOx0dOw7Zqkw3+ClIQQ4zgpU04e5dYYmSjn59tIs4GaP0u+xZ2lYnACvj/LBw5K
 M3lvPr612lTB1C8QBTz38UZWW5QRNeM8U3sN11fvyGFjxKibkkS4K7y1F0q6EYhFxM8M
 IKKMVFqsrBSNzk2ROrVsrqekGHILyMimrsKnNeG22qKN9d0ckYwKum0x96jchWSKPTC1
 jarEBV94ofbL/NMH61smWdY8uIf6kYiG8u5rbnmBlZpG29uWGJ0t8DVxFcCqOL87GsgI
 zcPcEbz1/yYoNtB4RY/CCgTbF4DfG0WmWRzxMfQOGQJYgPeKWhapvrFDihHCsmys69rK
 mFSw==
X-Gm-Message-State: AB4q+uGLqwHIhyJdUrABGwySEQdUZPwxR8g6rbU5PKC6Hiiy1iVz/XH5
 mWD2goYlX1imW2iMqqlT1iCV/k9wie1naZQD4ATKpdOdczTT1Z0c32dyQ5BcI8jWAG28OjD1XLp
 wTDSyVfoXiBsCUqIuRfA0ZO6lSI9s3T26pVodUZBTxQ==
X-Gm-Gg: AZFdTZeVMyI+yZNDEnkFNc34Tc1H43EeIM9bYwOBfcNSXbhYUA7SCK9OGaC2Ji14CAm
 q/kOgnobd+qeC15WxT6uBCj316VYfHInVoGK0bJQpGa0uNMlg1LOSyV+TI449/dRxCmjI1+x70B
 AxcQ1qKOT4w7TEudjV0//TUAsGyuvLvduIGtkqZVUI6utC+s0z7yPF+Hfdcmu4lkYUp/c+dkM6B
 BmF1cqLxOAfdFs5NV9nCqKk2MbnmpmoKSaOzu6LO6BZdKGEhHe5cYDak9b9jY0QzXlUW1DZp8Qu
 13gWFsKw/snLW5vUYYbwjZrAlha/IYvIRHqwMWF9kdWgCi0rvbEMxM/LVhYFvOcLrIpaTygT/B+
 dvYz98igNeVvjyL09AzZUbRVmFUJXPl4QTIT6LoPDguNQ/QPl+vn186EWuRuZCm9z2HRl1alBg0
 z54a6FKZBKLDPvWSr2XeWFZ1tk3BVlUCDJ7iA7h/HFtZvj1n5Lc3yCyxXc+pN/Iq1GZctLmJZjH
 uPLSsxaXURuoSXgGxqAYTGnunFL5GjrL6k/49QQPPiZ1PSc+0J5h9+s4osbydMy8N+oLBQ2xv0U
 VSGsBwiBAdUna5PrAb9feSAXYbWUAKbK4kNLj3ODWgM6MS5cMo+O+z6+RlA68XlnvtoeoWJAGE+
 DB3yvvQX6UO/3Zq6yC4Op7ETwdat11DHNSA/6v5JslmpIIQdJ/j3pPJXaFtrpHvzsKGTLwRwl6q
 8Z0uFQwaPU/UXBd3JINw1ZAnUoPhfsWjPFkYC+uogHB+uf+fksxrtxxtXvM/r3HurdLNKQNtjpH
 MntiH/65LJolnezFg==
X-Received: by 2002:a05:690c:a85c:10b0:8b7:9e56:671 with SMTP id
 00721157ae682-8b79e56093amr1798427b3.47.1797249741906; Mon, 14 Dec 2026
 04:02:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214001826.3159927-1-dimorinny@google.com>
In-Reply-To: <20261214001826.3159927-1-dimorinny@google.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Mon, 14 Dec 2026 14:01:45 +0200
X-Gm-Features: Aa3M54oEgV4LnVtBv0kf0iSAfe_c6nTHdIJDoYTL0OAep-xitRPx_s2rTzgwWGs
Message-ID: <CAC_iWjJ+koF4b-+Mb_XbbK2B_ake7nfVvp+17DuqfgqEnyV=ag@mail.gmail.com>
Subject: Re: [PATCH next v2] doc: uefi: Add Android GBL protocol documentation
To: Dmitrii Merkurev <dimorinny@google.com>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Ji Luo <ji.luo@nxp.com>, 
 Ram Muthiah <rammuthiah@google.com>, Dmitrii Merkurev <didika914@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 02:18, Dmitrii Merkurev <dimorinny@google.com> wrote:
>
> Add doc/develop/uefi/gbl.rst with a short overview and the kernel-doc
> output for the Android Generic Bootloader (GBL) headers under
> include/efi_gbl/, linked from the UEFI and Android doc indexes, and
> register it under ANDROID GBL in MAINTAINERS.
>
> Link: https://android.googlesource.com/platform/bootable/libbootloader/+/refs/heads/gbl-mainline/gbl/docs/
> Signed-off-by: Dmitrii Merkurev <dimorinny@google.com>
> ---

Acked-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> Changes in v2:
> - Drop the lib/uuid.c GUID name entries and test/lib/uuid.c unit test so
>   GUID names are added later behind each protocol's Kconfig switch.
> - Drop patch 1/2 (already applied to next as commit d0935e582480).
> - Add the upstream gbl/docs/ specification directory link and note
>   production protocol requirements (Boot Control and AVB).
>
> v1: https://patchwork.ozlabs.org/project/uboot/patch/20261124211914.3088229-3-dimorinny@google.com/
>
>  MAINTAINERS                |   1 +
>  doc/android/index.rst      |   3 ++
>  doc/develop/uefi/gbl.rst   | 100 +++++++++++++++++++++++++++++++++++++
>  doc/develop/uefi/index.rst |   1 +
>  4 files changed, 105 insertions(+)
>  create mode 100644 doc/develop/uefi/gbl.rst
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9fe9534d1f1..411a8c371c2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -125,6 +125,7 @@ F:  test/py/tests/test_android/test_avb.py
>  ANDROID GBL
>  M:     Dmitrii Merkurev <dimorinny@google.com>
>  S:     Maintained
> +F:     doc/develop/uefi/gbl.rst
>  F:     include/efi_gbl/
>
>  ARC
> diff --git a/doc/android/index.rst b/doc/android/index.rst
> index 225d6f125a9..ac04f6944a6 100644
> --- a/doc/android/index.rst
> +++ b/doc/android/index.rst
> @@ -12,3 +12,6 @@ Android-specific doc
>     boot-image
>     fastboot-protocol
>     fastboot
> +
> +See also :doc:`../develop/uefi/gbl` for the UEFI protocols used by the Android
> +Generic Bootloader (GBL).
> diff --git a/doc/develop/uefi/gbl.rst b/doc/develop/uefi/gbl.rst
> new file mode 100644
> index 00000000000..40d77304df4
> --- /dev/null
> +++ b/doc/develop/uefi/gbl.rst
> @@ -0,0 +1,100 @@
> +.. SPDX-License-Identifier: GPL-2.0+
> +
> +Android Generic Bootloader (GBL) Protocols
> +==========================================
> +
> +Overview
> +--------
> +
> +The `Android Generic Bootloader (GBL)
> +<https://source.android.com/docs/core/architecture/bootloader/generic-bootloader>`_
> +is an open-source UEFI application (``gbl.efi``) from the Android Open Source
> +Project (AOSP) that standardizes Android and Fuchsia boot, Android Verified
> +Boot (AVB), A/B slot selection, and Fastboot across architectures.
> +
> +``gbl.efi`` runs on top of UEFI platform firmware (such as U-Boot's UEFI
> +subsystem) and relies on standard UEFI Boot/Runtime Services alongside a set of
> +stabilized GBL-defined UEFI protocols for board- and SoC-specific operations.
> +For development builds of GBL, all custom GBL protocols are optional so
> +firmware can implement them incrementally. Production builds require the Boot
> +Control and AVB protocols.
> +
> +The canonical upstream protocol specifications are maintained in AOSP under
> +`gbl/docs/
> +<https://android.googlesource.com/platform/bootable/libbootloader/+/refs/heads/gbl-mainline/gbl/docs/>`_
> +(starting from `efi_integration.md
> +<https://android.googlesource.com/platform/bootable/libbootloader/+/refs/heads/gbl-mainline/gbl/docs/efi_integration.md>`_).
> +
> +Protocol Summary
> +----------------
> +
> +================================  ========  ====================================
> +Header                            Revision  Purpose
> +================================  ========  ====================================
> +``efi_gbl/avb.h``                 1.0       Android Verified Boot board
> +                                            callbacks, lock state, rollback
> +                                            indices, and persistent values.
> +``efi_gbl/avf.h``                 1.0       Vendor DICE handover and
> +                                            Secretkeeper key for Android
> +                                            Virtualization Framework (AVF).
> +``efi_gbl/boot_control.h``        1.0       A/B slot queries and active-slot
> +                                            updates, one-shot boot mode, and OS
> +                                            load handoff.
> +``efi_gbl/boot_memory.h``         1.0       Platform boot and preloaded
> +                                            partition buffers.
> +``efi_gbl/debug.h``               1.0       Fatal error notification prior to
> +                                            system reset.
> +``efi_gbl/fastboot.h``            1.0       Vendor Fastboot variables, staged
> +                                            payloads, and OEM commands.
> +``efi_gbl/fastboot_transport.h``  1.0       Custom Fastboot transport channel
> +                                            (e.g. USB or serial).
> +``efi_gbl/os_configuration.h``    1.1       Android bootconfig and kernel
> +                                            command line fixups, device-tree
> +                                            and overlay selection, and FIT
> +                                            configuration selection.
> +================================  ========  ====================================
> +
> +Common Definitions
> +------------------
> +
> +.. kernel-doc:: include/efi_gbl/common.h
> +
> +Android Verified Boot Protocol
> +------------------------------
> +
> +.. kernel-doc:: include/efi_gbl/avb.h
> +
> +Android Virtualization Framework Protocol
> +-----------------------------------------
> +
> +.. kernel-doc:: include/efi_gbl/avf.h
> +
> +Boot Control Protocol
> +---------------------
> +
> +.. kernel-doc:: include/efi_gbl/boot_control.h
> +
> +Boot Memory Protocol
> +--------------------
> +
> +.. kernel-doc:: include/efi_gbl/boot_memory.h
> +
> +Debug Protocol
> +--------------
> +
> +.. kernel-doc:: include/efi_gbl/debug.h
> +
> +Fastboot Protocol
> +-----------------
> +
> +.. kernel-doc:: include/efi_gbl/fastboot.h
> +
> +Fastboot Transport Protocol
> +---------------------------
> +
> +.. kernel-doc:: include/efi_gbl/fastboot_transport.h
> +
> +OS Configuration Protocol
> +-------------------------
> +
> +.. kernel-doc:: include/efi_gbl/os_configuration.h
> diff --git a/doc/develop/uefi/index.rst b/doc/develop/uefi/index.rst
> index e26b1fbe05c..ddee5d40877 100644
> --- a/doc/develop/uefi/index.rst
> +++ b/doc/develop/uefi/index.rst
> @@ -14,3 +14,4 @@ can be run an UEFI payload.
>     u-boot_on_efi.rst
>     iscsi.rst
>     fwu_updates.rst
> +   gbl.rst
>
> base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
> --
> 2.56.1.987.g2ec0ab4260-goog
>
