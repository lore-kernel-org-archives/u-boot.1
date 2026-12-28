Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B29606A692
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 11:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jVdGgVAl;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c8PElPYM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE5FA80BB5;
	Mon, 28 Dec 2026 11:28:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e1B80bYkuASM; Mon, 28 Dec 2026 11:28:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2C7B380BE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798457322;
	b=DNEqLFvPRHG+y7oN+q4hc1cFAx9UMd4NHuna91m2Ov8eqfrpfYHL76QZ6HFsF5QleEPH
	 jhBEvXmK8/3Hezo5HpR1a246XHtWujuRAe+ZN7fUvK9baNCkNb26/v2UeF2rrICqAAOb3
	 SRESm4TF5XLTSDDEHoqaOPkgzmKvuoJGRZ8xUP4waAQzKbiDlmm6NdUTPCYEHGigiVhUK
	 5U0eIHGERlEnhXC7lba2nNLcErzVMIDgE7J5SdU2u/MdlEH88YCJLdG5alWw/yxK6SiSJ
	 6kF/G3Sz5RLW8tiOV3yP9h9B6JEQLfnf39WAgTMeFN3JFYZDk5nGjP/SM+hZADQJ8TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Tad09jVFen+RmsweWrICC97tONf/8W+q1ofDqx88qb4=;
	b=hwDLmCLJYskPEw/GZ5O5ShSGFnadeRAqEV6z7GEYOo/GvVZ5HPRw5aTB8PqMktJ0TUGP
	 XETwQRBzpwMFOAKKEzvkZAQsiVtRhy9OQhh/XR4oD11UNW5FXI2RQP2ln/Vwmh4vMQxfI
	 IALLbG+5BQEAEcxaw0/Z7ouEekIEms0yW8yZgavCtX8qvjW4FrBooI8FiTRUvp45u//5F
	 vCznvNzQpmtN7UACJRBg9TE3KbcGs8aG2MVfgwddLa8i5G3aQj0JVi9aQHpRfBQ2+enH/
	 yAUxpPslPPYnHd2cciVTxCubjYz7FGyOnEjs2hvjIjFXn7ua4J63igM6WW/ChfgvqhA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c8PElPYM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798457322;
	bh=Tad09jVFen+RmsweWrICC97tONf/8W+q1ofDqx88qb4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jVdGgVAlbBJGK/71uyTcn/0Z5D4c+IRqb0zzJBtKau0B+JSDICaK2hCevPNdsCrls
	 VtVum40hZZPLVex8sMq5REQ0/Mc1FrugZMwBT9yu0mcDZb8fxBQBUYLHbqnOF2sozb
	 M04EPW2GZoxw7xil4Tl2Npn1XmwXFJtascC+fKEsbuKcfffeFr7I1A7YQOG7n/+x4S
	 DxI6lDfqwMYpPvdTnJPTjBrWK0yPxIgIuMslvH6FoToxv22zfCcE6KJ+p53YyZdSHG
	 a7XY/sumIUNnb/pJvaoyFUINdGcaoRKLSR9QaQ7RDzrm+xxHQQTaclPXiufUl55ytU
	 yhIIfMH+66nDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C7B380BE8;
	Mon, 28 Dec 2026 11:28:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 451C11A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0A3B380AD6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a7MHrjHvNanT for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 11:28:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 64A9980BB0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::429; helo=mail-pf1-x429.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=c8PElPYM
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 64A9980BB0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:37 +0000 (UTC)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f22cb83019so2449474b3a.0
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 03:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798457317; x=1799062117;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Tad09jVFen+RmsweWrICC97tONf/8W+q1ofDqx88qb4=;
 b=c8PElPYME4osB03l2Hn1tnbmH9xect7afEmSlUw6cDD4WlBwEY+sb2dh8qBGIZjNOa
 qnQY7MtsUGu+sGMSj80jooqEcxKR/9K5TEbc7vG0Xngd3IFTbXnnNHWODUCx3sEh54S2
 8EXOiPUMXKVyp05HxOqXIQQ1le4CqBulXuzFn+1KMDhIbjFXdCDksZ1X/1Ramd2LV8OI
 o/lqmUOyucTo+0GXhXCXPGO62wF6IByzuAXI6mBg09qU4e0YBV2BF8m9BrmjQ2H8qujH
 EIHAfNkdt9A+uKnCRNDS7pCJku+l2XDROM+QZnSu9HTefBH9vRt8Kdqeza0U9YsnHWOS
 gz1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798457317; x=1799062117;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tad09jVFen+RmsweWrICC97tONf/8W+q1ofDqx88qb4=;
 b=JB/+8BiqUQHkrTTjTIdzDJ4q/fEY6EhEqyg9eplP1HGorwPJKqbCqIm3tyBwFbRqps
 nyO7jA1SXOCs8Fr7Olaxx1374cB2Y9/1CQtLzQlFCEW29VDAE4hZG/YS7oHLcf+TY2Pq
 gsToP+CgFYCfW/2+Q0DY+3on62UcPiOxDUHNkEJOwo63O/SODiEaJ5jrsJ549lCjpcTd
 94XYPL7HKEeTxQ5s2AfrDiQgl99+LCx/+YsYrpfhS/1s50a6aJbqAHZEMVs0NQNTxaq2
 U2XzhUklXG/3FONFAaqUyH++dwB+9QT2cKwoTUZ3kE/bLRCkFNLF4u2skHrBLjjBNGzK
 Zy/A==
