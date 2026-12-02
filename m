Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD20606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 03:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dZoOa9Mj;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=WyRyLA1F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 97F3560785;
	Wed,  2 Dec 2026 03:44:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dT79P9nhLpjj; Wed,  2 Dec 2026 03:44:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D2DD060781
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796183044;
	b=VOVLidAqWbJJwtmJCpLvcUvtaUhtQUoUU2h77TXopLT2WlpXCeRYvWBTBH7oUfqJA4Nj
	 OuQcSnWf0oV7lK//gRG8RV1Ic1Y3cpdyekln6XVlpVydR53vbsfBaVAbnsE4Oss+73gdi
	 lSKfDNPGOJW/Qe5rDsJ3voyPEujtAeP0FoGmBURoo4hLOU/Sktqm6aNZtTVeG8UnooOHx
	 D3O1RUT5s/UmDGZQj0IBS0n3DKI5wz4iBC6GfuqxDnhIxqqooMOv26QpVwwOOZ0NyefcQ
	 FOpGXAu4DSQ7Fbw8ne8YZz6NxfLcy+fMLRS3N5uV8I8/Pk+QuNuygcgdfeNqpgvBvqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796183044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kRzpBDkvzWOG5tQaWkPPLT1H4tDrxFpbtDaWhzXoHi4=;
	b=OQRhSsQvrWhm49jg01l1cnGGkTGSw0aHquqJj9c1g6YElFXKqRdBhdoUWdh4EqYdYePC
	 BVPy4pDE9vFMOKQlNT4xGtnTo/med+Ft+/5ETz0zYzo3RaA2qLe0dcUNDJHonLjUiirRn
	 mb1fnbQWV/aMyyhnfD/oaT7+pPOMViExzm3+UuIrBifjTxsM1u8U0xLHYsKloRFKgB7sH
	 H/ijGACwFTvbGpVgsZ3p2pybzhNthCQ6376EEW0KiEHeERyzt9D39X6prMp+90KtCSMop
	 Ll6EgcInbFKirkGR2j3rdyGioJ9khXa73bi99QLAHIdn9c76BCPwiTiOQWnME3VJ2cw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796183044;
	bh=kRzpBDkvzWOG5tQaWkPPLT1H4tDrxFpbtDaWhzXoHi4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dZoOa9MjaMYOJzPnYgO2gRjSW+6lP54iRX8qgBEDhBluYWA0BKjcRT/bvBMgoa3Cn
	 zF08h4UaS17htENnQcTmfPeQ+Ksjl7y/UL6Q8mMDBpAadeqvVrizrTJeUKLwpSVtcV
	 NGZFWO4UNR+e7q2iU0VI5gJxCuFI4WJ9zj/6wagPQTVKOFV7RTfOIKV/zMiTfdPaGV
	 UYBcO0NH/76Jbi2D4EvlYcO3O9CEp6dIUorCA9w+7QYaV1MAAwXz/nJoqQN5EdFu1k
	 t2i0sufat6regfP/OmPSNQqt+mkb0LB9pUjO+1nn4i2D2hmZwqq+TvIliMPWRTd1Z+
	 29nW6viok0Kog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2DD060781;
	Wed,  2 Dec 2026 03:44:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E5F17325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:44:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D74A180E19
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:44:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PtldEOMqPtqg for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 03:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2048280E14
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12e; helo=mail-yx1-xb12e.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=WyRyLA1F
Received: from mail-yx1-xb12e.google.com (mail-yx1-xb12e.google.com
 [IPv6:2607:f8b0:4864:20::b12e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2048280E14
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:43:59 +0000 (UTC)
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67be1e468a8so12180582d50.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 19:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796183039; x=1796787839;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kRzpBDkvzWOG5tQaWkPPLT1H4tDrxFpbtDaWhzXoHi4=;
 b=WyRyLA1Fn+DaoE4q1VqCs9SXqxwv9VA0oDYacQQfGMo0WwHUqyyGnYoysoYpwNPUlZ
 ICZt2Fvrmd/ZczuEFQYkUaqtNRvAD2G0A6N32A/PVwH3lUCxVB79UW60NJnzbHK89ye7
 CC49IQY4Aob3ByIfvSvlPkT7cTORZD5pz7o4BymBrm3XPkNUoREBIZLzfA32zMIQ9ytD
 6LZS3qd3+8nULruxQ54ZqkRB0LH4I8EmQMa+7Dz5zlfdDlF5m93V3YzyvBNOqCxTVERz
 wdxoo4GeRW6ktEUGUsjdOHeLE0ZiLtEzdyva9tFR2P8wIhW7T8l4tWTIEgMLr981GMWi
 G/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796183039; x=1796787839;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kRzpBDkvzWOG5tQaWkPPLT1H4tDrxFpbtDaWhzXoHi4=;
 b=hIuEUdybT5WKj0RjZIms9r6ZucJASu21a+DE3cjApy/AhD/X+OEj6eQlXktdLtAKkY
 5XDuSCNB0g4HXVEbSlCfEDa6oKkZaKEM83eVroNl4AuQ/VA1KImoZkoLDT7A64bUHbZN
 177vuN8ZWbpvjsXuTWAcs8H5hg2qhnFhZSlxMuDqnmGw9W1ViZ1ydFpeij2MCEERpI6Q
 4NUHH/uyb88sQaGgxaZs04GGdwDM8swnk/iP3ele7Pnj8xdrfqSJxaTAixHm4wfhmgXb
 uwraEe8tvIkj0+z8t4oOp8JGbrg9/4GeYcMXQIxL+Rqx8ZDnuQHes5+9gRHCc/Ao55Dq
 ypTA==
X-Forwarded-Encrypted: i=1;
 AL+hErHUY78f0cp/Q4lCOZR9P2d06+vaB9x8NrLHzv+4Pvd5RSe8xthbVqUDxuI1jAwiYE5fq6Qmkk8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8LdbLj7MmwFmlYaDSgsBSiEaNTurbyroeQqy2PK2TSEtatLp3N
 uwgpoYRJvZEZe6jgEqTz+N6mHugSSSZsosRz7oZETxFrA/8KnhBjj540nDr187LB9Rk=
X-Gm-Gg: AZFdTZfgrPzJ0wJVwBMKd8Cp4ThKh+mDX+92ja7yId7LEMLXv2zhcVMi4lZ6RGXPUpd
 oIrrYP4KeZhOW/SB4WhmSoj1a0GenTRrXl9Wqnr4rMKsjPNDPWh848MxDuy/65cnzL+ccKlPxOz
 he2SCtqLCrlYLeokqIY5Q1W2uMpK/rBM3YlCwvguV3ULlY3KYzWA8A0ddVhzis6uruwVmdnPB/F
 +FzpBZl7oiy7QESo6CjdFetlZkOtsNs8DKuoZQqi73jKxH6S7gla4tXkA5OlMo2eNCglSilVjBa
 06XAQAhrvckjMTtJX6Ym3qvul4OIpNClVMWDy+Qu0S5NZMaVDHEq1qjb6LmZt1ihTZ81mA0OEZx
 loI0hNAcwqt9H/j1aCgiTXafuITnUooyKR3KOTCwyKH3iM/pZwY+4ajCdJEGoJ0oQOgeK24IV7v
 6WP1lYO6iKs2TZv4EjyHgTquezPLvKT0t6RSCgResVnaty7cK78PpBZm7ZH6Gh48cEFyG1ciXeo
 p8BbTLH0Rg+n1qTRjz1xc5l4M28mlwCwGZ/5yMY4Bgel2tmawxm4Gl78EynblmH8sunMDXK3ant
 uJ2xCVwHAW09YdOP8Sygok7L2KDVPRzDZGN3nJJnlDD2/WGXXv4Q9bxOpZtdnrS4Cex2P+RqTge
 rTuXYLwr1
X-Received: by 2002:a05:690e:43cc:20b0:679:c0f6:2c59 with SMTP id
 956f58d0204a3-67df444c6f6mr12493140d50.79.1796183038800; 
 Tue, 01 Dec 2026 19:43:58 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:f185:d25e:ebb6:9af])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df337bfd7sm18170689d50.15.2026.12.01.19.43.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 19:43:58 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 01 Dec 2026 21:43:55 -0600
