Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA51B606A68F
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 00:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=krLdjLur;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTTQWQMa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9BB6B60BE7;
	Thu, 24 Dec 2026 00:23:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EGDQd63il_bF; Thu, 24 Dec 2026 00:23:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6C66260BD0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798071797;
	b=gMKpTE0eRNSX+D3ii2LuosHCyVxGYroluapqpdsB7vytBsDaagiwJPu9OhI/ASyQjTGO
	 tv0WoeIGhrSp/Smegjda57k9rZW0SB63C+mKYj5db7W3yxwHNzKXaV5Vm3kmdq54UlqLA
	 bv8TlK+82D13MpWTLOl8V2jTZg8ph827rM/eiCgQjQ4hzFHuQaQ9FmV7/P6RJXr3lwft2
	 y03/uUd1b/SrdtB5SJE1QyZwEJHww8lYvshy6SyBNzrqKK0UrdR/Q0GEiE5BK71f0t+Sk
	 GTkR3RBD6TZmWA7avfA+9LS1fJe1RZATENX6hbuUixRDlU1mtTRo91Lm4A8//sz+6yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798071797;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NNlOnN3VW5k1g+fnq9Yo2EfRSUZzIcBFkAYYi7Idxxg=;
	b=PAeip4mIS219GoOGfJDediJSlHjggQ0k9+rjaxmVIbgcTSiER6GIvjHhYvz7DrQhpMin
	 7aJvxiZQmUnbXUZHSJsUpQ+IrWxPgUJJmbrgTWZte9774G+KL/hpAiZTP0iUnJhKn8x6w
	 NtcwKH5lEoefkp+/0zcPA4WwhkI9tgxY7d/P2FJJAE61HvBf+4Mrd0wXMv522qdBva5Du
	 dougn4ZM8At+QtOiLlDc0OiZUN5hTcEuFX8JIWGWcWE6BrVpCwkPHy+21s07xmHyl96Pm
	 NdLB9Rr/M2Lr3OFG7JHouavGhTh467oqRBh8KolJUYEF/HLJ9bYDRChvcXh1yhtMZwA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798071797;
	bh=NNlOnN3VW5k1g+fnq9Yo2EfRSUZzIcBFkAYYi7Idxxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=krLdjLur+o4RuLOAbEkyePh52zaPZ0/pA8lTmDT8s8w1rEd4jEiwp4TQoF9UHKejz
	 gIIGXz+hzZ8CyOfFfH6jdMLFzWOWZ5ZVtSCKbQ0P890dHgznb1irVSeAdU3CLCoWK/
	 76ep+nzCZcG/vzJNkEUqrGDxkrDa9XMJ1LspCn7HzHAeOq8qiZ6/bO8fGkG78ZuymO
	 6rNBZ+cjPRnHTWFEqk0vsbieTX/yxYj2NMuM8FMRxgFjNHPALWTJU8+UlkCgC3l198
	 vt4F/DgLxsOvac+KD2LQB3vljHHgSPDwZ43pKRpkJSyJ0T0Qgp8lWw4/Ym9DKZN+qQ
	 y2hVkaHEftCnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C66260BD0;
	Thu, 24 Dec 2026 00:23:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 763E32A8
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6810E80F7B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q5VQwm0Drgnx for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 00:23:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 560C580F86
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oTTQWQMa
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 560C580F86
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:23:12 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so17365565e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798071790; x=1798676590;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NNlOnN3VW5k1g+fnq9Yo2EfRSUZzIcBFkAYYi7Idxxg=;
 b=oTTQWQMap0Ova/WT1zZNbWgq/dhUo6WqI4dFH5bBqpFFcB47A4t1IzwECooEm/OeIz
 uhlK6ur1xcaqj9gS4Yt0ac/nmnxCQoFBJ8OrMxMywaoxHyhtQIyHxwyvftKssL9HuoMK
 ylyOIi7WLSzqs9STwG+nwtrUHOw4aK6a0gkkqOZvGS/h8SyFHkAMwzNn9zOss4hKcs1X
 8nF94XMlLIdkBBZbtuUvnwNa6jYKi1BdgYARp8D+7kTPulq1mWvQ5NLZZatLQ0dmzy2Y
 UFrhA3a6di5UZe5Xs/rywWlQ/ze1XfngpVYCYS+vGDFENDxSnPdLbl5sJncDxHNcTMcH
 jJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798071790; x=1798676590;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NNlOnN3VW5k1g+fnq9Yo2EfRSUZzIcBFkAYYi7Idxxg=;
 b=FuM2JtYDGTTZqfeVT92JyqjYY1TCH19pNWR8+Q/h6TtzIey2JCSxjRQVVd8cjvpCU7
 ZhPhz+2WpgO06RBS5lN3NBON4K6hMgfmiInugkmYDtV/xa5N77LfQofiEiWOlx78gyty
 b4tPRrjb/SWaL+Au1g+vwbZzb/GkcOdhps5jRjF60qAiV+VfghhZSdkQlv1KDZYDgboh
 c8ztMoED8+RIUBwOacQsWGzrbyLFS7L+yuzwcrLI2l13NiWn/Z0W9elc3T/LwSbanLNt
 1L6y8Yj8kV2U8536psX3Mx/XmJaVco+MjF2wkblBhEtsZF6AhOkM6gMR22sLiDRFybi8
 Bnkw==
