Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894F6606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jpzgXk6Z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Aiwwh7S+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F6D386529;
	Thu,  3 Dec 2026 18:05:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DsSw7pskPJ55; Thu,  3 Dec 2026 18:05:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B224D864E6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796321144;
	b=IzWQtvyalUEWCep6Hqwyd+RfcvfCoeRGXv1qrxOCk3ud6QmY4SKvimC5qlCK0bIhJS7Y
	 SnXD5xtj6a5Pa8e8vU0JQE+gDMGjMFBdFdTnkROQnuMgTjqj7PVd7/yar/3YgDCmG7MJG
	 498mV2OqPOKLTRWoh3Om3n0axvBt1jgTfy19DHBaXS85ixXDtSb0BHQzkeJOxpJvDS8vY
	 KACpPVgcfkY/UO6sUxwvyfGzzqv7xgfiQco//HA3izddUac/Cc3QANdtZ5R/1mSqFeVzS
	 O944pwhXUhugLqvg/6NQjyeru4psbq800hQ7Ettl5Mit/nJTPDved9RG6vgMH9wV1Mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796321144;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1Pnq1j6KsY1Gg85OR1EhgdDea+fTKYSVYUZvaUJ5Opg=;
	b=QNMOqY8/UsktPPRdev1ZrF3jzqqS5d6qjAGNg8fyK/xcoik/W9XdOY51FsNW8CWtMaP4
	 Hd2ChdvaS/QVg7Y22hUE4q7T3hyP+MWF3Er45j9noxsNU/+IMOHnkS6Y2rvhx3UjjYNot
	 WnzA80PVvWwtyyDG3BDcNk/v/rB3dq86hrY+2fu2R//CnJgxrkHrOFw74JsS0RE+fDaYl
	 xBBkPCA4b9xx0BJ5hc8U3NYjQsoGD3g1UwvbjK+3aaobuOW0vGl5UJU75bdGZH7ZV707m
	 aXnihAthJ99PTS6kCaNgGQkCFv7DpD+qFWQUmu8c65l95WReKVJfixpazSkyDCW4iUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Aiwwh7S+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796321144;
	bh=1Pnq1j6KsY1Gg85OR1EhgdDea+fTKYSVYUZvaUJ5Opg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jpzgXk6Zb+fieK42rdzljMXJBwci94FqX5ZZ0RilX5HUVZ6EeAf2/fQHgkDOb2awf
	 p8FCNOAPCHJ5BHeDBTrrWQ2NM3DGTfAMzpXI0cD6Q5V0G9ctcWE24JNAzwxgfDnAFS
	 WQti9braUh6+P0+ELS9fcNtPu+lGzcBPlq24GQp/H8WXuOwCKnKFHTvaOBKz0Sq1i+
	 FCB2245O+mp9UH6fZUlJhLwky1m6pZ17B57NbPKNGWUPmBCSRYqaKYrpLXSUlM+wGn
	 binWDbPfMZua2zfXHih4SOWmAC9nVtTk2xcJbE5ofOJd7WVz2lsZRlSffqxAF+FY3J
	 zfkEYh7YvIcCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B224D864E6;
	Thu,  3 Dec 2026 18:05:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ECF1A2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D2D3E86529
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EOSvQWQm1Xd3 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:05:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 065AD864E6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Aiwwh7S+
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 065AD864E6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:40 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-491971ac844so116894f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796321139; x=1796925939;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1Pnq1j6KsY1Gg85OR1EhgdDea+fTKYSVYUZvaUJ5Opg=;
 b=Aiwwh7S+5HEaTRhhlXaRm6wdWf8nDNWp7++tzWZXep/ef+p0jXGxvxuqg/9cvoKCjE
 k+3aQZHK+wp3hkxboH0TjhxNKFgEmA/4QXHFz6J92MhNNBDafn9TkocTWEd/KO/ntck1
 lfyaS8mloTVM1BZl4Sxp9dPe4RBPbBn2s4wm3W5eVHSLhzk9E2PPUAN0XJJ6WLfjcl2k
 oy5BoYby4Icxbow57aEy0cNtvWmBYflwAtQozWc6wyYoqRfj1xXfPoMABWVdEdLIab0t
 hjlCTUjsEhuxmbDQ7wzKHZKuAopwSxHadNtcp/24dn/g3V0p6MaS8bZuJeOpJfDRbM2c
 LlkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321139; x=1796925939;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1Pnq1j6KsY1Gg85OR1EhgdDea+fTKYSVYUZvaUJ5Opg=;
 b=CMVU5qkQHftIP+cHh1I+ut4lG4/SXgcuBm/0yUrP/SG+/ttAu2bWodfk7/Yld8PynC
 KK1L1OHoD8ODyp4yQ8Kv1y78Y2KoACGBn1MsBj4bOYpMFm0xH/LEZlh4UCSqZaF6yVMR
 rk+6Pf5hDJ+NZIVKdsvtgb8lMBDGDcKTL+BvD8xI1WqaD77XEH6dFknPJKPrPGAV4IRf
 vfAVcCz3fBuzLzLJZ1UXBHzyf6EDu9BEdeQznVjMwa06XvdE0CErk2pQhPJWGn36N6ID
 hKb6h2qg6a12cv57PNwMI0lgtViv5iFAibwjM6Kbse+RWdZ9ulJs8Z1b2l0S9p/mgXeE
 BNvQ==
