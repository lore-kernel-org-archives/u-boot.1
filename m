Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14664606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 08:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lZpcNcja;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3U1YSTL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C57CB80FFA;
	Tue,  1 Dec 2026 08:42:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NSkqF6L6BrII; Tue,  1 Dec 2026 08:42:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D110080FAB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796114560;
	b=qPsje+ATMKHIcBsupZB88MTEJFnKEd2lDipEUOZjOSO/5PJxUC5sn0+FfjfB3PQwWIqd
	 E+dYKEtjMiNe65o3KFcmO5CIyoCVjZq9F7YGap5/5yPkscejQn1zyfB/h0/qQKloy3XPE
	 ND8iGOlr/flGt7+el++b76WQQfChT4pNqM6EfI3pM7kUjwDhc3TWUR0DEUfQ4vsA6kKz7
	 DKQSqF4EMEpINMqPayynW0bfTcm14dvSzRkwqBNa3OZsTOvtNeGlOEvridu7tjNeVqr3x
	 OjKQJMH7sjIGXWCwvqY52EuLqJrUz6rUZU58jODKxC/Oo0bJqv9eNbPGDUMbUVmo5eQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796114560;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TRbaxKi4LjXpAjJm6tM5D6m5jXO/XIu4b/lbfWYIM/8=;
	b=FoUbOsSdVWqQ0ifGCBxqL9uHRxz7I/pLlormYc3cDXg35Q1XbhBTQEVvnT0dxA+ZGa8J
	 LDGEbUhBuu2a6e1ZPWSG/+u+vVdBBmhZwVLvPE9Y/yOQ0ytgIdxIrUpcRxUQwXre9iVZI
	 Y58sYXxU3qXvWqY0kKgMfsYhn4PLwa/CPqdGt5nERwbbvQB53fMfUz2Wt4KcfnLHyTEz1
	 fIuCoLKY2GnWefmZKL3waelH4j7MtinaOFay4lOeQcqD933GZKWRPEHaqkRhMExOW9L+K
	 QV9bBJA7/HNg/eotCGEl42Zwgn5reFc8w06tqZIU4qnf6nOy/MCdujHQyN1Saocqf/g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796114560;
	bh=TRbaxKi4LjXpAjJm6tM5D6m5jXO/XIu4b/lbfWYIM/8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lZpcNcjalBcZMlrm7noZrap9U0WJD7K3ZDCGtatNj4V87HQ7NetgUveCFUZEwpxOz
	 430IMUO7a8NiqeITTmSoQPlopnONGaOv+4JdK2VPf+Re6V6BM2mx+UCRPnzWTVNlgR
	 eEthLrcvfPtYoRZtD1kbrjkJMANWgtC8t9yKHEfBv1CjNsgDCxbyHn2iLMnxikzudz
	 gPocjheBNbHHULco3oXeD0j/W9CD8RghDKdvpZkyeiGkFnvoj6lMzgMRi49SokZdLT
	 DZl+oeRirKnv6IDDxyYMQa4L1PEb25A0lDgfkZAxznWWiNzlhQvjr4RA41ZmWeTwRP
	 IGyayWbb3HV4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D110080FAB;
	Tue,  1 Dec 2026 08:42:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 25CAC765
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:42:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1714740087
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 58Ng1ysK8Ug6 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 08:42:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EE3F540024
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=G3U1YSTL
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EE3F540024
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 08:42:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 60E34623C6;
 Tue,  1 Dec 2026 08:42:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953BD1F00893;
 Tue,  1 Dec 2026 08:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796114555;
 bh=TRbaxKi4LjXpAjJm6tM5D6m5jXO/XIu4b/lbfWYIM/8=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=G3U1YSTLUarS1y2uao4dzG5CPZaSwsvvZz2tgzu1v4HCF1xQQvsUYljF8BM1XgoN6
 iOiYc3bZhvXeGHHLuIxyP5tIx9htBlEby/HdRRPv5brKs7poH/cS8M0jdvTOk1gY88
 lJa0PsITrXz3fqL0KFuXokMRQ4/2XZineI1LL9VCoGZAY58qpkhAZ90d92eHdz2mQm
 h4Z2xyF//xnbRcaRzzM03+EXLzsRPw85YajkB3z7LMBciTL9nGCyXN+7ZW7Y0G/IB0
 j+scqFBqIMTHc94Bj+7aDDa8UJ/ByoqRY4CQsag4SwLwGdna0Msa9+Zuu9mlWeDkYD
 sMuHhygIjCotQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>, Dmitrii Merkurev
 <dimorinny@google.com>
Cc: u-boot@lists.u-boot-project.org, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, Heinrich Schuchardt
 <heinrich.schuchardt@canonical.com>, Tom Rini <trini@konsulko.com>, Ji Luo
 <ji.luo@nxp.com>, Ram Muthiah <rammuthiah@google.com>
Subject: Re: [PATCH next 0/2] efi: gbl: Introduce Android GBL protocol
 definitions
