Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061FD606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 06:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HjMa4r21;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=SwEqaON0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0569860697;
	Fri, 11 Dec 2026 06:02:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pt0FNE1L2h1n; Fri, 11 Dec 2026 06:02:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03B566066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796968937;
	b=m+CTkTvpRWBdEEIgAacqo8AMAagKQr8LpKnrz61v9TCYyAbBkewXBVm8QAi2tBSMUWGd
	 iMaBcy8DSi+/d6VsI2NQ8hV/4XPV32MEfgeRIIE8GfAj1NUpQVl7C2Tp5dlo/4ShjiqNc
	 k7TtfxB0lj1Fpsd8Rz3RTmWHuH7AZXNIIzTfZ7N0gPiVmYYxmyoy5oasW+TlR31g1QOCx
	 72fK5vs05xSE4nsyr3tNXjgU0vmShMGrN8o+MS+FjZEqS23ROafjYrcbkuSNTPFYQ1myu
	 j3Y6ZjNla/hztEB23ppHKbjidqFsyKgm5sqDiX3UpMdzIGco8oHmO43CfrTq1lMUVUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796968937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zPxLC0TfutTSsRJ9Mzu/IkHj/UgNOjDzUsa4c7JWBoc=;
	b=YktyiDyaPUOc01myi3QFejVP1vM0jUpvmVx5ICBhfE8LUnSEkxTMdtYv4SFsxCOHVTTp
	 rDmqtp6KZuDnCRddFuaoK6DEsYH9V3gsdYFkjjFPqjRT6X2zlEYzLCpernS+439QmBgHn
	 I18yRwBFUow2wjBGQLYA7HJNdqYcZ+higW03fWtXNu1aev0UrbWtS3VDZkzYkcMrA0UNt
	 v4AXuRxAm83vc4v/1NxS43c0z2ZYBB7ioUcoeIME74veEZWybLqSocchZUktGZXaqiZV4
	 II1LY9ZBJV5ID/TIUSEpRYOeqrl6IDcHFmamNm8rBVQTo9crNl7pE6Apg/sJY49F7nQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796968937;
	bh=zPxLC0TfutTSsRJ9Mzu/IkHj/UgNOjDzUsa4c7JWBoc=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HjMa4r21wQ5HbYuobVUdDX3yNAt3Z+y8sBc1CjakqEavjfNHGxPH730xa0iPqrDWV
	 mxpqno0awg2kKnW1Z+RYcAWRuNB0WeZ0YtQlHH8gPG63iQbuuoX45+cmKvMnhD1J1l
	 jkgD5tyzbiEGtJoF1tGZ2DegoNyw8IUCRSkFXfHW9OqcHjrbO6BL+gbfocer2dFEta
	 zbBdhsxkGP1sOai9LoC/prm2frRpfFw+mw4Zf/1xE0WIAi7dDX5ZXDFyzDdr8uZbYL
	 0GzWpfYjKNOvpqwxYhtcvTR8v9eYFUO6cl981vvX0MjPoomuQWLftYATQ+AHUFz6gx
	 pxr2FScSW78xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03B566066C;
	Fri, 11 Dec 2026 06:02:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EBE00426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:02:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C97EA40B0E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:02:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t2QftWBXRgeI for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 06:02:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D18BE40B06
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=SwEqaON0
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D18BE40B06
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:02:10 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=SwEqaON0YYiISw9/ExA5LiwHeQyBtxtohPEDBD1Rovn9QDeKlYr11b0vL/RMlGdrRva15A5NFSsMnXwZi7bUfFf5WsPMV7iAA1i63VFepzohbEqE8cAcczU4f+BejjMxBQvzGRtd3hoXKek/rRvtGavpArdi9L3uY4w76x9eZ0o=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=zPxLC0TfutTSsRJ9Mzu/IkHj/UgNOjDzUsa4c7JWBoc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796968900470663.7307222726433;
 Thu, 10 Dec 2026 22:01:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 14:01:33 +0800
Message-Id: <DNHOB5FDPBCF.1NVXBO49W0D26@pigmoral.tech>
Cc: <u-boot@lists.u-boot-project.org>, "Yao Zi" <me@ziyao.cc>, "Hung-Chun
 Tseng" <alan.tseng.cs@gmail.com>, <u-boot-spacemit@groups.io>, "Tom Rini"
 <trini@konsulko.com>, "Guillaume La Roque" <glaroque@baylibre.com>, "Bin
 Liu" <b-liu@ti.com>, "Tim Ouyang" <tim609@andestech.com>, "Leo Liang"
 <leo.liang@sifive.com>, "Eric Chung" <eric.chung@riscstar.com>
