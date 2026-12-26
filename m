Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35218606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 09:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FJ0Ujnzh;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jWHyLqag
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D20C605E0;
	Sat, 26 Dec 2026 09:53:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dXe-B6KQAkM3; Sat, 26 Dec 2026 09:53:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5DEB9605EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798278786;
	b=be11SBv5AtesIl5Dtaysovm/eflANnDpu66zrx+JHAHMwGvDpSfnPhPoO4XC9+B3eHbH
	 u/+BPABiy8ZDrqZ3bjUqatuWqWpVAbUXA6MJ+PE7U+JCZK9sgUPRAEYg7TkUxfWSBSmb9
	 6E3ccZ7S3ZeEJju74lRegXEi95QvIrTOc4eKw2eGZrK4Qmqr91MCvd7Q95nXf04i19ux6
	 Hse7ZEO71JzW+3oSLoHl9RDXvyAWkKaejuuBiwNECcwqIvRgc6AqiSBrqzVSArY0/2q+2
	 kA3y0Mcw/Sh0SO9uUEIkhdX4yySKIe6GCPXEsBWA8z+n/PDY5M8LmEzMshg8Ngvlreg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798278786;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dbDXLMy8saiFVy0lJA1DNvCvRWFNGuhI4wJstZ8+iyE=;
	b=evazVO+MdMYiJVLmGWII7Qcnzi6KJ8vJlRJzZ2KG2cO8CILXJ2ZRBZk8p7E7B1GpHd/r
	 PwgYi+9Zvj1EZ23i3NhNkLB8BGGz/p/j6YEBkMKml6aUO25JAHu/oStR7PJsHiDKeBipB
	 97dfMZaqyPYLeYYoRBY4xg8LA2gImUX5V1cGxpNZTU6xlCnD838f7gxIs05o91dQmYIMA
	 8jnYULbGim9Up6L36KTONtDPGQeUsynf02blBHX2wvaAeckhfSFjafYNyTO3Rw2LNdJs7
	 xYYY9Qh6etiHgZ04STwYKMdg6m29WEb12s0+Ae7t5wFKHsqzmFwQLAGL2qEmrPiMnHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798278786;
	bh=dbDXLMy8saiFVy0lJA1DNvCvRWFNGuhI4wJstZ8+iyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FJ0Ujnzh0McUEYkauHngvCw/sN2LHDvkDk4lev5dZRaIsv31CigsqnrsXshTl+/SG
	 Ncw3aCqNlE3EksskmwDyWQ6ck5ewPz3z0CauyC2yR3O5XWFUXEa2lVQdaWxKBvgoHe
	 ar9nlxPTU8qmK1DCvwd6jeCR/g8pbdIv/1ZA5hLnHofD9W6vM4KVxopMh9NFYASvj1
	 RWzAgL0uh8xN7AZg/9OFeiYvHFASv2e8pYGaTFdkLtWUGWCxd88kUyYx0r1qAxh9bF
	 ZNou+MBB9/5DXx+TUmOMa78BExY72a4c4NY/59uH77EHWGT7lNTfoYzfg4Z5B/qkTM
	 GgymFl2soybHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DEB9605EE;
	Sat, 26 Dec 2026 09:53:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A711922B
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 98C184062D
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L0tizLNcQzdn for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 09:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4C16140619
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=jWHyLqag
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C16140619
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 09:53:01 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so20638035ad.2
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 01:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798278781; x=1798883581;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dbDXLMy8saiFVy0lJA1DNvCvRWFNGuhI4wJstZ8+iyE=;
 b=jWHyLqagn1fFZzTbnm9Yp+UUJeVCWHAKttMIsp779Dk+Pa4k4EFIDDgugHO5QSjBp+
 RRmb8mBmmbLbNwj12C8Y2Q2KItz8PNmZjh9ZsqnxGn7tcYrUsDXstO2sOX6DdWA/U6LI
 bP5l44MLshlCgjPKNbd5L9UDzg3+gCcicEl7JjjLnWkIe5c/uAmPLFDAa5CCOLXAI1YD
 ghTk/NCHNWa299VM/NWoOg5Bq48fS/YXhaz4a6tvAFIpx13igWqSsnFSQRoxQvB6lCbF
 jaQz5Si5dgFLKswJfss2D1HGeBPhFZBu4W2TmID6F5SDIHI0p8nULxodq9iTEeY0p+G2
 qvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798278781; x=1798883581;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dbDXLMy8saiFVy0lJA1DNvCvRWFNGuhI4wJstZ8+iyE=;
 b=ZQPWil3WGcKd38ks9JPccACNMlVjchAXm1A4OBofi1TgcU1r7cyqusBN3yMeYHpy4P
 sCT69oX5GH2EZMB9TPtIlnAuZ4W1pzqMbiLao8zzl528QYSrmpLlAlugwUohxUXrnm38
 vh7q10IKYR5PW64v6tYnEWtNT+XbcZ0EeexwfaBPNOfS7/r7CN43YaTQTIHpK5Ca+SGv
 b0LHFPqgaNppVEYUnQHwmHPd6A34OuPhWtdgzkdlC5SeCJBOzswueTlIKmAE602xlfY8
 PB7f8L7b38Rx50xZssgp01B6s+oU/L6NE1vC2bRZjYrnTkQNOnJnK+1dFpoZHj3w6Z6S
 LrSw==