X-Forwarded-Encrypted: i=1;
 AL+hErHhoPBxH5KxPOa/GssjOobk8gO81/otX5VHk/D4c47e+rLBCATxFk/oOVzTNG1bF7qNQPK+paA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFjt2ifUTDZijfZ6lhHANaNjrpmgTLV3OVjS6avATk1Sx9ygxBc
 eXW6KTiUxAzQjKPWvnROkV4SPJN34sFvVKllHe5HouZAJG2qSsMT5RbJtwzrBFb0Q7s=
X-Gm-Gg: AZFdTZfAuZ+jMJv8E505bmPPxp2doqQ9/RAirqCJtsQjV5/H5/A1Euqd+LnAWECbWgh
 kFrCFYYn5byLO9RdrfUdfp5h4n15i3jWL+OUdPcQLvOC/Kjn8e/wYtAdey504ahBzoiPJr5z7xH
 pw8XT3E3zzXTSKBdf+ng31tZyAMCl8asrhLKHjqMSAQ/e3g+ZSZ4089YqQuzLqgXSwPHdQbO0ub
 HSkFL5fkFOL8lxFL6EiFpt6MNh1UpZ/Pm0feLoxZ/FobY/sWGkixb69ez/FDMVtr2UjCt4EFDRR
 IQaNARcUy2MJZ5bNNvhLAksUoI6TSyKPLElgi58ABYWawR0k0QHAZvpKksgdGLEg6T5ibfAFMUI
 bI3tkZejVjBm4UmdbFbG2iBnbLAf518Rca4NN+KIagwNmGE+YCeTH3ublwLXBagf4M8a54R4syY
 yzlY3BdZKb32gRST26um8fOxzzq+9+/rMOY2DptfmXw52SkWNY61reOjYc+7+T3dCVDlxLQ9oM6
 ERdMf9NqzuOGKJPrqqIY7XTN3d6ljCpFOKzpmXbXL3h3Gh6gfYqudY8cxe4obVbaGGcZG0v5fmS
 ONIFbQf97PqvRQh2816pbruTH6Ux5WvsrR+IrR3KwDI69kkUaqatNztH8T9532flXhDdSlMHqjS
 uGVUGgGqPPPP6SUox1pExh7zBtsscGZl7qxmMD8MYVYcBJ2+UJFO7RNNm8mkdxeR1pWPN80fDDJ
 adnqsLqRhexoNSGVfpjuEmkA1Ro+fGT2HOcQkgutmi8IwHwXZ7qDpXWZ6oLwwoKTjyWULiBKj9/
 sQ=
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id
 5b1f17b1804b1-4bdcf8ba123mr129287785e9.5.1798071790289; 
 Wed, 23 Dec 2026 16:23:10 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee7bsm13861880f8f.8.2026.12.23.16.23.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 16:23:10 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Richard Genoud <richard.genoud@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v3 1/2] fs/squashfs: Pass the masked fragment size to the
 decompressor
Date: Thu, 24 Dec 2026 01:23:07 +0100
Message-ID: <20261224002308.90295-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261224002308.90295-1-pepe.schlehofer@gmail.com>
References: <20261224002308.90295-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A fragment table entry keeps the on-disk size of the fragment block in
bits 0 to 23 and the uncompressed flag in bit 24. sqfs_read_nest() reads
the block from disk with the size masked by SQFS_BLOCK_SIZE(), but for
a compressed block it passes the raw value to sqfs_decompress(). Bits
25 to 31 are never checked, so with a crafted image the decompressor
can read past the end of the buffer.

Pass table_size instead, as the data block path already does.

Fixes: c51006130370 ("fs/squashfs: new filesystem")
Reported-by: Richard Genoud <richard.genoud@bootlin.com>
Closes: https://lore.kernel.org/u-boot/86caa27e-68c0-4432-a232-e017367650b9@bootlin.com/
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Richard Genoud <richard.genoud@bootlin.com>
---
Changes in v3:
- Rebased on next
- Added Reviewed-by from Richard

Changes in v2:
- New patch

 fs/squashfs/sqfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
index 3c815f55e77..59ab9e0c1f9 100644
--- a/fs/squashfs/sqfs.c
+++ b/fs/squashfs/sqfs.c
@@ -1724,7 +1724,7 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 
 		ret = sqfs_decompress(&ctxt, fragment_block, &dest_len,
 				      (void *)fragment  + table_offset,
-				      frag_entry.size);
+				      table_size);
 		if (ret) {
 			free(fragment_block);
 			goto out;
-- 
2.54.0 (Apple Git-157)

