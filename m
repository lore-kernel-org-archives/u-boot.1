Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FEA606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jQfUUx9F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/5rVpJH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9159780BED;
	Tue, 22 Dec 2026 06:38:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2-eV7vCjOlza; Tue, 22 Dec 2026 06:38:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA16480A58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797921487;
	b=Ynic78R+ksSkCM04BS7nLokAqjRxR7SWNOsCHD2cV2rKiDbXwcwrniEi04tf5nGFAuw0
	 DSrDFRQ8AhnIeXvNKEifDDtTKEGLd0UEO8bJw9PJx6xtgfN8070y3u08eg74tMy6E+ewG
	 DcrajQ5sCf/KwRS2NGCfg1OgJEiiCdlWHCte3/6ZzEqBidZTFwt4Fs3FBDWtTPMaJcX3H
	 nHT66oxnAD8v5BDC2eSXuGuCriJAjUyAbkdNYXAETjxuyZezRDJ2NizGNqTznLSAvhm0I
	 2swCSH04RwYshaqS9par4YizpoEQzWwQlLfGmfjC4Li0ouiIoAbWarN8i4NKA2HJ+RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797921487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4Xz/LU1LEVebbVzn/8iSPKXC74wJTIL7XYOl1bZs5TY=;
	b=mxeLyaLl/SqqAsD/PA3+De6etp1Rjt6Z1knOum9cOXn7waJBTLqAwFjdm1pYrnxs3m7S
	 IK9R4eIXjYG0ohbUG4BlIssi74SqXshx54AK8XccxLAruvG4j6bGHLdJDygaj9bSGvIY7
	 /Dg1bl7sF+1Ljm6oDwW88jh4Mhq/k0yHUjUaO0uuKu0gEUp4FjSTkJ7xljNxa5tBG4jq4
	 pq9PcqpuRxRXFiKDhV3x7bR07QNh2S74cyx9u52pJMYwJD9UBWXkxvFU6ZYhByQmrA467
	 7VOm31k6uJvv7ymtsgUCoY56nIgxtCho55U64cN7zVbtb2AtJkiImsaw7VkfonLEWbQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/5rVpJH";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797921486;
	bh=4Xz/LU1LEVebbVzn/8iSPKXC74wJTIL7XYOl1bZs5TY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jQfUUx9FQ2lq5d3VwEJGlzmKPb/ctdUN5/lkrddfZBTUS/MjOgpyTCqlvzmJxRSCO
	 WyR2aO5vjIgdbv8GSslxnVP4oXA4ACg5e7XG+K8qjoACPiTFOK18LSLu/dy7W41gRq
	 4+py9gzX6AOaSyak5IAMO4QJESZDrxcX58aJQ837ZvFgrj16D7C3I1pWL+yRz2J/Zm
	 6KnLk3FoJuYivVe+ON2AhxWP043KI9++DHyzfJQp1kFQx7QVlmbnXjzxZoMIuY3ZP2
	 2IK+2oSyMiWCHzL3Qn8NUKZ9ePqcs41kbzXo3vjepAbkoZhWAEjD/jl/TRjtDzYIaN
	 UXnLxMD0tcd/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA16480A58;
	Tue, 22 Dec 2026 06:38:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E797CEC9
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D025F80A58
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GrleGlYE73Dd for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 06:38:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 407FD80A53
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1034"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1034; helo=mail-pj1-x1034.google.com;
 envelope-from=jim.t90615@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=u/5rVpJH
Received: from mail-pj1-x1034.google.com (mail-pj1-x1034.google.com
 [IPv6:2607:f8b0:4864:20::1034])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 407FD80A53
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 06:38:04 +0000 (UTC)
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b877050391so266714a91.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797921484; x=1798526284;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4Xz/LU1LEVebbVzn/8iSPKXC74wJTIL7XYOl1bZs5TY=;
 b=u/5rVpJHZS4jtwT9Cx0jboQCFf4yF0eVi024oaLRhY5pBnmxQX16OegQNjhQFeHShV
 kCdAdF8rSPObRolZWb1YS8vgOUCri9/Rhc1naerdlp7HfAlgUrvouzjk1PDc8eIRag9x
 2spHHAGZ+Gy0bZHbDEIqWpV9pTWkzAyiAPq/va3TH6oK7UW1SpJkGR6VwC8ECzYTzxZO
 b296LqnhKvKlVd3kOSZQgvHffo1WiNRfdmkasQOexnwirRtlr+iFV7JpLaJMemIUAEuO
 Ha702aSKQhYqCMAPjQDYO+7mZiHNILuqSKWgf3VW/A51H9Z/SCeFy5PZiO4ux4cE44uV
 FKaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797921484; x=1798526284;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Xz/LU1LEVebbVzn/8iSPKXC74wJTIL7XYOl1bZs5TY=;
 b=vPqd8hc+j8jS4Mz/V0YkRDVY09O5TIoqSm5+0rLBLcSeXmTmLa/+a4NoW/M+qZBGAV
 VsqZp4q8k/SPzE41vH+0LjBCGcH1ELDQ2J4kNEEaT1sfA+mDhUlKWCdaiwl07fGM+f/C
 K1PTf7bDdGFj0qODO/7uIkHyQBuoGsqywtoXCy9CyuKbODq1kFxBUpql08moxpFFbM1D
 vrGQe3lfM9Eb7nsKrWJLMwGYCMVtuJ+DymO0kQF0OM4qY0pMgDy0EDWlF7JN2IEqx69H
 v0/JiTpN/HpSRRfhdAXURIXB21ypd8jeTLtmr0TxM/iwlQDUfILFgp56FpeGJVlb3QSi
 DEWw==