X-Gm-Message-State: APuU4Z/3efNM5RlRSghlCwzH1nj6jCECu5Kw+pBIExjT5B8dKJpHk9Xb
 z2y10OumTP+ZqaNezueM6PQDZqjDXm5y8x6xxttPG7Bf4rr86MGJzxg4EZSEb08P4tE=
X-Gm-Gg: AZFdTZdVArZY3GQaU+cZxmAyvxM56ULzGlE2zRKfHPc8l1DGUwoaG5O7UM4iJAelpX0
 FiajoBpAyx8Cx7+686RUS8XrFfuxbjb5rnzVuBN/yqG0YydunKKynCqfZqiojwQSu3Pm6bnvr3i
 EwJoMCMl6D4VTxbK4ravdaQ7PcEcUU3XqK28wqYxDpgybPQjJqrFC+SJFAcLjZBRIjdR9DCmQtO
 TZ5A4ojOyxzcSszrm6uuWqE9ghsLEVuQHlz02tI8ohdNEmsipKhvmD259LTICKK6VJFxX7sFOee
 EcnjWADkzokT2PdCWQQuwk1JC9kV/+FCwtjtx5oUM9VTGUHAGwddLiMrEz/tq244+K+q1R+fBWw
 CLuYZhLMEjJyrBWjyxOSn6s6wSHPdsPyytdkkHVDTU0vVufbe4ZJubKDUJRkjTmzPNu/5vh6dcE
 fSoPTaPCnQJl+GNrECtSKiTWggb/F9Vil2uYPOk31jI9fAb6cpWiqOUNcZ6wmzpfCEBtcfreBxz
 mebooY3JQLQ2i6TraDSSNqq4IQKNthZZED9gLL+iyAe4JQHW91UO6tuTDmHSbJoxO1IlfPKTkMH
 fleN25aOa1EQG12BxftBIk9hf9nuqISsz7J5S/TuNDuM95cYGRQ=
X-Received: by 2002:a05:6000:290b:b0:4b4:55f3:a7a3 with SMTP id
 ffacd0b85a97d-4b455f3ad35mr73486888f8f.45.1796321138750; 
 Thu, 03 Dec 2026 10:05:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0b0esm638098f8f.6.2026.12.03.10.05.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:05:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/5] riscv: spacemit: k3: Add SPL LPDDR5 initialization
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Udit Kumar <u-kumar1@ti.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
Date: Thu, 03 Dec 2026 19:05:33 +0100
Message-Id: <179632113395.1655575.8246182193346901643.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796321137; l=699;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=kXyltl3hDBb3V3Q8vsNGKVgXAxYoJmk3+wPqzuCG0Qc=;
 b=5EH2IEtQoLCVjQ5AfDmEvV8N/6i6qtqtpX5KxKOxU1uqdjonOkR4er1+wwebsQ9b2e9sHZea6
 TGnbFe+0SiTDNyAx2HlDQ9aGpUlpfdI44cJGZ5GSfEPxNay8K0YVZzb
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 14:26:29 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:

Hi Junhui,

> [...]
> series in the future.
> 
> Tested on 8 GiB and 16 GiB Pico-ITX boards and an 8 GiB COM260 board by
> entering BootROM USB download mode and running:
> 
>   fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue

Tested on a 16 GiB Pico-ITX with Anand's v3, Yixun's SPI NOR series
and your "Extend SPL boot support" series on top, SPL flashed in the
NOR fsbl slot. SPL detects 16 GiB, boots from SPI NOR and U-Boot
proper reaches the prompt.

Thanks,
Guillaume

Tested-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
