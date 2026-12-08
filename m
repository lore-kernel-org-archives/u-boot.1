Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5FD606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SETullPr;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z6ION2ME
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C2E1810D3;
	Tue,  8 Dec 2026 21:18:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WwLwzlqv18ET; Tue,  8 Dec 2026 21:18:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 040F4810C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764714;
	b=VBFjeqZaSYUup98ShwXPBjjzJ0dZ+ShvobuL2LlPg0TIeLHHcWr7IBeOMa9etGKjbQgM
	 wdTaO4vIWJ/7QEl6oOrDYN0Sd/PcsNVTDefVfDl5pp8Fpv/DlGCNLDXwWvEwkOHuNqxql
	 eLn2QeGeGMry0ptWkoEb0xZKwpAmSl4W6vskC+EcRbEOGxXE6p5pitptV08G1gBtbBZMI
	 dOeyB5rwNKNHlvqiX5aIoNHtQMIyl+Y9ied5V2pT9JhT9WJndNeWlpR8lqQn1Nybq7CZd
	 ED26qqou8IulzcBZcGTMBnJqX43KeRqD2MCWIgbHdbRCT7nMAxeTq8dIauOuuj9im9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5XbQDWUO43bk05sEBlfvt/hD02QhbkLovCIvjkTTyNU=;
	b=qFyd8W5EeuWpU+8LOEHhCkaIlnsZ2sD9kGUU4phiqPrMXv8WGag2OyIXbLgd9CHZiONG
	 uR09VzKLViMhv5yqQ5dO+g06+0GkhrGZ5MnBEi2ImkirYsnJT7d/dlQkOL3Pz3M3QgV8h
	 DjjEOBC+8Q2MzyZnMupraud8ZWIhgT6xqfzqXaTHJm7xUIJ60n5VifB4h3wHwICuQgbi7
	 vS6iNQlvw6rTn5hjAZte1/3g9rnxwaWealxc16zVRKjaqOU8okYXPyHEkajICL+LR6H5I
	 et7Liz21xTwSMUN4xAagpuEL8HEMeEZw185wCaLqckypXk0h55gV2q/G9BNS5UDlfyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764714;
	bh=5XbQDWUO43bk05sEBlfvt/hD02QhbkLovCIvjkTTyNU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SETullPrTmYQDq3CaWAHuB2jQapkGRYZ6DW55M6DvxxE0ikd4BmKRea7wGP//6ZSs
	 zf/0LEnz+wDSCNdvqKuhxkQ8Baf4c3RoUu26IAl5bAwDI4d6Lnt9DMxKlWUFuQ19tH
	 mJG8hW5ytyqgBbCf3BrP0g99aykQg0SHOtYZ6fpgVDy0DR67h3ROrHiqtX7DF1xs/O
	 ZjFDNZ72wmkSQ3LtJOquInR5C40TzjiezdBwoipW7T3M3SDIYCR6Zk8UvKmpp8swO1
	 nlXYLqaN5BsTvn/jx/H42gReYSiUrJ/ByZAmEj2YouI4yrYi/VawfgbPnckbpPEy23
	 ww577Y06Gw4Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 040F4810C8;
	Tue,  8 Dec 2026 21:18:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2EA0B317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1458E400DB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AspPw6Ao8MDV for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:18:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 38B804005E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Z6ION2ME
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 38B804005E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:27 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so183740f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796764706; x=1797369506;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5XbQDWUO43bk05sEBlfvt/hD02QhbkLovCIvjkTTyNU=;
 b=Z6ION2MEAeHnqLO8Odaqp16w0eOcJ0Z9kW/HHpKoh3hsgXSqfEWmgSE0cIPWGijX1Q
 ofbeqxwZFhSJ1Njc339Z5T78NrdFHqt3InYqtAJmPE4j2zm+rls0HDBs48px/htjsMeX
 nSysjU2tkPnE3z8lhOVP8m9KBNez1FJRGWAfoHJ/N8LXl2vX5KwseYMFnaDuMGNhlOgj
 PADjdKyi3lTgvd7aiEz+H4swhivXWXYR0u9Yiq//PFmXK/YCIx+b2aD2NJIgyKZqY19g
 o4r5ZcC48SJzGDjuEDcGN6eC449TEgfN9IQauZWa2/VvNlvjr67czULnXQ0HG0cf6k30
 osUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764706; x=1797369506;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5XbQDWUO43bk05sEBlfvt/hD02QhbkLovCIvjkTTyNU=;
 b=DOQ1VgIKyi8ff2cajLqT5ax4yzx6ezC7KIC+PJLlw8DVCW/d6S9pbS964oJ/1goUbm
 YBdUtsbcx6MROIzAkJSgWwnw7zIuEi15Rwkf0BAoc/NRT0FCfvEHG6jt/8s9ooV+lS8u
 AlAcvkcnwS4IFQevF7lWa6DseFauxBABNLGlk1V02B2tE/shU7g/MKos+jMzyg8jIDWv
 RZBFux1/MDhqygerpb/lWBh2WcETLtScvLlt+bryA+4EFlHSc9i2oA+9CIoBjUKojDpo
 KZPLTtzViJcSedSAWvdLGP8W0Z5X8y34e9zRA6plJJ3+5iH/AyhZRe4GB3GuihCM5shj
 lAXw==