X-Forwarded-Encrypted: i=1;
 AL+hErFCxQOZxU8aIKbl6qkct4FPYzorUsP+9MHPPWy5v/rpeVt2YFl6yDHzs480c2L5x5oFHEDOCZI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEdg2RsW/2YXAlV3WZRSBcU4UrkF+2DUfXRhHNreLRNyq7lsj5D
 j+8+tqqlOsTy/Y/PbmN50GYjkzAUIk/7jazhEU7Q3BSWJoAKF2dzK75cVvHjmq4ZSw==
X-Gm-Gg: AZFdTZfM18+c9YQMjS/CdAELNB3oRIsLr1Z6K8AYGRPkxfT70r99eXsuOYZDFOZ/+yU
 Q5t34DbqNDM8/ffELYIAyB1rNaplo2LBBIuF8bTLG+OYAx1vrkbUPv/IFbTtkjnmSzE1v8QSs0g
 MEd5UYoQ1aQrMUywl03wltrjLzLpCdQtZkMFl/n/wpDxmPH2Zi4wiuCcSIpsr4/ucdP7yz4HBNe
 h+vS1L9HeQ7lQq5UlpQR6QG/mSiplbD/S2caCuValPZqEHKfXrMBOQN2yew6mr62ahELHJO93gL
 +oYs/+IeglYiYHokWQDUcEkDGtEIBVemOGfa496FusHlVkFSKMTeuJjTnx3emwGgG55Z9ai+Ae9
 QRAIK/Hd1XIp/HP4vlj8oG76vUujJ/LcbpIhCIeHy1QwR3w2h7yUUPyRlNLdPT7rMRyCqHkTFDA
 NfpYASWmttwtChwcCXPWWmKMCskauKqQ0/cdb0jP/+bDZ8Oo7OjdQQekUrglYhFT5rh6T/YPWz5
 fx0ukWJSVasW01HR1AujZp/IL5lyUc5rAFYKt/z9TP1d4Mht4xiEUv7VAkWQWueg3mGEqG55cZr
 ey8dEimVo+ZeUw3UaORmYQR51Uf7s5TLRAdI7jWeaO65aCaujSfi9Kz3iQdCYy7RgXV/7iJkCCB
 31oX7oo5rlXhz50VJ3YIQwbqVQ5sEUvZVITfi2w==
X-Received: by 2002:a17:903:3d10:b0:2e8:3d48:4d80 with SMTP id
 d9443c01a7336-2f7723a5118mr127514285ad.45.1798278781376; 
 Sat, 26 Dec 2026 01:53:01 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58d8ad16esm145823765ad.60.2026.12.26.01.52.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 01:53:01 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Bitao Dai <btdai@terasic.com.cn>, u-boot@lists.u-boot-project.org
Subject: [PATCH v2 1/2] configs: socfpga: Disable UHS in U-Boot proper on the
 DE25-Nano
Date: Sat, 26 Dec 2026 16:52:52 +0700
Message-ID: <20261226095253.3047698-2-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226095253.3047698-1-jjc@jclark.com>
References: <20261226095253.3047698-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DE25-Nano inherits UHS support from the Agilex 5 SoCDK. In U-Boot
proper, SDR104 tuning fails with "no tuning point found", so U-Boot
falls back to untuned SDR50 at 100 MHz. SD card reads then fail
intermittently with "fs_devread read error" and the board often does
not boot. The underlying cause of the SDR50 read failures is unknown.

Disable UHS in U-Boot proper, as Altera's configuration for this board
does.

Tested on a DE25-Nano with an MSSD0 SDHC card, alternating five boots
with UHS enabled and five with it disabled. At SDR50 (100 MHz), at
least one load of a 15 MB kernel image failed in each of the five boots,
and Linux started only twice. With UHS disabled (SD High Speed, 50 MHz),
all 50 loads had the right CRC32 and Linux started all five times.

Fixes: 25cc8807d93c ("arm: dts: socfpga: Add Terasic DE-25 Nano Board Support")
Signed-off-by: James Clark <jjc@jclark.com>
---
 configs/socfpga_agilex5_de25_nano_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/socfpga_agilex5_de25_nano_defconfig b/configs/socfpga_agilex5_de25_nano_defconfig
index a51b0aef909..24a1a234213 100644
--- a/configs/socfpga_agilex5_de25_nano_defconfig
+++ b/configs/socfpga_agilex5_de25_nano_defconfig
@@ -2,6 +2,7 @@
 
 CONFIG_DEFAULT_DEVICE_TREE="socfpga_agilex5_de25_nano"
 CONFIG_MMC_SPEED_MODE_SET=y
+# CONFIG_MMC_UHS_SUPPORT is not set
 # CONFIG_ISO_PARTITION is not set
 # CONFIG_EFI_PARTITION is not set
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x0a00000
-- 
2.56.1

