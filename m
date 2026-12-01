Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29998606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nKgkR4qi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lO8GdQb5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73609408B0;
	Tue,  1 Dec 2026 23:03:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dwIumwwFcW_G; Tue,  1 Dec 2026 23:03:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 91FFA40672
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796166230;
	b=ij7E6RZQrYUsiajaTMIGdMS9PToVJKNG3o2z7h1xOBX33iCo9PnfEd6GiQZb29OHzz/G
	 OJNRYLZTDlR9GFIjVvnkEjtaOM1gV20hHXzdYuuhOqs4qBNmdHP1JtnuSTOm8ggYDFEhr
	 yGU/AJWQZ/tXQvONzrTgfv7PGQIKjRxvGHLLMszXWnCO7uaHMg+o7t1WhAP3tB+I/GIz5
	 4FTAJcYVXbJuOP2HXcWgrv3Z6x0iT/dbDTpP8YUi9FDBkmaUpGFHro6Kd7QnR1597+YL5
	 3+CnA1S3bGCju9ICHEcfHp0LuYjO44iPRIXjX4yTQGVYj3WzdWTIs1G2HE/LmPKnyBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796166230;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MF8FO0edkJEE83D734hRY0otX9L8bJCko+WavMH2YXE=;
	b=b/l+9Q5aQ9isnYfY77ZDq1K6qMF3ouYrxQTLtOnCSHloWehyBe04FFAeZjbgGtnnT60c
	 xvsKACUv9WLRPcDJvGjat8UGrrRSXDjUICRv1521Uc78RLXj6TtTEQScBO85loLY+LWn8
	 SLiZRQnbAWS1g6fy9jspDVd3a1kV3Hy4g6YZBaXQEF7axof+Mtqj89bFUGtl9k1MtfXAH
	 kQxBDlbIRL7D/4TMDB+ezumoabHkrp8xiBe6wMLnzcLODKVAhUNHb53sgUxNBU2kY4nUn
	 sEwFex1hrDhUH7NdeB1eAPVgp8CHAYJS3z7+w2yc9moYcnE2C4UMTZkwQNNIaBOj71A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796166230;
	bh=MF8FO0edkJEE83D734hRY0otX9L8bJCko+WavMH2YXE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nKgkR4qieTzzGmKLXVyNm1PkJRnLxcWMh38F1IM+G2D4TPa6632r/e2wcxRT4DqVx
	 zmuf57Zh3OBpeOLeV+XkKlQ9vvaqnbl4z0IUOfELMqo6MQBS0A2fjRAAJ9perF6Ouf
	 ijIUqrkk83l0e9hOTawapapNMbBKJrtkRsk3wkRdLyxdNpZ/fyzqTWWO39scyJN8UF
	 D8sJwHHi5DhLVgdwpSFdNR1iBcBdgYiEp0M+OrQverMzKIqzWV9/mApuXR4AqfvSE/
	 lpem6eno+AmjCMCaXrD3FuFJO7eSaW79qmH863qfQfokokoW3qnsYnysCoNGiZHdTb
	 iWakuU8llyNGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91FFA40672;
	Tue,  1 Dec 2026 23:03:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 695732BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5AC58810DC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L3ginJIt0ZdI for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:03:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D9C180E42
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=lO8GdQb5
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7D9C180E42
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:46 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-451a49abd8aso11554305fac.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796166226; x=1796771026;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MF8FO0edkJEE83D734hRY0otX9L8bJCko+WavMH2YXE=;
 b=lO8GdQb5QAHZqT1mkR+t1s0AuU8DbT48JY/88rFHD3da9zwhGwQOpR0Cbx/7DhAIVU
 tRhDb49+HpMVwCly7o3WxUwhbt9KUSD6AZt8bxHphJo9bodC4/0WQlgvCnJxRHXrLAs5
 FafIFEK5ANeBWH5pt15ODE0f/AgDx3iAXG1EVyhuC2T1PteLVGyeyVwUlAjgx9EqHe1j
 7K3z3Fu2Llazm5PDuEbTa7tOtZCuTC0vP/r65nMS3w2qSPCL4DW8vPrBtb9IXs/43xBt
 1eqMpwLwdRrGIOcUvGP6XYu4jcSRzknotjd+7NCTrLGwIeKLBeH/0s595bFzDSsDp04n
 MpXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796166226; x=1796771026;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MF8FO0edkJEE83D734hRY0otX9L8bJCko+WavMH2YXE=;
 b=YoRzP+ogTzjAn9hkGYDqwiezfltth8y9Y3fycE/JJOCNVanDH7+k+klekEePvkxZ2L
 Enqyjqce6PCL856dkruqJI9CRBvgIFpeEjCUaiLvxc7YXXaVmVQhj5LRBNYbvdgxkrOw
 VeOe1E2O7yCrzhr2vmmP8HfHdNPJpGSavfM1zFaGKWX4Cn+1QvLhd/f5S7EJ0ZF+tzsl
 UbSqGG0pccynqD5dO+WGBW4P3OoCUmPjWproo59SLq2vcqQtIDwCy5eSFqu1paT3otAC
 n2jkDYz01zwFwtvFnLWM8slPEhWZcKpPMzRlmXx6zdYt4ae1dVxn0pgRrinGSktLOU7Z
 0W5w==