Subject: [PATCH 3/4] configs: tenstorrent: add Atlantis defconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-atlantis-v1-3-0533117f3090@oss.tenstorrent.com>
References: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
In-Reply-To: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, E Shattow <e@freeshell.de>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>, Guodong Xu <guodong@riscstar.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, 
 Chris Packham <judge.packham@gmail.com>, Adam Ford <aford173@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a defconfig to build S-mode U-Boot for Tenstorrent Atlantis, with
working UART.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 configs/tenstorrent_atlantis_defconfig | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/configs/tenstorrent_atlantis_defconfig b/configs/tenstorrent_atlantis_defconfig
new file mode 100644
index 00000000000..acef26b94ce
--- /dev/null
+++ b/configs/tenstorrent_atlantis_defconfig
@@ -0,0 +1,22 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_SYS_MALLOC_F_LEN=0x10000
+CONFIG_NR_DRAM_BANKS=2
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x6000000
+CONFIG_DEFAULT_DEVICE_TREE="atlantis-evb"
+CONFIG_SYS_LOAD_ADDR=0x200000
+CONFIG_TARGET_TENSTORRENT_ATLANTIS=y
+CONFIG_ARCH_RV64I=y
+CONFIG_RISCV_SMODE=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_SYS_CBSIZE=256
+CONFIG_SYS_PBSIZE=276
+CONFIG_LOG=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_CMD_CONFIG=y
+CONFIG_CMD_LICENSE=y
+CONFIG_SYS_NS16550=y
+CONFIG_SYS_NS16550_MEM32=y

-- 
2.43.0

