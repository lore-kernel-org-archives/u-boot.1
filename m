Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F65606A683
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 11:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RwYzQKOg;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H0HDfkKm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D27E9605CC;
	Mon, 28 Dec 2026 11:28:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B3sO4eBeEEsW; Mon, 28 Dec 2026 11:28:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ED79F605E6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798457326;
	b=gKNreOxq8tnfjI/wiHK0yZQ1IT+B/KA59+jzJEo2jmugRdcRpLSUJeBxi0sPt5tq4ktX
	 pmKC0+BrTGKvxySbGfFuhZpobbzrF2R86V2BP+OhggU24sESnd08Qhbg119YJ7kadYHp2
	 vnv/xP33NLj8BRbHUH7Y+F8JDks9K6ryh6sv9NlTpyxSGD/Mw1x0WJAk5pY3mA5B9NoGJ
	 HCxSAxItp3eIOeZuDaCueO/7biuTyKK9IBim3ql3V4G8WJEknbvUcLMkLxjlx27lRM5Wn
	 GgQBOD2M5Z5KHq7umWx07outxufMqsr9kLUEscHt7TlaNnqi1Z2ez6/dtUKgFCLqljQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9ShoLaCWr4dsGvRf4vZoZFT2vcattAe4gS93uaJBUl0=;
	b=kZ4HXvw+got9OhHT0U6uoNSWGqXR3QeIjsVgJJP1uHOvtBpthXYJJKEE8D2aGOBE4J35
	 Cadjn8WamccjaDyDrx5CewEjOoOSfBuQjlGRvc2hnzkfFeHRNUW0liAeiDpajlUqEd1ch
	 LoVH1phxZnxRHZAucbkzVlBlSe0KL4xO/+2RZ/n2KYkK+emoYn6gEjrhCLvhi37vsw2Dd
	 +ryWYbiqztiVTmyYoc/UdSi+UI70utAJKy0VYvHxQSeF/Sgo+/+Xm6zk9xYvtvS1939lk
	 jQdL6Oi792n/ijNEO5TiexCJRZkpOWipgGyicxDray6g6PKlTfN4FX3D/eJFBnd1t/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798457326;
	bh=9ShoLaCWr4dsGvRf4vZoZFT2vcattAe4gS93uaJBUl0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RwYzQKOgG8IkBhW/ITycuMu3YO3bDPl6GSByEfcMsyRaihm8IEzHelZ4vpOA02dYq
	 79VorB/TlzwnfToVryNY9wADWrMy1RwMnqJ6pMYqGwhwvljGlsi75zzXbVlVjQe4AL
	 yeROGs1VqQkByusaBe/1br8+rAIqOLJATw2i0qw/tz4D9xlhbZKp7+a+WsqssObfH5
	 LrzRhcC+/gnGSme+arBzET1qd6oRAA3Z9bwCLbzX2I18crDg3Cih2vzY0sxyObsD7y
	 /Ea1HgmwxvX6MLk36w/WSlu+LGxsA6HyyURynqwlW2+0KmfxF8HvPzZ1frf9heDV4N
	 SZ+LoauYRLVcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED79F605E6;
	Mon, 28 Dec 2026 11:28:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C45C71A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A2F2A80BF1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Sly3EpDaZqy for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 11:28:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F352980BE8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::532"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=H0HDfkKm
Received: from mail-pg1-x532.google.com (mail-pg1-x532.google.com
 [IPv6:2607:f8b0:4864:20::532])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F352980BE8
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:42 +0000 (UTC)
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so2141423a12.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 03:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798457322; x=1799062122;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9ShoLaCWr4dsGvRf4vZoZFT2vcattAe4gS93uaJBUl0=;
 b=H0HDfkKmiIjwIBWDLS1KElJGOCuivFJ/LxYP29GAOsLAAFEB2WQSD9Av4N3dXaY2/8
 bF8CRoJAQVVYFcl/EpdqlxG2WpTuswHA+ZuInOj4ITC56QAoY7i7UOhWA/vtcPYkEf/y
 +TL2avouOCjYDHtxFJmywO9gx8+MXS93J3wYRuKFJQHxfYmdhXeKF7GLsMcgtylh0abz
 OheoB2IUWAxGFt3XYg6popATwVPCZa8RT21oODvUHv3jArv1rINf1gmtPFBjHEkmPDq9
 g3tNKd4aB6hw3RsSvURdEs6oNBTXVfQb633qEmKt4b/z6cVA/genuTl7bjSMjzvOuK6m
 A1MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798457322; x=1799062122;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9ShoLaCWr4dsGvRf4vZoZFT2vcattAe4gS93uaJBUl0=;
 b=bk0VFbhDuEO8hKo3D0IhHVEV2PYtDqN0KmvtUpJC1kdG2BQRmdknBU8hQ3xAlgyK54
 QZlYnmCVZFpvsme1ok8aqr1EGCBIvf2+CqQQWKtjfUsY2ah6P0m3ObOdhh0MgamkUS9w
 sUxtdY799+aZmsSsE+fPVTUxwloptiTjmDNeOR0ffUwbQxfZfm0XZz3s5IBwKxqnN6j/
 pE0oIpkvXw9d8kyN7M5bmZVussyqORoBVQjYpWeU0Pdd8aQu7SCkctDEN6SjrWtHPtSj
 9yxQi2ehgbpPFUWZIgCxNaan2jgYnt5q/7KjXS6ExUuMIWEhrcAb2UuiJXidLtOdRlHj
 ty/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHuPoRNt7Y5M7yJN22M6dalnSB58AvSmNuSWDTsnyMqV1Q784+dBRYYEB/M1Bd3BcfOjN405sE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFYMD3Dr5PVMTR5Db523YOgBMTTrj9xbWH7YHJn68w4s/7Bcc4d
 j0ijszxZ5dmt2D+vkJwaPpuWiH+5VYhowFA53mbx1pGGw1Mw9BV5QwUoKq/RqdrnpA==
