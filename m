Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FFB606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mDCdmyTz;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UP+NK1TU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C00A40CDE;
	Wed,  9 Dec 2026 22:39:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vNmXbI9A7yyv; Wed,  9 Dec 2026 22:39:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A548A40BC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796855964;
	b=Xdd5jJ1pXflSM+JdcVaRK1xQn4aahzuvhqV8+nTHnVx0ar/BCysOAj5S5TeL0ZMaMFMp
	 sYUtGrMTzHZ2Qi3BGumnHOB/MCPkcGJAGlmM2TQsGcZvPI6/gBS4dRa+gTFKfx0oqClMe
	 SmuQfcTtD6kqkq7X9e4AKORYkybOBKgsdfzxNQoUqrg8TCeIqaq6K/Jdjzf0IhvZyIBTr
	 2OL1+NBnTctWxE2yYNT6xxMXn9oSBE+ZDQexKCyrDcYMyknhOTjav6zEAjdBDLzodGb/C
	 nmzNb1o3R3JV7DFzqrpWNvI8lGLlZ9ZIkVYl+iALHqX2L/GQcF2cg90/G1LrUp3SmMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796855964;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ATUXHIcNu+pNnGqLdQKLVamG+oUXVxGZGTmst4STeyc=;
	b=BZJLZNTFQLheE6vTnbbzSSbpXv9Skmt7/r1Ts/2xGhR+KU/GfrYrjAC22tb/oS5zOjOe
	 ueJNB52KcMax9dWwGNF5lIt+/yjYkMJptyFNOBW1HCvaLuZ5xA7mjf6MJzL4F0ufhABRm
	 Dx2jGminvmL+MqdVX0ZINcM44oFZJ/tZlqw3Ln7LDhYEOZCHYpDhPjzuPDHTovm0GGbE0
	 Dns9lKOZyXTF3FB5N4Btvua9twFCcabnL1yCGSAxhDs7j2/jytmW2Lb9Gouifap6svwCk
	 GXjSgdEiVDTDxJx6KiXIgrgzMqleZ4It2k33GouKmiO7N39qBlJJ84m5wtQ+YZSIsNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796855964;
	bh=ATUXHIcNu+pNnGqLdQKLVamG+oUXVxGZGTmst4STeyc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mDCdmyTzrxv5QG4Ll5pd6TKpprcUJh95sSYeMF6vJZqcQra3XP/Fsl8aRCpJhlKAR
	 3QAV709kaQqg+6o88kzWBk+YEmCMiUJeO6NX44ap1bwfWtKUq188mrzURkP0c4F09N
	 EdEbfNKvUeXXPW+A7G8SZOxTbBUcfUccy97zWr4o5TVnipHnZEdXsgtbb2BmscF9XV
	 EgU4751Qljr2CJ91KiklG4OOQUUCbfy+Fo4UFeyTMlDNiES54BrpXrSZBMfnTLQh76
	 IuHAw7JbE3Rg5DHNverCs1u0RS0SJX2RTDw1UyC1dk2LsHf+w5Tv5BJpzv6iequYk+
	 k6pD3wTHzCmJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A548A40BC5;
	Wed,  9 Dec 2026 22:39:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94D7847A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86091400F3
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qDQ97Je-BqRD for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 22:39:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 65B90400EC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UP+NK1TU
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 65B90400EC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:20 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso2920505e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 14:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796855959; x=1797460759;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ATUXHIcNu+pNnGqLdQKLVamG+oUXVxGZGTmst4STeyc=;
 b=UP+NK1TUCOremrf3W0GBfls4ixE2SEzePa2budQw5rw/ShdE4b4p++okPn2uy40orj
 cpE7G3bI8NeeUDXnboFCFcu12KpHqNT6Jxc2SbTn2WLaX1uKlgJ5Qqaho3W+/EtuDkMA
 7BVXicbd1g4sQOk8SknFoK4rcGTsoj80x9nzKsbEifrgZComQbQ1gRrYA/KoEXsY9KVL
 rcLAguv8dHbNIdnsUD747Hs9piXH77r7Nm9HfJV6lch/kC+yGwqOTz3fjTD764nYWCwG
 2L7A55x/LMlJTSboc7OIjuPq+1JJ3DYu1ZriG6ztfjxOf7afXhvDwv3HZforkr9h+dCG
 AjDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796855959; x=1797460759;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ATUXHIcNu+pNnGqLdQKLVamG+oUXVxGZGTmst4STeyc=;
 b=jFJrDFNkSqi1SD9fa8xSZL1QJ/mvKEJYpYLS1I2A7WS9qX3U4UN3PWAid1/veNjs3a
 KRTxD4sTST/Vq/Bo1VYK8vkIP6gGNgQ2wkZTMxy1+1QwwqlVGlxqtQ76qdT37clCTMrr
 H8hGXDNjy+awNVPOQjkpG3FtwCMf8FwBIxmJ+1a/RNkPFU215maTI13vpQnWgYpNHquq
 zvPut9rSYn8+yT5SbEgdOloOPwdE0nkQ1D/cxcnLoqnAGToZQ05uZelqCZit/jjPs1ne
 SYn5f4/iNu9aFzdE+DIcm0qgDk9thO75ST/Fs0013ATKmkCygNIg1t2pFQGtpe4xiR8q
 LCFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFvG5uuMaZYFgsf/PTZcjAe0gD4au1yjcHQfa6fWmK8va1d3lyOhvD/qn33AzIueNBjkYA4vrQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9KswUN9/QanejcLddo6yNBethiIKhiOjP2AVfoK1UTNTAWDdK7
 uA8OVXgdHX13S1xQWZh4O/5zMBYNOwTVIlX/HEq19mOgZ7VP3x6+FxOd