Subject: Re: [PATCH v3 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "E Shattow" <e@freeshell.de>, "Yixun Lan" <dlan@kernel.org>, "Junhui
 Liu" <junhui.liu@pigmoral.tech>
X-Mailer: aerc 0.22.0
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
 <20261211005931-GKE92780@kernel.org>
 <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
In-Reply-To: <0eab8a29-7ca3-4e6b-a5c0-24787df7ed58@freeshell.de>
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi E,

On Fri Dec 11, 2026 at 9:46 AM CST, E Shattow wrote:
> Hi all,
>
> On 12/10/26 16:59, Yixun Lan wrote:
>> Hi Junhui,
>>=20
>> On 19:31 Thu 10 Dec     , Junhui Liu wrote:
>>> Add initial SPL support for LPDDR5 initialization on the SpacemiT K3
>>> SoC.
>>>
>>> The DDR driver follows the vendor initialization sequence, selects a
>>> memory profile using the DDR part number read from the board's EEPROM,
>>> and configures both DDR controllers and PHYs to perform LPDDR5 training=
.
>>>
>>> Loading the next boot stage is not implemented yet. SPL currently
>>> returns BOOT_DEVICE_NONE and stops with "Unsupported Boot Device!"
>> I think above is obsolete, as we do implement SPL support now..
>>=20
>>> after successful DRAM initialization. No LPDDR4X boards are currently
>>> available for testing, so LPDDR4X support will be added in a separate
>>> series in the future.
>>>
>>> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
>>> entering BootROM USB download mode and running:
>>>
>>>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
>>>
>>> This series depends on:
>>> [PATCH v3 05/13] pinctrl: spacemit: Add SPL support for K1/K3 pinctrl d=
river
>>> https://lore.kernel.org/u-boot/20261127103030.4647-6-linux.amoon@gmail.=
com/
>>>
>>> ---
>>> Changes in v3:
>>> - Allow DDR profile fallback when reading the part number from EEPROM
>>>   fails.
>>> - Collect tags.
>>> - Link to v2: https://patch.msgid.link/20261203-k3-ddr-v2-0-44ee3416453=
7@pigmoral.tech
>>>
>>> Changes in v2:
>>> - Fall back to MT62F1G32D2DS for missing or unsupported part numbers
>>>   in the DDR driver.
>>> - Replace manual I2C pinmux setup with the SPL pinctrl driver.
>>> - Rename the DDR controller node to memory-controller@cb000000.
>>> - Revise commit messages.
>>> - Link to v1: https://patch.msgid.link/20261106-k3-ddr-v1-0-1e60e1d7802=
0@pigmoral.tech
>>>
>>> ---
>>> Junhui Liu (5):
>>>       ram: spacemit: Add DDR driver for K3 SoC
>>>       riscv: spacemit: k3: Add SPL initialization support
>>>       riscv: dts: spacemit: k3: Add SPL device and image descriptions
>>>       configs: spacemit: k3: Enable SPL support
>>>       doc: spacemit: k3: Add SPL build instructions
>>>
>> As all subsequent patches depend on this series, I would take it
>>=20
>> Reviewed-by: Yixun Lan <dlan@kernel.org>
>>=20
>
> The suggestion in U-Boot IRC discussions is to describe in documentation
> how to build from source any blob dependency when source is available,
> in particular the I-mem training blob that is described by this series.
>
> Is there a reason this I-mem training blob source code is not imported
> into U-Boot directly?

The vendor tree also embeds the I-mem blob as a precompiled binary
array, without the blob source code or build rules to regenerate it.
Keeping such a large array of opaque binary data in the source tree
would make the code harder to read, so we extracted it into an external
file.

And as explained in the commit message of patch 1, D-mem initialization
is kept in the driver because its parameters need to be adjusted for
the selected memory profile, and keeping it in source form makes it
easier to add profiles and incorporate future vendor updates.

Best regards,
Junhui Liu

>
>>>  arch/riscv/cpu/k3/Kconfig                      |    6 +-
>>>  arch/riscv/cpu/k3/Makefile                     |    1 +
>>>  arch/riscv/cpu/k3/spl.c                        |   52 +
>>>  arch/riscv/dts/spacemit-k3-binman.dtsi         |   24 +
>>>  arch/riscv/dts/spacemit-k3-u-boot.dtsi         |   66 +
>>>  arch/riscv/include/asm/arch-k3/csr.h           |   20 +
>>>  arch/riscv/include/asm/arch-k3/spl.h           |   11 +
>>>  board/spacemit/k3/Makefile                     |    5 +
>>>  board/spacemit/k3/spl.c                        |  100 ++
>>>  configs/spacemit_k3_defconfig                  |   25 +-
>>>  doc/board/spacemit/spacemit-pico-itx.rst       |   12 +-
>>>  drivers/ram/Kconfig                            |    1 +
>>>  drivers/ram/Makefile                           |    1 +
>>>  drivers/ram/spacemit/Kconfig                   |    6 +
>>>  drivers/ram/spacemit/Makefile                  |    3 +
>>>  drivers/ram/spacemit/k3/Makefile               |    9 +
>>>  drivers/ram/spacemit/k3/k3_ddr.c               |  125 ++
>>>  drivers/ram/spacemit/k3/k3_ddr.h               |  169 +++
>>>  drivers/ram/spacemit/k3/k3_ddr_ctrl.c          |   73 ++
>>>  drivers/ram/spacemit/k3/k3_ddr_lpddr5.c        |  538 ++++++++
>>>  drivers/ram/spacemit/k3/k3_ddr_lpddr5_tables.c | 1668 ++++++++++++++++=
++++++++
>>>  drivers/ram/spacemit/k3/k3_ddr_phy.c           |  149 +++
>>>  drivers/ram/spacemit/k3/k3_ddr_profile.c       |   57 +
>>>  include/configs/spacemit-k3.h                  |    3 +
>>>  include/soc/spacemit/k3-ddr.h                  |   13 +
>>>  25 files changed, 3131 insertions(+), 6 deletions(-)
>>=20
>
> -E

