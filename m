Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1920F606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LBhKDW5/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fVKs1epW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFF2A405AB;
	Tue,  8 Dec 2026 21:18:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IudMElboIENf; Tue,  8 Dec 2026 21:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4562640519
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764710;
	b=S9EeNXyC4bEznNUvRMIZO4K90zVZ5U6pNR2qvmXepke3CAU2By7xm3oVpI2DDCCP6h/W
	 iVAcUezTrG6zspbDHS4wJ25ZGva0II26kWtrsmaBwHr6BuuOlIYJPfx3k132H/3vnCEmY
	 lHF/+fpNYLkjiAJSG8fpT/5/txQTZ3lgLmA9O8PeQimLdiDlO7D8tI2nt1RkGIiGjCgaz
	 +t+08fG/u4u/e+mA1roTP98B4GPUcDkAtFDf06sCzHrFayuYcCLvy0VL+nGTlBan1p5Ml
	 2lo/rRtLmvRHVnLvo07fs6YH/v3E1ACRj1EpiHhEDeQHH3mXf8EZJ6zlQa1kZVMrpMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MPxO/AzzzF9p7p4knDg8c0+xzPqA+lnXTXA899htdLg=;
	b=CJCO9ur15UzKuKcZ/gpaZqOZfkncCMXrex8TTuZMWuuDAmHPMh9PfwsfISVKU3l/K6c+
	 3kgdNDWd28P4tYBNLS7iFpx2upx84YYKGQMeN7obIVcj60h+cbc4FioUdUAVeLGv92xh3
	 OLfn+2PX97vd17Gp1LG1ciXW678BcTXirO/a4LRqWmF5/51dgJdZYILKdhMS4csv6M9DZ
	 484f2G4aS68stBnyAWGQOte9DR1f1fxPHiVwDuM2v9vwpj82gOZvPHh7/Zs1DNFqWGlve
	 1Of7mAUW0A5bOfmjQxe9ZjdiNFCPSBG1XIjZAREBo7VVstbNxkxtBF/jNkopVBONjyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764710;
	bh=MPxO/AzzzF9p7p4knDg8c0+xzPqA+lnXTXA899htdLg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LBhKDW5/2zHZcXjrg6e1GW70TxvXyB3HE/+5JKbyPXz91o2ZDWITJqMQiCbBKOFr1
	 evwJArpaJsdRNZToit8haka4eXZW6D+1h2ouMdcbswv9UfU1pSeXTXqyemJIGZPl4K
	 TVbEBFpSvTgi3ZMnb2JI1sQh931S5aHad/cPlhLTzM5TpD8Ooi3PLUAKeviOGzfupK
	 NSAhaCXVaKuD/X8YfKiZh4s6XMINt1n95bK6JFYZZbmliKePGpfKe8aZTs3gw9x9oF
	 Vha0edI09dE8xNLOBa2emcAGxKuvSAmzeDbF/zM/hE7sftlIKqXACxnKH5QmunAovT
	 FpJi57spj5Z6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4562640519;
	Tue,  8 Dec 2026 21:18:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 45330317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 363AD80C81
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KFm5XvtfNOMK for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:18:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59C4080AA2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=fVKs1epW
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 59C4080AA2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:25 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so809979f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796764704; x=1797369504;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MPxO/AzzzF9p7p4knDg8c0+xzPqA+lnXTXA899htdLg=;
 b=fVKs1epWyL5ZwX5+izcBHCp0lQ9+UCurpR2GKX3zoyvXOmNYstzGIDISzYpbK3IPQY
 uNa4X8J9DxI06R/ccHuD8s4xCcm10FcDQV8WFs0R6kRI40Bv5zcSe6yDXkRZ1TsEKowc
 N/TZZKpDnjgTlyczaO6Ka9Eny+DXRpFQp6WdVvTtxguM0YoV8ShS44zI+7Qa0WzulUgw
 8K6HRTCGjzddAxiEf9mtc2406LaqAWoKxnCxfEszfGPAM+6+3s6D5/9onCTXBxIQBwJ4
 ehY6jtuBWGBHnUv4lUkUtXRAHoMiZtUlqXCBGNWv1faAH1Uzty0AaGRtKyQqY11RmJUD
 2lpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764704; x=1797369504;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MPxO/AzzzF9p7p4knDg8c0+xzPqA+lnXTXA899htdLg=;
 b=FRjfS4cMulJnn30sKzo/HQ8gDGmjmymaon6CGzugsJYmmarKNRLNqJiEwixfMgk5A2
 FOY6zvQ7+wHVrI/p46fQ9hPB1P807hVoqkdpijqV9ct0tv6I6KDsKk+nTmlbdqqd5J8s
 pmCR0JmP3AX1hEi/RmfAKnR9xd1nKZP8rvvqf65AWMkl3057oTdOZ4ROW+viNAIxMFuq
 OscBVEMfXyIWMYV6gYB3dynBaqGjaDxgniP9Qwftlq7lD04HwZrTegjMi6hCfNvBpnBO
 bELj9BITP15i9dIxp7sv5fPXaWE9WDKkSflAW7Sh6N+BnvofokMtcNmADZWaFkB9RAb1
 /+tw==