X-Gm-Gg: AZFdTZea9vYgtJ9MDkQ2wWF9EZ3RM0uhReEYYy0xiake8XEdGcqJkM9Zarw9r90frUF
 l0dlhRbCgzaYksHxPMnk2g+DYmSu2G13rE4qg6EGQu2kUqKZuFhptKMpETeVtBsJktDNsQudbYo
 CAUMv68lrK+0uFypn6MWTyszZdHBpnmhw0fX0C3bYakWq/SAdtzEJyFLJpuIt7zGE6KdEHxgaz4
 5QEUn5xa/TKnSRA9N5c/YL+QVtpJckjG5yeip2PQzDmBXvI/7/89DXL2s/9ybTKNvMydi7oZphZ
 m/a2UPRyM7sXAvpSaQzQ0DH1TOP47u8HwmlteXHbBT/gs3FrTxzePPcUT5GBckjELnp9Mq3obvj
 hzXidINA7tWfCBM6i1TcibPUAGRNQCr0gvcVk0WtZm/4kFs+ivbzgFzGXhixiqQZgMZGviK7spc
 E/ofIoqVoLrDn50WRWC0TcosuAoUEQtjZtMPxRegVJCDdm3yFTNhGf4fcQIHc21ZabVgmzLFgam
 xh/SCf4wx0kPS5lT9nM0uyVv3Bnq2i+aE5r/m8j9ioMMrtA8+FwMtMVtOf1ZNTreNOgyuu/S5lm
 XQSXh13lVqSSYHgtrca2DRI1S4Z+0FlJXk0C53XbwcjqcIhKGOgulMB4rZWJdcRnkrdPYqgwJvK
 LqpLRi0ebkjTmUypJmTw+UHY2U0rcxAgxoIHAN4rOAeeO
X-Received: by 2002:a05:600c:e558:10b0:4bb:9457:3c93 with SMTP id
 5b1f17b1804b1-4bc19d5a2e6mr9548025e9.2.1796855958994; 
 Wed, 09 Dec 2026 14:39:18 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad3975asm7510175e9.3.2026.12.09.14.39.17
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 09 Dec 2026 14:39:18 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Richard Genoud <richard.genoud@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 0/2] fs/squashfs: Fix reading on big-endian systems
Date: Thu, 10 Dec 2026 00:39:13 +0200
Message-ID: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Richard noticed in the v1 review that the compressed fragment path
passes the raw fragment size to the decompressor. That is not about
byte order, so it is now a separate first patch. Patch 2 is the
big-endian fix from v1 without that line.

Patch 2 conflicts with patch 2 of the 64-bit division series [1] in
sqfs_read_nest(). I will rebase whichever of them goes in second.
Patch 1 applies on top of that series as is.

Patch 1 was tested on sandbox under valgrind with a crafted image.
Before, inflate() read past the fragment buffer. After, the load fails
with an error. Valid images still load. Patch 2 was tested again on
qemu-ppce500 and qemu_arm as in v1.

Changes in v2:
- New patch 1 (Richard)
- Patch 2: no longer changes the fragment size passed to the decompressor
- Rebased on v2027.01-rc4

v1: https://lore.kernel.org/u-boot/20261125095537.37979-1-pepe.schlehofer@gmail.com/
[1] https://lore.kernel.org/u-boot/20261125124259.95636-1-pepe.schlehofer@gmail.com/

Josef Schlehofer (2):
  fs/squashfs: Pass the masked fragment size to the decompressor
  fs/squashfs: Fix reading on big-endian systems

 fs/squashfs/sqfs.c            | 53 ++++++++++++++++++++---------------
 fs/squashfs/sqfs_filesystem.h | 28 +++++++++---------
 fs/squashfs/sqfs_inode.c      |  2 +-
 3 files changed, 45 insertions(+), 38 deletions(-)


base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
-- 
2.54.0 (Apple Git-157)