X-Gm-Message-State: AB4q+uEB0kDjQKXyVbG0zHxcz6dJnCcwAonYlehrjEggckK4VMEJyzKD
 nAqTFz19qOK4IwNgayLbuup2xuo/LwbxNxG7Q3AiNn3wIEMdYBx7/hSaryOtLlK8TxE=
X-Gm-Gg: AZFdTZdpn0EoiV4usgRuGPWU78W93HgPvayxKvOaj7t8XsCPbmXwByUSWifJXTHjfH2
 QofMtjFPbF0fkbqFyu2rFZ4IKvwXj8GfFfo4d2peZ7acs0WQ5krHpYVjaPl+S6DYNfhyQfTTYZq
 4iwDOrwT+BNmeVNL3OYi9kdWiNcfer2sOmklPV+h828cfdEPZtsjyqjTDWIdmK+OGAu28DDfZ0F
 IGiH8GXERrfLH+drpVPr3aPzMFRr+VQsOsnr+d8JGR60MMjqVZnj+LvxAazfvibbZ5HK5gAJoow
 VLSOu8iyzmYeIxuZ0b846evUPgN0hSh0ZBaW73Ny/eNlER1XQnkpslAD+abVicpyIiiWyATYsNy
 Wzh9PWx7aQa7Ak25w9Nt4sCQYJRyRp2/L5fnQugCl4w2LlR12oN/t2w+USJV0do8/7y06RNxtVX
 tcuolNcU6RaupKsM0Zufoj16O0uM6AKj1IzXCl1QCP2ZPoqmSiKTq7ImQEljJyf/SVJ3qMYc/YD
 Dbj8TjHwkgHYgFG4JQIx0OcCd14t2qEioeFMSGXb87DK1JRIK6ollL42H6tXQy32IWnhSf26Rjo
 S2rn5JB4ONg4Xbpf3LELz2HJlaT7sw7EGK/MM1VrJg2wDEyfiB4=
X-Received: by 2002:a05:6000:2483:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4e03aa12641mr1503211f8f.0.1796764706105; 
 Tue, 08 Dec 2026 13:18:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm1356660f8f.25.2026.12.08.13.18.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:18:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/4] riscv: spacemit: k1: Use the common memory FDT
 fixup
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
In-Reply-To: <20261117-riscv-fixup-memory-v2-3-4731aa6c3fb5@pigmoral.tech>
References: <20261117-riscv-fixup-memory-v2-0-4731aa6c3fb5@pigmoral.tech>
 <20261117-riscv-fixup-memory-v2-3-4731aa6c3fb5@pigmoral.tech>
Date: Tue, 08 Dec 2026 22:18:20 +0100
Message-Id: <179676470046.819171.14054649156440176237.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796764702; l=483;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=Wbf9wKIWTxG/AaO2/DOeQoJEvHgHWdRLSn3NHjV0tAc=;
 b=pCUeYv9Zq4Ed1R6uLWG+pW/UuvMviqszZtHoIzWkcVZJkMYYmc2NmpzIuFvAOH7PiXB1AVY6d
 KTq2kp/R3bNBvqgvOWes1jOkT1TN7q8FLS+59x9cWtbO9S0N42zyyJZ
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 00:26:18 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> The RISC-V arch_fixup_fdt() now updates the OS memory nodes from
> gd->dram[], making K1's ft_board_setup() redundant.
> 
> Remove the board hook and its unused header, and disable
> CONFIG_OF_BOARD_SETUP since no board-specific fixups remain.
> 
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