X-Gm-Message-State: AB4q+uHoUPvg1CypzFcnghRe7hPVGPHFHkymqeP4SUSv51hR+gMtNRnm
 Ol8r1F5fghR9lTy3uBw7Ha54vgDzCUx7/GlYoY9uDKeNffeUMCaL0OtGlCB7qpLqU0p+uxITzSC
 NjV3djIQ=
X-Gm-Gg: AZFdTZcMCK/Ic+3ILWGmdLOR4+b2EzIzfAxeTz6HK/NRUpOBj2GF7I37Jb88qSf5Rs5
 9/NiJy6Lm/1K1N8IKJK18dcGppj+ksZXw3EEUn0uV/pI35rjKo9sh50B9M3JKgHXjNB2Ezys+6o
 LUVtG8zdQFY5jUMxvEm6yOLobs4/NVRO83tiCvQik6+qQ4W/f8uL7hlcHHkIy1O8rQUD7y7BwCo
 jSM7nEx0Fo9D+8RvteIBU9ex44Ng+8z8vciBpXGlVupJQEn14Kc2+Zb7fRWY0Gqa5MQ7LdZQ8oH
 1xWQ33RAU6BQoHByAqq3jptbPb1h1TvTcF0tJy4TozivUrL5AP0+iqv9yQ+nOiUQAYD6QAO9Sy+
 qmG9j7X1w8Qtc9WztlKLtNyztYghmVw+GPC16/pDGyCa4HnN+0JHCizsuRvC++qhAsAGcAZRyAj
 vzY9bLbAmPbAPMQBzDu0cJYi/YmcPFYaYtv5i5qQcj8aTxwrj+pTo0evs5Qij4xgwMwb9cLlvQ+
 iWVbEvsaWnLfzOpAeJJVaQOhDjMhrvhK2ITT8htS+9cNcv5cW+fL6ftWDqbG7+jqCyiLwoU7Hnm
 LyLQIo+TlzyUUwRGqrjkaIOdI/nCAkdiwgXREo/+LAKuoTyfbro=
X-Received: by 2002:adf:e006:0:10b0:4ab:1d39:92cb with SMTP id
 ffacd0b85a97d-4e040fcd4b3mr891883f8f.2.1796764704233; 
 Tue, 08 Dec 2026 13:18:24 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm1356660f8f.25.2026.12.08.13.18.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:18:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/4] fdt_support: Skip memory fixup when the banks
 already match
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
In-Reply-To: <20261117-riscv-fixup-memory-v2-1-4731aa6c3fb5@pigmoral.tech>
References: <20261117-riscv-fixup-memory-v2-0-4731aa6c3fb5@pigmoral.tech>
 <20261117-riscv-fixup-memory-v2-1-4731aa6c3fb5@pigmoral.tech>
Date: Tue, 08 Dec 2026 22:18:20 +0100
Message-Id: <179676470046.819171.3239212977562143381.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796764702; l=131;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=KSSu+emQz3NRrcdSzUQM4gpDpcX3Hpk00xQBVgkow2U=;
 b=bFnqAzOZD5OZPRRMZXrSXbrvyiwXuCQmbMXnPFXgDesGlGhb4UncJdEpWQHyXXyYn/Xr/g7D/
 i/Yrv2re6cHDO7GaG5uJbamR1yLejLs8p4hM51O/iN49ONPUc+znw0V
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

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
