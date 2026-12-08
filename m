Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A60606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gt08VyKe;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gb2ZutIP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 814BC40A90;
	Tue,  8 Dec 2026 21:18:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RsY7LnuDc3Fo; Tue,  8 Dec 2026 21:18:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B3F6640A77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764715;
	b=fBh4gpvkCSQXkjZrsDOaoZDevbynEhosXbghoudeuxD2GycIblhHRDXINEcA+IPNU1eM
	 Q7BHkWWSya9QZauIe1xe01kRc855Hmp70n0f2bawBr4p0HznDKot+1HEcr0BpcigQRs6W
	 i9fozs0ck2gAUaSqSqbZWqQTj6Lu3mLuqkBqFIR4xQtAMS1dgNfxiwRHT2kfDoL0/KvC0
	 vGpdFqMbfxTdLR6XODDxQJ/siPJjBrkHX3dRuUa5alWyzd5MXxEnFD1SKajePqTOoP29V
	 mqNJpmPron25Bo6wra0hOGFUoUpI4UP6nDZo4c9LCUzZMnTNisEuu7YPiHywiHgJr6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764715;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3UBB+umx8aznN0ppoyHcRAiGpqCoYLcn+iJhURRjkpk=;
	b=A10IUl81mPNQmwveHU32WDHp2wiKW57aZGCr3FInNBLkJYANc2VAwOl5qizo/rsDLTf7
	 PKnQLLe0N/LzqCQjUvnab7FGkxRQyoSgjyhysHNPcRR0EJEPHJ+C56fTX53cjka+F62rI
	 X7nWT0C0czv2wATxIIAB8K14NpJrjKigErHK/YWOoP+Kr3uAFH4ySqk8acrP439Pu2AXx
	 o3kiD9EAf1P3XLpQJSzLlk1KphTRFWWiLG3t9urGFQEwXA9UsfQAJ9ls3R3VaNLX1uI5f
	 UT0Wbvk9eGVNh/ME61VpuK4DJoGc3reVMPJR7iRxD60PM7JvLqsKk+G5ZJeMeI0eHpw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gb2ZutIP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764715;
	bh=3UBB+umx8aznN0ppoyHcRAiGpqCoYLcn+iJhURRjkpk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gt08VyKeUElC5i1zpt7QHe8UFwZkIdv/hHU2Y5Erj2VqSkvS0fz2sEtkDv1GZ7095
	 o2ovIjtR52r2I95G1SEz0khXBKBXcZxzGv3Dn8EXDx7/hEDGzGUg3qdToGz0+ETTh/
	 5qWUTiDgKVkTj9mv59kut647S5BT9smKIBWkVqqD4GjddgsKiYxU0BWPZdMMCyxxCk
	 a4uJAXM6d4LYm0jSo+9WSFjosXK1DEs/rRNnYY5Z0iVr2vg6cwB0JHYNXRu1Nfprz1
	 JrUzT11n25s2hh015AUuw0WicOdeO3CM4Wb5RypLPCrIjrFAT0AT1G2bYlRCz2J52V
	 f5TdxZHmgUBHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B3F6640A77;
	Tue,  8 Dec 2026 21:18:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50236317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 36A97405AC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bOrYC70H-4ns for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:18:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E8F640519
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=gb2ZutIP
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E8F640519
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:28 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-48e47347279so15801f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796764707; x=1797369507;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3UBB+umx8aznN0ppoyHcRAiGpqCoYLcn+iJhURRjkpk=;
 b=gb2ZutIPTljh/ejlVtZblh33Ff1qABbrp8gFMGwue/jvTlK89R0Ty5qZ0p0t0FOBbp
 OtZWbrRBnaL3hkS8e+nSK/KeZJcRhOsQbBmDxmNRIuiS6kZZzjDqOlq/Fc9L+5WuyMPx
 LKK3Xx4Z0P13S13oPz8geHAyTEhv9aDteFUonTxTQC2DWxZTK/7k/ajBIvrceFNBu1V2
 ObLbm15CP55E1W0x+t/PzixD9bG3txok/YkRpmCT+1yLhFU9bq/xO9JRx8f+KDPqLsyi
 dYEts4nZZdb+MsW/pBXeFTaIQNx9wnqnKmzBTIlMu4eqhGLyvlAEVi4uDtQED9kzcqS4
 uSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764707; x=1797369507;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3UBB+umx8aznN0ppoyHcRAiGpqCoYLcn+iJhURRjkpk=;
 b=qDfRtfxSmkMJM5WesIOU7WpcBsBpUxxh5w2klb3EzpPYCJA7xbt7MQW0KtYNswxcCa
 JclcACS5OFYDANkCBQ4+dwTVKGTktH+pE3tqr/WkOkpiIeVHhe5NnjiwyuFo2jUJZ3aZ
 TV0s5BRMCxG8vsUM0cC+BAQdNKiFHrIznRKlmY+yXSkz2PQSSYObB8eEs3jVSpv4GIlH
 b7tSqPoAGdGpsmMU/YSHn5oK02UP1n+Smz0KNXI5vBDjz9gHDFibr+DziPae9oq1HBij
 u2soafirgcMfS+8dD6PZTdWLLeCRQapi016zwE/y9NK3rCuPltkjyyBBnuKGHmucCtZd
 L55A==