X-Gm-Message-State: APuU4Z9/dww3tcYjs57eE+NhiciAlspvjvI+DKgsebxNepSERd+NH0Sf
 dz6t9jqn2RTeRO0F17bA8nPxalIxHwVxiVMKbeXvNXDNfgnjg1dQ6S+BsXGD+aH1zUY=
X-Gm-Gg: AZFdTZdnpnxPEYJ/2/t79Iu2DJ1lGNwyWNvu0uWZuxDnVd0qUcN2mHoVqA0N0OI7HFm
 mnZRjnAw44lliroPku1860evMN0roA96slWXUpsyTObOFMk5e6OD2uEQ9flAiSP9zZD3nMHWOJO
 eLQoBrheGqzYR2Rp8YQJc26+4uj3WTkniOyqQvxKrGCJfCNBavlXrZSJD+ymNiksRQ84CgSEhnR
 lI3eN03GoNHuoFaeK724N8/RPHvIYneMqHxQWT7opTncvLtrHDLtF0s0XJ4ufbD03ab1fA2VE9N
 7aDftw22Xz6dm0s8+iBpF/AZ2loito30lvtr9FAJ3exqFd3eHAYdpsflL993ymDmpAVotrhMWtx
 CxBzSWiihmrwXlD0YlLgP4g6On6VLzBNDIYOq6shQN0i/3RldBkYbdWhp5BDSJdICLTfcUHbl2D
 QRhCSkcjOr3JJLeOZ7NZyR6hZTK4dJHe2RbgVVCbCpEcAnRHkOXlcQgHA+QapVW0+hwDSuTLFZS
 lsm7oUGlc+KiEbx6uLCRFx41wSJKDWjPCKh63vGwMw2l8vCtTU/uHzgqMy3Ejp44OvTZE+vLKii
 nM+4C+qxXe9fyBAEpoFtKRkYR4cL6zFf
X-Received: by 2002:a05:6870:2402:b0:494:76db:2aa8 with SMTP id
 586e51a60fabf-4bc7d665286mr37286387fac.5.1796166225814; 
 Tue, 01 Dec 2026 15:03:45 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bcf0794755sm32676008fac.10.2026.12.01.15.03.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:03:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/9] binman: add Sophgo CV18xx FIP entry type
From: David Lechner <dlechner@baylibre.com>
To: Hiago De Franco <hfranco@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-1-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
 <20261201-milkv-duo-spl-v2-1-23f9131f7b73@baylibre.com>
Date: Tue, 01 Dec 2026 17:03:16 -0600
Message-Id: <179616619685.3054856.5279966405806016538.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4515; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=aeDWtrkf8iytXx8/G9PSXUy03sjekEgsiW3ST1zup6M=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD1I5uwR5Htns2xoGKlHS7PHCMlo9kIFrvVPwh
 8BsElqsMpSJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9SORYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/Ak5EH/1YQ7fFc4q9b5GdftD4yokwBeC79fQW6B7ebaqe
 zF7eIGOLDUqFh44LyT1hJXcYBXUChLO89/8P47eX+ojv7D9e9VVjzIqwRR4SMVYAvT71qjEH2HU
 7ULbQsT6GSgNhshWW2EakvR2de7bJxKjqDQBbhayEg9J0Nl5J7yJWL5o0rULY1jbCmChm2GtHDw
 ZkWbb3swt0QuPE+A3GgZzbhVzoSkgbT75DFcamm5hhGzj3QFZbl4XIh3EXPi/dNiNaU0rGb6E5I
 WUp23B/o69mqeN1LpJdh0lnmr6kffWIKbO/wBqYJCBBEYmgUUbRDE9Td0GAJV6VD/D6lwl70nCy
 ZKCg=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a binman entry type that builds the FIP image loaded by the
> BootROM of the Sophgo CV180x/CV181x SoCs named fip.bin.

A few small suggestions in case you happen to do a v3 (see below).