X-Forwarded-Encrypted: i=1;
 AL+hErFSEjLp77k43rYJ9MNX0cdH98PSFhRntrSahV3iUJXXzaewVgLlxyPGR2/Ixk/mjIHqMNhLYe8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFGkNFoNuzLq0ECj05ukaLhOUsSm0rPXkoDUktsUuBU3fxhV01B
 NzOX4QN99HLFKnA521TL0KT0Njq19Tq9/9MEMrM8QOcKOrGBTcyq/WR+hXc8kmON3A==
X-Gm-Gg: AZFdTZfNULy9phOXAAVJTOshU5QX4MJHqsqy9PfvqluUmgcr0Lc2K5+BCCKsYAtS6c3
 eWSoGw5dN+rXTlvUBUkVCmLNBG8QrMYJFt7ukcpRUKHcPDO6KUkspwIDeH6xiG2Cbs1hGihrf78
 H8MCHTPsBnxaKtlIMcUeNUNF+MWUodZpOQXkO1lNVK4RhzCfBJdSKNNzXS/W/Np7dMe5WKIYUuN
 Y9G4wkrQpyHZf2thuIl3SqulWA3+eNf09n0DfV28OCK/J8ylylY9dRztMhXKPVBglFzUoqcVmph
 lfpl4MhP433qpXMijnjlxslEFMjiMMgSYUhMTBu9WJcvcfy8ni3xlvRni+R8aSjFtJJkV/SWumm
 fOfMt4KHlQdExzm8r1cfwnRsHVSYZiKi0Ly5o2ISNX3MXdmOfqI4OBZ7OhkFFxyBN5hoOXjfx3G
 lOEs/bdepSg2OAg7IFpONU10P3/m6laKaHSondsplPniB6j4nzBKShBwkBMKsfGItyRpBUhsUNL
 AWe5Ao4c8HDuogjV7JHFG/2djmoS4d7kdgN3DgFcEZfjRkyPPrHINHAlW4c7YBPuf68kxfLFF57
 4jm3jVoVP6NQYszevrt3+POI1B3HpJQ8C7j7kabUsbhSOg2BGF58rDQ68+K1GVT95ej6KLTYhCM
 xTs7MWBLQYXwcTnMf6hzA0M0fxcX87Yy4Ttrr37o=
X-Received: by 2002:a05:6a00:301c:b0:8e3:fef9:e18d with SMTP id
 d2e1a72fcca58-8f274d8a189mr14751143b3a.39.1798457317311; 
 Mon, 28 Dec 2026 03:28:37 -0800 (PST)
Received: from cantal.lan ([58.136.73.247]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623a8b5sm20171327b3a.9.2026.12.28.03.28.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 03:28:36 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Bitao Dai <btdai@terasic.com.cn>, Shi Lin Teoh <shi.lin.teoh@altera.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] configs: socfpga: Match the Terasic DE25-Nano SPL handoff
Date: Mon, 28 Dec 2026 18:28:33 +0700
Message-ID: <20261228112833.863272-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the DE25-Nano, the SPL in flash loads U-Boot proper from the SD
card. Terasic's shipped SPL records the DRAM banks in a bloblist at
0x72000 in on-chip RAM, as does Altera's U-Boot for this board. The
DE25-Nano defconfig inherits 0x7e000 from the Agilex 5 SoCDK, so U-Boot
proper cannot find the handoff when paired with the shipped SPL.

Set CONFIG_BLOBLIST_ADDR to 0x72000 and CONFIG_SPL_STACK to 0x71000 so
a newly built SPL keeps its downward-growing stack below the bloblist,
matching Terasic's layout. Moving the bloblist out of 0x7e000 also
avoids TF-A's secondary CPU entry page, which Altera's TF-A
socfpga_v2.15.1 marks secure-only.

An SPL built from the prior defconfig must be updated together with
U-Boot proper. That defconfig has not been in a release.

On a DE25-Nano with Terasic's factory SPL in flash, U-Boot proper
loaded from the SD card reported 1 GiB of DRAM.

Fixes: 25cc8807d93c ("arm: dts: socfpga: Add Terasic DE-25 Nano Board Support")
Signed-off-by: James Clark <jjc@jclark.com>
---
 configs/socfpga_agilex5_de25_nano_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/socfpga_agilex5_de25_nano_defconfig b/configs/socfpga_agilex5_de25_nano_defconfig
index a51b0aef909..e2b7211daf9 100644
--- a/configs/socfpga_agilex5_de25_nano_defconfig
+++ b/configs/socfpga_agilex5_de25_nano_defconfig
@@ -1,6 +1,8 @@
 #include <configs/socfpga_agilex5_defconfig>
 
 CONFIG_DEFAULT_DEVICE_TREE="socfpga_agilex5_de25_nano"
+CONFIG_SPL_STACK=0x71000
+CONFIG_BLOBLIST_ADDR=0x72000
 CONFIG_MMC_SPEED_MODE_SET=y
 # CONFIG_ISO_PARTITION is not set
 # CONFIG_EFI_PARTITION is not set

base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
-- 
2.56.1