X-Gm-Message-State: AB4q+uHTyDrCCWmyc+nMlj5AXcNwQ79mlZ8tV6rhY4F6dzWx59s5SHdn
 A4m24gCmsGJ87h+8vGsrWN10lQBMiXVld2Sa5mo1NTCQsgsn3UK7gCcDeDH0XRo+CA0=
X-Gm-Gg: AZFdTZfsbH19KcFvjdUMtIIOTaJMgkMO4FuEAlpt7iT8fhmYBpsviB5i+G4FOKp2m6x
 tALr1Ewm0wDiW9zUmGj4VipHzd6/r0KIoxohtcvXcVlL/dafUjKAdchkpiSkdGpiHN4mKzfH1gs
 +RBcgxKs0jho3ff0fApKVwTz5H5NTyBkxTVSs6npWBUCqVgUzlJvtseypBO269fZYQJx7BKR4vl
 hQW3wMgvR6KQ4qYIBOiuBUh7D1mP81YT9U408REqz8G2BFW0wVVQbUgpAxavbGuDyDXS6wSWbPw
 y9vhfEc4OirUzgvVLWeWoizHSl1sY0fvLlultH2U+0d9zTanJLUzrpDZUtH0dYPyHvW0m0FwnLh
 N8tya+EFRKa0QA23hTOEqmG2iUla1RGxzp7aY0YYYEqc8EjNoyDqCbAQWILkLuK0wSp3guIUv+w
 ksOgwR3Ff3EM3H0PeaWvBEqJNdwL6jYeFL4u5gKTAbNWme9sJGA1QSr93fmAXMg3SZ+geXbXkGw
 NhsB/7SPy27zk7Af9D8xnyleHcQrwCcR1/PZiWBCIJHYoeSJC+xPhunqJF49rdeMxYBSVXVQEV1
 VNPDR8UntYhAUv8JuVVxjnwrfMlVNDLcsQuSp0P4ST4nu7Cc474F
X-Received: by 2002:a05:6000:1887:b0:4a7:b365:19df with SMTP id
 ffacd0b85a97d-4e0484b875dmr1173493f8f.35.1796764706910; 
 Tue, 08 Dec 2026 13:18:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm1356660f8f.25.2026.12.08.13.18.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:18:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/4] riscv: starfive: visionfive2: Use the common
 memory FDT fixup
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Eric Chung <eric.chung@riscstar.com>, 
 Yixun Lan <dlan@kernel.org>, Simon Glass <sjg@chromium.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, 
 Minda Chen <minda.chen@starfivetech.com>, 
 Hal Feng <hal.feng@starfivetech.com>, E Shattow <e@freeshell.de>, 
 Anshul Dalal <anshuld@ti.com>, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261117-riscv-fixup-memory-v2-4-4731aa6c3fb5@pigmoral.tech>
References: <20261117-riscv-fixup-memory-v2-0-4731aa6c3fb5@pigmoral.tech>
 <20261117-riscv-fixup-memory-v2-4-4731aa6c3fb5@pigmoral.tech>
Date: Tue, 08 Dec 2026 22:18:20 +0100
Message-Id: <179676470047.819171.1198676063098099124.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796764702; l=591;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=t7jYMOoJPAHsUYBL9uhltu9wOzX2ofFQs8rb0U+nijM=;
 b=rP0opAwxFLHa8FZ5vZS6fBp6FpfDSNM9HtBfOuC3dwWrRU8emWg43jN2egwfhDZTQN8JOLW4A
 gTjtpNFZ66HCHuhm4IMBKZRU/CLi+tpeAN2ATvejf2hHagSa68RbHs/
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 00:26:19 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> The RISC-V arch_fixup_fdt() now updates the OS memory nodes from
> gd->dram[], making VisionFive 2's ft_board_setup() redundant.
> 
> Remove the board hook, its unused header and global data declaration,
> and disable CONFIG_OF_BOARD_SETUP.
> 
> Keep the SPL memory fixup, which passes the detected DRAM size to U-Boot
> proper through the device tree.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
