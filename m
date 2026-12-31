Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AF9606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 11:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rjVSfkWj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAzweMwM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0795760720;
	Thu, 31 Dec 2026 11:05:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ep2EMG1FfYKa; Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 22EAA606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715112;
	b=IicU/jp3ihcYazfphjAYVeIND7YiOaBlIUvtsgzzpgAyBRHFb+o9eDJHOgJZc/Z9gjWo
	 7cHXUk7HvHHNdACugfCiGtDUsBtPoV8H1OS205p7zUE3+wgAkRNgexj/r/Z1fJaXU4bHX
	 zAYbnlbiQruK48ZlCBzqn0IXn4AHPiiGftpodL/VmF4DsZ2e17F31Mf1nhMHapoJJrAyI
	 2cuDEDpHlgvz15b9ULxRBJ4G7HnMVoK2ga2MoaomvBUF7L9caHvk41VXVNZStZolIIHPB
	 wd2pXhmUFlunKMaGZ94cq5w/pYRH8BO4jdZOGO7fZvv4MJHo4mhLq1W/bgkpDElgjKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715112;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rOdpncGA5aB/8k3c+6g/8xh1TAGR3CZzyVJA/s9CoNQ=;
	b=JVFxNSJe6FaM/vPpiUEqRpFU0ms1x+Ef7I0XNwlINYly3rtCwN2ZzTeaQKTaRM51jbat
	 +M1CfJu02rR+stCrqzuZbW4jOOZYxmm5MYiG/eHGnAUGK8u0eFUteHjkl/BlcW2tCgujC
	 sp0YasDxL5x5iXiNBarU8vL5Ze+3X3zpR/vt0qMZyz2fI//ogDEQxMiRg/gIPe94LsyVO
	 Jq8MPg16zrBi6evTT8CQ0rGFBY35JR+Qvr2fHWfSbL4avMECpipuqGsTWK8x3kh97lEr9
	 OoIbyMoqqIjO12I4bY1wZ6G8Tc/OsRVj/9QTeJIXl74rBgNnztinxuzXiettWadcUSg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798715112;
	bh=rOdpncGA5aB/8k3c+6g/8xh1TAGR3CZzyVJA/s9CoNQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rjVSfkWjBiw7wzZRGaWQHxY9yU0WTRbfMhtG1NUT4qhCWZEj+WojJxpQNoaq9wDr0
	 HdNMu6FHOs0CyR5T92Tm6ebPqx7PAacVo3gSpJ08bD/zWcNj7cas/htN/XH1rh0nnX
	 n9bShzlfqOiw9QX+sxClyE2FaUz5DrqX3jGoFhSvyIkPJ5vG414q4qh9Ef0EgQU96P
	 zgyGfcNxQO/z9SVTseW3d2f6UhrcJgo4mPIzBD+bwjnZrygcEniZGUfkICcy2m9KX6
	 wjfyFzAUltFqty1J7VnqJsf8jc3lt2HoOW1iEFeag0Q13sJOWnCA1u5jhWQAj0WxJL
	 y8ErlO4iHHBYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 22EAA606EC;
	Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F1283F3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 351A980B91
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pQeT0N0vpKxm for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 11:05:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2DF1480A78
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fAzweMwM
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2DF1480A78
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:09 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so51985345e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798715108; x=1799319908;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rOdpncGA5aB/8k3c+6g/8xh1TAGR3CZzyVJA/s9CoNQ=;
 b=fAzweMwM4H+dpGBQGXqQiVp8M6BpLN1wbjjJP799Vb+dX3ra3reVaULAZNieTWqlyv
 LS3pnAhH/ZTqe8R18T1yqclAv28xit+eOGMwZcgyDJq4B/YHqwen+8RUZRTKcA+BceCv
 /cm9IB4YX7kBj/hMd/dH3Qq1myTgr41s26mjPQE2WoguG4QdMk/BYz3JISsiLHvmQ/Jo
 qSOfQN8Ghf8eckv6j2EcKCpinrYfLO51CYLaEGWEt5Ubbj/UloRqd51Q5ouOQFNfABG2
 Y3YB7iZA2vTYdEhVoetzcNwmv65bP0HIBhYjeAQoBHeg6z/sfscrGCv0IAxxuq+P7wwO
 OrJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798715108; x=1799319908;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rOdpncGA5aB/8k3c+6g/8xh1TAGR3CZzyVJA/s9CoNQ=;
 b=VhC7fg8B7wgzwhV2PaPa6LKgGB50951zqRs6qNEx35jDWXPWJiN29+rH2jRQA8eRAu
 LPozdV3xtq2Lifsj6ElX3ew/oSfGMbC0HR2/Tium3IFlanOXq87fy1B5I0I2Tc4DDIlv
 J8frB1icIKBKGMKwz2z2fdiyZ4idu6hxBqOXZV+psKjSD7fNSFMKGoKuVez6lXNOJ7Vl
 5lCcM+53eikQQnQoXs2MXcjriksqM+szssvxctL2ehAedzaka+eaKVh1jiskQO94+FaG
 38EHISTdq3nL8FVT7Yi6pvrYbl6G9ym2b9x6mZJDELUX6OoLSYIdk1Rvt10qca+wUL0X
 KTtQ==