In-Reply-To: <CAC_iWjJ88Qm3zWomm40ZQbwhK3Homm4Ye87j-cpbTt-U=LY1vQ@mail.gmail.com>
References: <20261124211914.3088229-1-dimorinny@google.com>
 <CAC_iWjJ88Qm3zWomm40ZQbwhK3Homm4Ye87j-cpbTt-U=LY1vQ@mail.gmail.com>
Date: Tue, 01 Dec 2026 09:42:32 +0100
Message-ID: <xhkdbik1d4cjr.fsf@mkorpers-koolstof.csb>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ilias, Dimitrii,

On Thu, Nov 26, 2026 at 08:50, Ilias Apalodimas <ilias.apalodimas@linaro.org> wrote:

> Hi Dmitrii
>
> On Tue, 24 Nov 2026 at 23:19, Dmitrii Merkurev <dimorinny@google.com> wrote:
>>
>> Android Generic Bootloader (GBL) [1] is a UEFI application from AOSP
>> that handles the Android boot flow (A/B slots, AVB and fastboot). It
>> runs on top of platform firmware and calls into it for board-specific
>> operations via GBL UEFI protocols. EDK2 EmbeddedPkg already carries
>> these headers (commit dfaa76349d4a, "EmbeddedPkg: Introduce GBL
>> protocols").
>>
>> This series adds the protocol definitions to U-Boot without
>> implementations:
>>
>> - Patch 1 adds the headers under include/efi_gbl/.
>> - Patch 2 registers the GBL GUIDs for 'efidebug dh', '%pUs' and
>>   'env print -e', adds a unit test, and adds documentation.
>>
>> Protocol implementations depend heavily on board and SoC details, so
>> this series only introduces the shared definitions. Board-specific or
>> common implementations can build on them independently.
>
> I am generally ok pulling these in. Are there a protocol
> implementations generic enough to allow us to boot cuttlefish using
> GBL?

Dmitrii, thank you for working with upstream to try to get this merged.

Ilias, I think Google has support for that in their U-Boot fork.
For example, see:
https://android.googlesource.com/platform/external/u-boot/+/e2c6f1b9d7fe344c264a756f081299596b74afa2

After a bit of hassling, and following
https://baylibre.com/blog/android-gbl-bootflow/, I managed to get GBL to
boot on the Khadas VIM3L board which is well supported in U-Boot.

Here is a *very rough* WIP branch to get this to work:
https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commits/wip-vim3-gbl

thought: Since GBL_EFI_BOOT_CONTROL_PROTOCOL is mandatory to be
implemented for GBL to boot, should we consider submitting an
implementation with this series?
It could be based on the generic BCB implementation from U-Boot.
(Using bcb_find_partition_and_load(), bcb_get() and ab_select_slot())
Note: I don't think it's mandatory, but it would be nice to have.

Regards
Mattijs

>
> Thanks
> /Ilias
>>
>> [1] https://source.android.com/docs/core/architecture/bootloader/generic-bootloader
>>
>> Dmitrii Merkurev (2):
>>   efi: gbl: Add Android GBL EFI protocol definitions
>>   efi: gbl: Add GBL GUID names and protocol documentation
>>
>>  MAINTAINERS                          |   7 ++
>>  doc/android/index.rst                |   3 +
>>  doc/develop/uefi/gbl.rst             |  97 +++++++++++++++
>>  doc/develop/uefi/index.rst           |   1 +
>>  include/efi_gbl/avb.h                | 172 +++++++++++++++++++++++++++
>>  include/efi_gbl/avf.h                |  41 +++++++
>>  include/efi_gbl/boot_control.h       | 104 ++++++++++++++++
>>  include/efi_gbl/boot_memory.h        |  62 ++++++++++
>>  include/efi_gbl/common.h             |  57 +++++++++
>>  include/efi_gbl/debug.h              |  44 +++++++
>>  include/efi_gbl/fastboot.h           |  88 ++++++++++++++
>>  include/efi_gbl/fastboot_transport.h |  56 +++++++++
>>  include/efi_gbl/os_configuration.h   | 103 ++++++++++++++++
>>  lib/uuid.c                           |  47 ++++++++
>>  test/lib/uuid.c                      | 122 +++++++++++++++++++
>>  15 files changed, 1004 insertions(+)
>>  create mode 100644 doc/develop/uefi/gbl.rst
>>  create mode 100644 include/efi_gbl/avb.h
>>  create mode 100644 include/efi_gbl/avf.h
>>  create mode 100644 include/efi_gbl/boot_control.h
>>  create mode 100644 include/efi_gbl/boot_memory.h
>>  create mode 100644 include/efi_gbl/common.h
>>  create mode 100644 include/efi_gbl/debug.h
>>  create mode 100644 include/efi_gbl/fastboot.h
>>  create mode 100644 include/efi_gbl/fastboot_transport.h
>>  create mode 100644 include/efi_gbl/os_configuration.h
>>
>>
>> base-commit: b7ed8d19d83d08d34b24b15c3dced7fd6c284939
>> --
>> 2.56.1.831.g720f3f5937-goog
>>
