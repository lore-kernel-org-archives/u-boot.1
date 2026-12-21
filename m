Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63513606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 08:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gv54l6WZ;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CQ5vpy/u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D51E80CFA;
	Mon, 21 Dec 2026 08:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pyVtCiCQ8OEK; Mon, 21 Dec 2026 08:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6AD5580D21
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797840045;
	b=MOFsxzhm0xmF2QJi9Aj4qAAlVdIWwp53uLOWt0tK+cHPzMmzvFmvbO1O1v9P/vsSVG7g
	 OI55mGAGQmZ/J4xPaI7ZG1aLPBUsU2m8dNbxioLnZ9PGd/6H6cI0ULMvbQA7+3uIGwxzS
	 ptaK0dtCxcF/d4mjpKJzjJvWMCw/896A0NrlXy5Ocm2ffVfVnAsj3/G+ko1OfnD4B6OUA
	 wQlv49NHiBt5yju6kutTSziJnhvmxWEtc3zRXZt6Y0RuM8RXEtp86TIDtIBUrhKi8FPMl
	 Rs9vs3OtpVeG8v41kPErW+EpUeBCpCMl6yWiaadjyc2CGYvwyXhMwBZ1Rf3ZVJOiFLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=szqypDKzURMxQQKxa83aPz17CMDXda7RT1Yq3+iT1V8=;
	b=VhF5kNLBDWfHqSKbdune9hNYzoaUbUFrW7yOpc7PylPiDXMck9n7KfDMGeKxd5l/Hff1
	 X1HdRPSD4ZhKQaAiNF1dovjeAp1H23XlCAfoqMh04DGaV3t24+U/yzpwaPQYM2Uw7inAk
	 w6QoO0fyA7YOrmUY0byCrrWq1yIZg6DBQMs99ZRAuWZ6OS+6QYW9vvwYc3xrM/eoG8h0r
	 NnmBakIw5+JbjSrspZDRUdIFRmjU+92AFjoT9GUEI52q6qvCDXJiQC007iAhwcauDtEsA
	 PljZf0J4uhVLSXD8xl4Xb4083s0H8mYsEjgf2ah8n34dnMBjKQAAaazGWoDJ81yAtJw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797840045;
	bh=szqypDKzURMxQQKxa83aPz17CMDXda7RT1Yq3+iT1V8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gv54l6WZIWLuWuHRwHm1dMIQN7hhZaPJKNahcZ68lCAs+TfULoxGhRsvqheM5D4E6
	 D08OAbuoyil0OTToyIN0Hd3WwZJOnBTQU0bI2OnIFOm9UebCrCUgLsKnyb39QbfKwv
	 7w55+xtfX6RRn479tERKi2dRH5Zs5yzDxGApGNISI6Z/S0v4D/rD0ZAWBJzqUIh3jV
	 FJMF9eiDy/ileQcBy8vOq9JvqIEYiAAMjb8UcR4UbdHMmxhQ7QKG71tO2apKOIHzm6
	 ss9cb3CcBFxppIrf6MAAsX2C5dys3atLNp2jKDWbDJt87rPrCKzBnr86cDKw3PVys9
	 nNmjucRsOATeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6AD5580D21;
	Mon, 21 Dec 2026 08:00:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B16E105
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:00:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7E43F400CD
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:00:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zy4jFlBUw0KG for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:00:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 50A5040071
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp2.osuosl.org;
 spf=fail smtp.mailfrom=wkennington.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=CQ5vpy/u
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 50A5040071
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:00:24 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 22C5481D6A; Mon, 21 Dec 2026 09:00:22 +0100 (CET)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id DACEA8056B
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 09:00:14 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=william@wkennington.com
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3bb719a2acdso602845a91.1
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 00:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797840013; x=1798444813; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=szqypDKzURMxQQKxa83aPz17CMDXda7RT1Yq3+iT1V8=;
 b=CQ5vpy/uvEieelbzpl/BlRBJ0Jk63LbZR2J2ucLxQtLv8l3yUbaXSzUqzCtmww1SXR
 2Ix1NGSPX0rklusrVHzuVVaCQUy8rFboEv2YkEZqe7VkEpuwtQ0c658eH+D7DT57z/iG
 hPEiVdzgIwFhxW0ZsPX3RDeNojILz6Q1GtNB/fpcNGTwY+wCDxQaU/8XVjX725tdt413
 y7kd1ZCv6ouIsMdPIPkKGIU4mQjJgxIF/cXWfLj8s2ugstDtXrb3g00RLNzSBZq5Poi1
 XXJaqGAAOLwzFCutMn7B0IM809eLhd7rPgApr5s9d7EE4PGKhlqoEy9DfBz4RQxvLAQe
 Eqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840013; x=1798444813;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=szqypDKzURMxQQKxa83aPz17CMDXda7RT1Yq3+iT1V8=;
 b=Spff5wmX/F1vsWYNJn21vVMlM4wVgZjsXXfafTAQcI2Xii86hsO4/nPyseV8ijZG1V
 dIxuIZPkHvdxJKmlNTFiV1Di2GHgPPUtMCaEAz/tq5sqiJRQqg5rZ1xEAEmcWhy3/QyQ
 hdPVdqcb76ULM0BvDiCzj1a9tzpXTzB8z0ysW7OhZ6OMgwHdRAPlDWKr+KXRxzpTBgx3
 urGl8YWC2JSXUDEgY7ULvsaU5jZb84Z0ima2zTIs+mGjW0LnswJ9tjl1kiqmPPVq40bi
 bHOzjWzi7HWFMSTzHhhK0G2vvMdKs54w82OgJjRv5L6Heln61FJVKuLwaeWt0mJsHbW0
 9RAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF6Ip1Ta5Cr9E/7ryn+4J8S3R4kk5t2jpY8CjpesThaOEnuSr7idwciFPoemWGYASkfLG4IbZ4=@lists.denx.de