> 
> The image reuses the layout produced by the vendor fiptool: a 4KiB
> param1 header with size and CRC-16/XMODEM checksums, followed by a
> 32-byte BL2 header (first instruction jumps over it). Unlike the
> vendor tool, only the entry's subnodes (typically u-boot-spl) are
> packed as BL2, since the BootROM does not use the BLCP, param2,
> monitor or second stage loader it also supports.
> 
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> Reviewed-by: Simon Glass <sjg@chromium.org>
> ---
>  tools/binman/etype/sophgo_cv18xx_fip.py            | 89 ++++++++++++++++++++++
>  tools/binman/ftest.py                              | 54 +++++++++++++
>  tools/binman/test/vendor/sophgo_cv18xx_fip.dts     | 18 +++++
>  .../test/vendor/sophgo_cv18xx_fip_bad_offset.dts   | 16 ++++
>  .../test/vendor/sophgo_cv18xx_fip_collection.dts   | 19 +++++
>  5 files changed, 196 insertions(+)
>
> diff --git a/tools/binman/etype/sophgo_cv18xx_fip.py b/tools/binman/etype/sophgo_cv18xx_fip.py
> new file mode 100644
> index 00000000000..6fb189d2616
> --- /dev/null
> +++ b/tools/binman/etype/sophgo_cv18xx_fip.py
> @@ -0,0 +1,89 @@
> +# SPDX-License-Identifier: GPL-2.0+

nit: GPL-2.0+ is deprecated, use GPL-2.0-or-later instead

> +# Copyright (c) 2026, Hiago De Franco <hfranco@baylibre.com>
> +#
> +# Entry-type module for the Sophgo CV18xx BootROM FIP image
> +#
> +
> +import binascii
> +import struct
> +
> +from binman.etype.section import Entry_section
> +from u_boot_pylib import tools
> +
> +FIP_ALIGN = 0x200
> +PARAM1_SIZE = 0x1000
> +
> +# jal zero, +32: jump over the BL2 header expected by the BootROM
> +BL2_HEADER = struct.pack('<I', 0x0200006f) + tools.get_bytes(0, 28)
> +
> +# The subnodes follow param1 and the BL2 header
> +SPL_OFFSET = PARAM1_SIZE + len(BL2_HEADER)
> +
> +# Empty register list, only the "scan start" terminator
> +CHIP_CONF = struct.pack('<II', 0xffffffa0, 0xffffffff)
> +
> +
> +def fip_cksum(data):
> +    """CRC-16/XMODEM followed by the 0xcafe marker"""
> +    return struct.pack('<HH', binascii.crc_hqx(data, 0), 0xcafe)
> +
> +
> +class Entry_sophgo_cv18xx_fip(Entry_section):
> +    """Sophgo CV18xx FIP image
> +
> +    This creates the FIP image loaded by the BootROM of the Sophgo CV180x and
> +    CV181x SoCs, named fip.bin. The subnodes, typically just u-boot-spl, form
> +    the BL2 image, which the BootROM loads into SRAM and runs::
> +
> +        sophgo-cv18xx-fip {
> +            u-boot-spl {
> +            };
> +        };
> +
> +    The image contains:
> +
> +    - param1: 4KiB header with the BL2 size and checksums, read by the BootROM
> +    - BL2: a 32-byte header whose first instruction jumps over it, followed by
> +      the subnodes, aligned to 512 bytes

Maybe worth mentioning here that SPL_TEXT_BASE needs to include that 32-byte
offset, e.g. SPL_TEXT_BASE=0x3bc00020 on CV180x?

> +
> +    Unlike the vendor fiptool, no BLCP, param2, monitor or second stage loader
> +    is packed, as the BootROM does not use them: SPL loads the next stages
> +    itself, e.g. from a FIT placed after this entry.
> +    """
> +
> +    def _PackEntries(self):
> +        """Pack the subnodes after param1 and the BL2 header"""
> +        offset = SPL_OFFSET

Not terribly important, but since we are hard-coding the offset here, it means
that the skip-at-start property is ignored. If we wanted to be extra careful,
we could error if it is set, e.g. by overriding ReadNode().

> +        for entry in self.GetEntries().values():
> +            offset = entry.Pack(offset)
> +        return offset
> +
> +    def BuildSectionData(self, required):
> +        data = super().BuildSectionData(required)
> +        if data is None:
> +            return None
> +
> +        # Once packed, the subnodes are preceded by the space reserved for
> +        # param1 and the BL2 header, which is filled in below
> +        entries = self.GetEntries().values()
> +        if all(entry.offset is not None for entry in entries):
> +            if any(entry.offset < SPL_OFFSET for entry in entries):

Since BL2_HEADER hard-codes the jump to 32 bytes, should we check that one (the
first?) subnode is == SPL_OFFSET?

-- 
David Lechner <dlechner@baylibre.com>