X-Gm-Message-State: AB4q+uHDnDh3pLOxaw0NoYiKiiFF9hjwga2Zgr2M2Dr0T/A14SrUyG5T
 YzQB4YFf+USkc/ztPJPbLGJWR2cj3ejkqdPIZWxQmgT3SucW5ysgfYG30atLnTpj
X-Gm-Gg: AZFdTZciU/w0XS9S+cXcSEFGFUlS4OqeENt1mQIJoeSabDnUHLXSvqiUt9A3HhZnkeX
 xxIV1wT/gBELti7pL2S10G+940NsF3jIOl3O/a8Hx0Ftt29gjAMC17U1F5dZxcdbr9RvL+WrUBv
 DEC3WFrxjSjTWAYJzzeJU5anodO1eFvQaq4/EO6V2SPqcli8bnR9uOsI57VJgQplh3cQ7R7y41F
 H46CLCASMQgnevrQNyxdUM0Wl06GETsjhXp4H4mHfXfZ+qkLWS0TNvXqF/0rZWyb2x2k+vj6zIR
 h8cMJDR+pJIBQsP5n6mczAxXbpi9pJiZv/6yKTV5Y42/sYaEWnsYRFqxhG2IOkC+02qDt1CPbJ6
 jtBdz5LIWfQmF++5NTTPoBfzhfbE4ZaMhrRs8AdF4XM+5MFil/dyEftRBgI9KcjGwUBIuECCFjP
 dN7I44KlRcMbbe0HKT4UlYOvD1uwqOnslzL1R8joIV879ChbjE1Y75QCnh6XCzF0OfVKfBjeAGO
 +3SX82NzxI91yx4EcUxa/bE7uhHAU9rip+0pEvicSxLW4YA56LffkXFP5HWTtXNX9Xz9M/FS96d
 SSYRow0IfDa3jhMYy9c+/wxMgxbOP7Iud+wnIfr1tuKiOBGirkcen6DQ6tI/
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id
 5b1f17b1804b1-4bdcf8b9583mr438333835e9.29.1798715107806; 
 Thu, 31 Dec 2026 03:05:07 -0800 (PST)
Received: from [127.0.1.1] ([151.71.179.72]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm1140929985e9.2.2026.12.31.03.05.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 03:05:07 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Subject: [PATCH 0/3] block: legacy: Minor cleanup
Date: Thu, 31 Dec 2026 12:05:03 +0100
Message-Id: <20261231-blkleg-v1-0-d621136318a0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOA2NmsC/yXM3QpAQBCG4VvRHNsy46e4FTlYazAI7SIl925x+
 NT7fRc4tsIOiuACy4c4WWYPDAMwvZ47VtJ4A0WUIRGqehon7pTGKMfUEFGcgI9Xy62c31FZ/XZ
 7PbDZ3jXc9wO+BrbgagAAAA==
X-Change-ID: 20261221-blkleg-a10915c22234
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A few very minor cleanups noted while analyzing the issue raised by
patch [1]. They have no intentional effect on the compiled code. The
last patch drops SPL_BLOCK_LEGACY from several configurations where
it was unnecessary, as SPL_BLK is also selected.

[1] https://lore.kernel.org/all/20261128-legacy-block-tpl-v2-1-e8afd56d6aa7@nura.eco

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
Massimo Pegorer (3):
      block: legacy: Drop blk_{read,write}_devnum() functions
      block: legacy: Make blk_driver_lookup_type() static
      block: legacy: Make xPL_LEGACY_BLOCK depend on !xPL_BLK

 drivers/block/Kconfig      |  4 ++--
 drivers/block/blk_legacy.c | 37 +------------------------------------
 include/blk.h              |  2 --
 3 files changed, 3 insertions(+), 40 deletions(-)
---
base-commit: 1f8da958b8a043e343d6e4e20cde117f9b456116
change-id: 20261221-blkleg-a10915c22234

Best regards,
--  
Massimo Pegorer <massimo.pegorer+oss@gmail.com>