X-Gm-Message-State: AB4q+uGeHCWknWmDFw7TuSpItAJIhULGGGlff2JC5fMf5nTmMH6ePJIs
 qL6riuNO29UwiiLeofv+kK83526EPfKUFTPdFyI5aWnlWQ0BTg4HFLm4eC1juLmFoiM=
X-Gm-Gg: AZFdTZcLX1N+tvgT4hXK+6dmPWdVLGu31QkA089uliXIOgQGHUgr7yHkM/OxQRSTRHc
 zoHOxGq6RH/LNUZvzUYHaazkuMThowZhWxbr/3sJXVX0vVzoVN1Vr8Jxcdonuwhj/M7U0gJb9/J
 9FCobNms6lG7arXoiQmjKxZ+nbpU+IQ2FmfkPwwEEdzk/izWsod3kraPenOdWdZn+UwILhJ0gHD
 v+q/kvoMkCLZua5nqAUMdzG0SkUKsPj65eDOpMPLi30P/clpKXR+Fip0YE1stIHHEFNlw6cgm2X
 FURTkGMlczn4dabZGP6IGTbwnF9tDxMIlirwyXYK+tq7wxPcszLLgYmAFEwdwc0MMGNOMp7KBZk
 y0Q9V4MkgDeHslWY7pj4Ws9pDKbTd6cgRTm7JlqFWPgpgjPLso7yl9gAV0knGP+ERr2P/kiCDja
 06pPng9cC2aPn5/gKmZN7pb1Qnn+mGfWn4zfUzgTcKTBZ8yWc+ev6ershYtQVkhNuWWbjqispeg
 xP8hticbYd0kWvq8irocxb768l0iCsuEyX6U5zAznxk3Di4TrJkonLLCSwwkX9P6RGw5tzZ+JEV
 u38TCvxiMpUfOAUpV6iRC8ivdIhHvcNG4dm2pkppV31cqRqE4UgtkagwVIS7/6HYa+mzJC20fBK
 YFGgtSISqSfT3dFYMEYNy0c2TyuFEVFXkmPM=
X-Received: by 2002:a17:90b:388c:b0:3b9:c589:ff22 with SMTP id
 98e67ed59e1d1-3b9c58a1279mr4211924a91.31.1797840011754; 
 Mon, 21 Dec 2026 00:00:11 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com.
 [34.82.163.115]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462529c6sm4802088b3a.24.2026.12.21.00.00.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:00:11 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stanley Chu <yschu@nuvoton.com>,
	Jim Liu <JJLIU0@nuvoton.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
 Tomer Maimon <tmaimon77@gmail.com>, u-boot@lists.denx.de,
 openbmc@lists.ozlabs.org
Subject: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?
Date: Mon, 21 Dec 2026 08:00:09 +0000
Message-ID: <20261221080009.3505412-1-william@wkennington.com>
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

Hi Stanley, Jim, and Tomer,

We are moving our NPCM7xx and NPCM8xx platforms to upstream U-Boot main
and trying to keep our downstream patch set as small as possible.

Do you have plans to upstream these three commits from
Nuvoton-Israel/u-boot (npcm-v2026.07), or would you like help sending
them upstream with your original authorship and Signed-off-by preserved?

- c2a1af8d9adf ("arch: arm: npcm8xx: Add A3 chip ID")
- 3e3eed89232d ("net: designware: Soft reset SGMII PHY on NPCM845")
- c22d01568b0b ("net: designware: Assert GMAC reset on NPCM845")

Separately, we carry a small NPCM8xx board_init() workaround downstream
to disable the GFX module (setting MDLR bit 3 and skipping PIXCKSEL_GFX
setup in arbel_evb.c) on systems that do not use BMC graphics. We would
prefer configuring this via DT so a single U-Boot build works across
boards without rebuilding, though a Kconfig option would also work if
you prefer that (or is there another mechanism you already have in
mind)?

Thanks,
William