X-Gm-Gg: AZFdTZclwOhLaZ1ip5XAakb2ldyYY4Rt6frYa0TOixir6CYKviIOqSDVPA+9kbGKW4e
 kt/n5qMB/IibEmfj5PZrwXBkfHbfjpcGSX8Med2/c/zAaex8EC02HYsK3+SPyT75OJy79EyseNt
 +X0o3Bv9ywTlpHKP9Y8cmZ186clV4o8tgyFvzyRRB3nZg9gvfmzDbB2dH6/rheSZxnjyK6+G4Ce
 A25NrT2SsE9Oa87rqKXupOG6nF1zIb+Gfz5BS4Irgh7v29tFAzso0nnyLZmCDjhlimwq6QAlNkm
 krY+xn1VZEc3htL8hekCmxIT3aAnA5N/6glEmbBAgtjBsorQXvY6Jm5HDb0CoJLnSLX1Y2Jt+Uh
 yNb0gWqNjSmNAWoegwTiuxwXca9z0Jn7ChLW1Ig0IfjQM042yQoEW/G6snyKvuIojKFEG1X2UZF
 /GjfAexh68lc6ujspjWs/fDtTV3b5v58Zv6CGaL6WR7yw9ipnGl/IrQClBPcrele+oUEQ+wMAaI
 z7R74f9ojNYdxdC0YxowZaU3B5s0NpO2sBwNzLfpXl4vJKqNVfGCzI1pmxFjZwfTqIw3VK5NTGc
 QHuPTO9lyk+3DUb8zUMcfR2RNQXlXhLD98WC6lArJcVFO70B+INHTKzTDzEd2V2LkkV9NE4lCSU
 6eqQVdTPNKdC+0fBt0EVt40Tlcj+FM9Wnpw3a4Lc=
X-Received: by 2002:a17:90b:35d1:b0:3bb:ca6b:1d74 with SMTP id
 98e67ed59e1d1-3bbca6b2668mr13683315a91.35.1798457321847; 
 Mon, 28 Dec 2026 03:28:41 -0800 (PST)
Received: from cantal.lan ([58.136.73.247]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c27e43c6sm46250093a91.12.2026.12.28.03.28.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 03:28:41 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Bitao Dai <btdai@terasic.com.cn>, u-boot@lists.u-boot-project.org
Subject: [PATCH] configs: socfpga: Enable the EFI loader on the DE25-Nano
Date: Mon, 28 Dec 2026 18:28:37 +0700
Message-ID: <20261228112837.863300-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DE25-Nano inherits distro boot from the Agilex 5 SoCDK, but the
same configuration disables the EFI loader, so the default scan skips
EFI/BOOT/BOOTAA64.EFI on MBR-partitioned SD cards such as Fedora
Minimal.

Enable the EFI loader for the DE25-Nano so distro boot can try the EFI
boot manager and the standard AArch64 fallback path on each partition,
after its extlinux and boot script checks.

Tested on a DE25-Nano booting Fedora 45 Minimal via GRUB.

Signed-off-by: James Clark <jjc@jclark.com>
---
Intel disabled the EFI loader for Agilex 5 in its downstream U-Boot in
May 2023, in commit 6b3154785240 ("HSD #18030085572: configs: defconfig:
agilex5: Disable UEFI loader"), which changes nothing else and does not
give a reason. The setting came upstream with the initial Agilex 5
support, commit 386fca689609 ("arch: arm: Agilex5 enablement"). The EFI
loader is enabled in the Stratix 10, Agilex, Agilex 7 M and N5X
defconfigs.

https://github.com/altera-fpga/u-boot-socfpga/commit/6b3154785240

Commit 6f419247baa4 ("configs: socfpga: Permit EFI booting") has since
enabled GPT and ISO partitions on the SoCFPGA boards so that they can
boot by EFI, but left the EFI loader disabled for Agilex 5.

 configs/socfpga_agilex5_de25_nano_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/socfpga_agilex5_de25_nano_defconfig b/configs/socfpga_agilex5_de25_nano_defconfig
index a51b0aef909..4d029d96ac2 100644
--- a/configs/socfpga_agilex5_de25_nano_defconfig
+++ b/configs/socfpga_agilex5_de25_nano_defconfig
@@ -5,3 +5,4 @@ CONFIG_MMC_SPEED_MODE_SET=y
 # CONFIG_ISO_PARTITION is not set
 # CONFIG_EFI_PARTITION is not set
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x0a00000
+CONFIG_EFI_LOADER=y

base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
-- 
2.56.1

