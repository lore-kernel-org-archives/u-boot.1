Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CA3606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 08:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ASsBBKUg;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=MC+a7X3h
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05EAE80D66;
	Mon, 21 Dec 2026 08:00:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nvLvefnPMTfd; Mon, 21 Dec 2026 08:00:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3418980D5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797840047;
	b=UsKBX489nJkE3fcBSSU+kRtyZi+2n9hb/kht0y83NUJ673FjyBowniXVobNnJmZ28kcB
	 TrgY/pji4k7VEISDrAItNA8YtmVs6dKaKSKt5ukZuoeArfb2xQOW9UPDnl1EVK1jR4yIL
	 VBeDD432Yw5jED26cqVxziZA/itFA139l5/Q/FJA7eqgHV247j+5eRdxts8rNIczFmCgR
	 dHopN2NxSNtsJ6SUh3akvOgNxRT8xvv7D+Dk8O9yCZNbdTBG6fV3SpXHJJ8PtuOnwcIt/
	 q5x1Fq42kHFZMMRAwOa+WjSk4GVLPGHFgc+ayGu3WQ7SSJyMq08KRRRrecL97fI3Cng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QmL/YDIizoLnxlcwVCZ+T5Bdrw7Itg7OzEQYWgaioX4=;
	b=nCuxRnOYBipEY5YnC+0GdS3FC2KvClW6Cn38YzVmnPNTWXjfRDHMudQrrcbpmQ5ovay2
	 dFCD3x8CC/tRyLVPe7Dy7ri1cf4jHjiVlzkhne3is7J34fQwD6eV7xCfmQyyGdcesvri6
	 i9zS9YvNe40fPZBGEncxXhGF44mdDKmAKv9SsrBCRU9NYFDLT3BpxX7FxfH9SQCebkqbV
	 iV2FuTz0r+0buWPvLPA8QeRLZ2ii4yspOwC5kjwOffSZ+QMAwg/kGIyshe72fGITl3iZ2
	 +jNw+hFA5aJ6jZVla6yA0K5RN/voyTwEWypxriFwT9+Ice6QoMsu9ubwTlzL/0mUPww==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797840047;
	bh=QmL/YDIizoLnxlcwVCZ+T5Bdrw7Itg7OzEQYWgaioX4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ASsBBKUgJHCZ1uNqlb/13HMlFvGwul7BGarVLTqXvP+DhNGjL2sxuj3Iq9652bYqg
	 0rO2aIea4+G0N3MhLf24c2M+gZ5Mu4Qm+3TkCZHPNlZvH1SQ//M3N/aaQ1mZhg1TjX
	 +twOxkuPHGRl2nZNuRDkWJDH7ACPEp+OJrDnTax5LiaAqZOiSfgIbUnh7JGTvg8gll
	 f+pn3zgOdByMeKFiQoClNA+0oNz8PTfuvIUO/ua6fNdyLjaRXWc58u9qWTvfRSFXHz
	 ko46KvLnZWTqBV7hEw+mlADV3N3zinpgCTN60eQ2AM1I5FJYCCt5AQa3cSFgvz+Tfk
	 cA4p39fHjuUVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3418980D5C;
	Mon, 21 Dec 2026 08:00:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B0555EC9
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:00:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 95901405C2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:00:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 07IisMyVyhzM for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:00:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0023C405B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=william@wkennington.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org;
 spf=fail smtp.mailfrom=wkennington.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=MC+a7X3h
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0023C405B8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:00:24 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 0A00A847DF; Mon, 21 Dec 2026 09:00:22 +0100 (CET)
Received: from mail-pf1-x42b.google.com (mail-pf1-x42b.google.com
 [IPv6:2607:f8b0:4864:20::42b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id DBBD381D6A
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 09:00:14 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=william@wkennington.com
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso1511699b3a.1
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 00:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797840013; x=1798444813; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QmL/YDIizoLnxlcwVCZ+T5Bdrw7Itg7OzEQYWgaioX4=;
 b=MC+a7X3hm0N+qt/Y6xaiSBtib8Iobbtfy92VYF4+vqROzJ6N1AG5mEVth+7vVGjZlh
 rtN/QF8Sb1g5nmNr5IDiQnOA1OA+Bc9AcOlXNsvztKOChwpEf2FeptWC5eO5+kunasgG
 Uxyoy6Zi26TH1xu2DJsXJowjiuGZFZXg4Y0TDqmdSnSr8es1X9VVa1NjzG/iFFFQxHE7
 VMBfJKayQxSEdoauwb+YmEdkrQEvoG0fsWouOGF/R7qOcScaLejYRL7tD7k9crlebTNQ
 rDSyu40hH1I3tK/LjXhEwGEr0U/pPSzB6fDgiJxnBjZxPzkTvfqiBu//7FOwoeO0cSyY
 t0QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840013; x=1798444813;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QmL/YDIizoLnxlcwVCZ+T5Bdrw7Itg7OzEQYWgaioX4=;
 b=inoa1WET1Ry5+uU4Er6oWvo6KPegYVz1GRpyrV13wJXdS9TG8Q7sJ3PLo009g8MpgB
 wgGt61VnWLp3/rgkZwv9oSMp7c8hm/Z+yZHR3vXV9UXytAwgCzkIlFC3oX9C+uRfdec1
 KJkaDBjvpGl93hpq70DF9Sk7D3vA2WzfmRinaY9KGJXZOlFxAXM6L/+IWxzG40AzejHP
 PzA6c4EAq2uXZsCCbtLcvg6//SOAmK7/s5FqRIh9YSDKtOc/HO5b1/T3rCOVkERQlEiT
 CU/2HQusD2Z/8xp0bhpIttxNlvozPwsIrmT82rss8i+f4b80vhVufonUEUHYgNPgLiNy
 WjsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEMQTClfgDkTjKO86yBi1lNZMRaxlyaT0ltvS6m3AcBifysSpBEdgNsVr3bpTrGO9dv7TMmkw0=@lists.denx.de
X-Gm-Message-State: AB4q+uEIL9XHDHffPyPk961QDiSa1GuNQCD4meiMtL9IEb72pmle60uy
 QGxp2rnCCuOBYpxZYLdlQ5EgEDb+NfNPFaiqJpxro0WTaZN+01ZXvPNJcB6IUViwfFk=
X-Gm-Gg: AZFdTZd6ObZrAFj97wFAlzpGqwFvY+j+03at6jm8ptzZKF14w+DVdU26Y8T7e8fvCrR
 romTRC2CWw/3jS7yyKX/X/UxmutHKxApOc4m0bQJeCDJTcm/1iXvkiG+L2G9pOo5R1OT2MhRR4m
 zFoD1q2/FI3BcYNs8urEawHfgoZiEIlDg/9rnKVhOcneaRg0WLX4GMrqi4RLH25lGvv4+TPh4Fs
 oDQYB9+nqspfMGlnRcILFytsNV35Vh98/6oZirfHiwEJR/DvYGDyBQKAcjtmHL77zsQ6SViv3/u
 DY2VG4FGKN2ODbbIFeBXbHThjKXaZL9q6l1Oonj5iow/TwPVo6e/wkWyo07ro3su8vlmn8aEn3V
 sn63u8uZm1jsTTRFz6XRRDaTkcQ0rfTWbBD9IA5renvLKFMyF9nOhapQBrUBTpbbiszNVL5JUs7
 3+xmH+qoZllhi+FRad3Z6kf15xtNMepCtsGNxAFUNtPUT3ngh5Pi7fE+CjoMhmNjG3On/GlzdMk
 VHWo2mauJ8WvSjJag4QCcEt0OOHj2ifFX8ejK09H9YH0SI7Yflfzz36BuDPaiQHBsLYwglJYWJ3
 wGKV67+JiIMWqPwzSCLwAfxiAVX0Re4L4Xlq17SqVohrx0T/V3vAk/GejXIZrSVvZ1fqwk9OcI/
 CRnG4YuAgC9m9LNQh27QcUVvB+m69R8TESKo=
X-Received: by 2002:a05:6a00:190f:b0:8f2:3760:675d with SMTP id
 d2e1a72fcca58-8f240b7f399mr4312278b3a.19.1797840012603; 
 Mon, 21 Dec 2026 00:00:12 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com.
 [34.82.163.115]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246287a43sm4824275b3a.43.2026.12.21.00.00.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:00:12 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Chia-Wei Wang <chiawei_wang@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
 Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>, u-boot@lists.denx.de,
 openbmc@lists.ozlabs.org
Subject: Plans to upstream remaining AST2600 fixes from AspeedTech-BMC/u-boot?
Date: Mon, 21 Dec 2026 08:00:11 +0000
Message-ID: <20261221080011.3505787-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chia-Wei, Ryan, Joel, and Andrew,

We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
drivers are already upstream, but a few early init and SDRAM deltas are
still only in the SDK tree:

1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
   - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
     HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
     eMMC check before FMC50[1]).
   - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
     9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M reset
     on AC power-on, A3 UART1 routing, debug path disable, vault key
     write protection, and USB port B device mode/PHY clock).

2. drivers/ram/aspeed/sdram_ast2600.c:
   - DDR4 arbitration/grant/priority register updates in ffdd5528a0
     (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
     req_high_pri_ctrl, and regs->config).
   - DT-based ECC configuration from e971d16ae7 and fc48a99735.

Are there plans to upstream any of these to mainline U-Boot? If not,
would you be open to us helping upstream the fixes (either new patches
for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
original authorship and Signed-off-by preserved)?

Thanks,
William