X-Gm-Message-State: AB4q+uF0s/c7sxduzJwLEmeV6Sd1ftcc+wmExLOSJjGfXmlB5xI0hp7r
 y/DX6THwkhiWUZMs2Bkd7Xo63JkWByKANPeI4RuNHh4rXl1dOcvZMzZR
X-Gm-Gg: AZFdTZdbgnc/GR0CiIOULR/H7/hZAhG6urQYbnUyiLVHvxMiyOLsQk2AFEh0TBN3xdB
 qeLvP8eJFy++wxul6XK/wvP6QftaFzZ1YOoEA8lI+OfceIQ5b7dRACPVsH7fCzyxqzufyMTS8ux
 97mzQKIYzkHDQCPLXTn8kNSVuNkmayuRVlWi07uoDkFR8fVOISL0XuleR5626ZM2w/DlFUGUNz2
 4I2QJCHF95i0JauMa6baLiWatfxKsVtbpJEzQidNLjKJQvXADjCEKZt+GrixE14IsZPFyF6SpYB
 0Nis7KYu11uxtTVVZv/o/MBAsBZdSz/lKvCeztEoF+YP3F3skR/hEjGgDGwK79wPqC4N9Dc6+HD
 r8TtaIoi7jUkip31N3WO1wp6+NtkK2kYC5q+Jr/OhXKlK/ycOd/oSZJ4hIZjhaUF+F167dOTv/M
 9kSvv5FPMIrYlx3Y+TEfNJiRyinCMiZDl05Q57otYRyTUtYhgZ4cJgSnsMbAislrGLd+VyOpGHp
 LQ5rpV4TOgdQxkd268WZf/gHszDthE5NJpK7MH2u0EEVlNO3KlgbIlzp0tO3aM5khk/LOSPsett
 T8E+Okhcjmh3l2w013NiDtNjxFv9vuaSTKtKKXFODApNh5PdUZ1hzY4=
X-Received: by 2002:a17:90b:4b87:b0:3ac:9785:4c34 with SMTP id
 98e67ed59e1d1-3bbad9d335dmr1729332a91.4.1797921484221; 
 Mon, 21 Dec 2026 22:38:04 -0800 (PST)
Received: from cs20-buildserver.. ([49.216.254.11])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm16027996a91.3.2026.12.21.22.38.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:38:03 -0800 (PST)
From: Jim Liu <jim.t90615@gmail.com>
X-Google-Original-From: Jim Liu <JJLIU0@nuvoton.com>
To: jim.t90615@gmail.com, JJLIU0@nuvoton.com, trini@konsulko.com,
 jerome.forissier@arm.com
Cc: u-boot@lists.u-boot-project.org,
	u-boot@lists.denx.de
Subject: [PATCH v1 0/3] npcm8xx: Fix SGMII link issues and add A3 chip ID
Date: Tue, 22 Dec 2026 14:37:36 +0800
Message-Id: <20261222063739.2426436-1-JJLIU0@nuvoton.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two SGMII link problems on the NPCM845 (Arbel)
GMAC and adds support for the A3 silicon revision.

Patch 1 restores the soft reset of the SGMII PHY on NPCM845. Commit
bab54f5942c4 ("net: phy: Do not do CL22 phy reset before ethernet phy
driver probe") removed it from phy_connect_dev(). Without it, the
first ping after an AC power cycle fails on gmac0.

Patch 2 adds the A3 chip ID so that print_cpuinfo() reports the
revision. It also prints the raw ID value when the revision is
unknown.

Patch 3 asserts the GMAC reset before deasserting it on NPCM8XX. The
GMAC reset bits in IPSRST2 are cleared after a VSB power-on reset, so
deasserting alone does not reinitialize the MAC and the SGMII PCS/PHY,
and gmac0 sometimes fails to link.

Both designware changes are guarded by CONFIG_ARCH_NPCM8XX, so other
users of the driver are not affected.

Tested on NPCM845 EVB.

Stanley Chu (3):
  net: designware: Soft reset SGMII PHY on NPCM845
  arch: arm: npcm8xx: Add A3 chip ID
  net: designware: Assert GMAC reset on NPCM845

 arch/arm/include/asm/arch-npcm8xx/gcr.h |  1 +
 arch/arm/mach-npcm/npcm8xx/cpu.c        |  5 ++++-
 drivers/net/designware.c                | 11 +++++++++--
 3 files changed, 14 insertions(+), 3 deletions(-)

-- 
2.34.1

